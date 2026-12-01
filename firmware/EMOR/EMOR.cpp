#include "daisy_seed.h"
#include "dsp.h"
#include <atomic>
#include <cmath>

using namespace daisy;

constexpr size_t block_size = 48;
constexpr int pad_count = 6;
constexpr uint8_t touch_pins[pad_count] = {6, 7, 8, 4, 10, 11};
constexpr uint8_t rgb_pins[3] = {27, 26, 22};

DaisySeed board;
GPIO electrodes[pad_count], lamps[3];
GPIO_TypeDef* touch_port[pad_count];
uint32_t touch_bit[pad_count], touch_shift[pad_count];
std::atomic<float> knobs[4]{{.5f}, {.35f}, {.25f}, {.22f}};
std::atomic<float> touch_value[pad_count]{};
std::atomic<float> light_value{.5f};
std::atomic<unsigned> fault{0};
std::atomic<bool> ready{false};
float ticks_per_us = 1.f, block_ticks = 1.f;
float telemetry[2][block_size] = {};

float Unit(float v) { return fmaxf(0.f, fminf(1.f, v)); }

GPIO_TypeDef* Port(GPIOPort p) {
    switch(p) {
        case PORTB: return GPIOB;
        case PORTC: return GPIOC;
        case PORTG: return GPIOG;
        default: return nullptr;
    }
}

float Median(float* values, int count) {
    for(int i = 1; i < count; ++i) {
        float v = values[i];
        int j = i - 1;
        while(j >= 0 && values[j] > v) { values[j + 1] = values[j]; --j; }
        values[j + 1] = v;
    }
    return values[count / 2];
}

float Measure(int index) {
    auto port = touch_port[index];
    const uint32_t bit = touch_bit[index], shift = touch_shift[index];
    float samples[9];
    for(int n = 0; n < 9; ++n) {
        port->BSRR = bit;
        port->MODER = (port->MODER & ~(3u << shift)) | (1u << shift);
        __DSB();
        System::DelayUs(100);
        const uint32_t start = System::GetTick();
        port->MODER &= ~(3u << shift);
        __DSB();
        while((port->IDR & bit) && uint32_t(System::GetTick() - start) < uint32_t(1000.f * ticks_per_us)) {}
        samples[n] = uint32_t(System::GetTick() - start) / ticks_per_us;
        System::DelayUs(30);
    }
    Median(samples, 9);
    return (samples[3] + samples[4] + samples[5]) / 3.f;
}

void Lamps(float energy) {
    static float e = 0.f;
    static float accumulated[3] = {};
    e += .08f * (Unit(energy * 4.f) - e);
    const float levels[3] = {0.f, .9f * e, e};
    for(int c = 0; c < 3; ++c) {
        accumulated[c] += Unit(levels[c]);
        bool on = accumulated[c] >= 1.f;
        if(on) accumulated[c] -= 1.f;
        lamps[c].Write(on && !fault.load(std::memory_order_relaxed));
    }
}

void Audio(AudioHandle::InputBuffer, AudioHandle::OutputBuffer output, size_t size) {
    const uint32_t start = System::GetTick();
    static unsigned overloads = 0, ping_sample = 0;
    if(size != block_size) fault.store(3);
    if(fault.load(std::memory_order_relaxed)) {
        for(size_t i = 0; i < size; ++i) output[0][i] = output[1][i] = 0.f;
        for(auto& lamp : lamps) lamp.Write(false);
        return;
    }
    float k[4], touches[pad_count];
    for(int i = 0; i < 4; ++i) k[i] = knobs[i].load(std::memory_order_relaxed);
    for(int i = 0; i < pad_count; ++i) touches[i] = touch_value[i].load(std::memory_order_relaxed);
    DspControls(k, light_value.load(std::memory_order_relaxed), touches);
    float* rendered[] = {output[0], output[1], telemetry[0], telemetry[1]};
    bool good = size == block_size && DspProcess(rendered, size);
    float energy = 0.f;
    for(size_t i = 0; i < size; ++i) {
        for(int c = 0; c < 4; ++c) if(!std::isfinite(rendered[c][i])) good = false;
        if(ready.load(std::memory_order_relaxed) && ping_sample < unsigned(board.AudioSampleRate() * .25f)) {
            const float t = ping_sample++ / board.AudioSampleRate();
            const float ping = .012f * sinf(2764.6015f * t) * sinf(12.566371f * t);
            output[0][i] += ping; output[1][i] += ping;
        }
        for(int c = 0; c < 2; ++c) output[c][i] = fmaxf(-.78f, fminf(.78f, output[c][i]));
        energy += telemetry[0][i];
    }
    if(!good) {
        fault.store(3);
        for(size_t i = 0; i < size; ++i) output[0][i] = output[1][i] = 0.f;
    }
    Lamps(energy / size);
    const float load = uint32_t(System::GetTick() - start) / block_ticks;
    overloads = load > .98f ? overloads + 1 : 0;
    if(overloads >= 8) fault.store(4);
}

void ShowFault(unsigned code) {
    const unsigned period = code * 240 + 1000;
    const unsigned t = System::GetNow() % period;
    board.SetLed(t < code * 240 && t % 240 < 110);
}

int main() {
    board.Configure();
    board.Init(true);
#ifdef EMOR_RATE_32K
    board.SetAudioSampleRate(SaiHandle::Config::SampleRate::SAI_32KHZ);
#endif
    board.SetAudioBlockSize(block_size);
    for(int c = 0; c < 3; ++c) {
        lamps[c].Init(board.GetPin(rgb_pins[c]), GPIO::Mode::OUTPUT);
        lamps[c].Write(false);
    }
    AdcChannelConfig adc[5];
    for(int i = 0; i < 4; ++i) adc[i].InitSingle(board.GetPin(16 + i));
    adc[4].InitSingle(board.GetPin(21));
    board.adc.Init(adc, 5);
    board.adc.Start();
    for(int i = 0; i < pad_count; ++i) {
        Pin p = board.GetPin(touch_pins[i]);
        electrodes[i].Init(p, GPIO::Mode::INPUT, GPIO::Pull::NOPULL);
        touch_port[i] = Port(p.port);
        touch_bit[i] = 1u << p.pin;
        touch_shift[i] = 2u * p.pin;
        if(!touch_port[i]) fault.store(2);
    }
    ticks_per_us = System::GetTickFreq() / 1000000.f;
    block_ticks = System::GetTickFreq() * (float(block_size) / board.AudioSampleRate());
    if(!DspInit(board.AudioSampleRate(), block_size)) fault.store(2);
    if(fault.load()) while(true) { ShowFault(fault.load()); System::Delay(10); }
    System::Delay(50);
    float k[4], light = board.adc.GetFloat(4);
    for(int i = 0; i < 4; ++i) { k[i] = board.adc.GetFloat(i); knobs[i].store(k[i]); }
    light_value.store(Unit(light));
    board.StartAudio(Audio);
    System::Delay(1000);
    float base[pad_count], filtered[pad_count], threshold[pad_count], calibration[pad_count][100];
    for(int n = 0; n < 100; ++n) {
        if(fault.load()) while(true) { ShowFault(fault.load()); System::Delay(10); }
        for(int i = 0; i < pad_count; ++i) calibration[i][n] = Measure(i);
        board.SetLed((n / 6) % 2);
        System::Delay(5);
    }
    for(int i = 0; i < pad_count; ++i) {
        base[i] = Median(calibration[i], 100);
        filtered[i] = base[i];
        for(int n = 0; n < 100; ++n) calibration[i][n] = fabsf(calibration[i][n] - base[i]);
        threshold[i] = fmaxf(.20f, 6.f * 1.4826f * Median(calibration[i], 100));
    }
    bool down[pad_count] = {};
    int evidence[pad_count] = {};
    ready.store(true);
    while(true) {
        if(fault.load()) { ShowFault(fault.load()); System::Delay(10); continue; }
        for(int i = 0; i < 4; ++i) {
            k[i] += .15f * (board.adc.GetFloat(i) - k[i]);
            knobs[i].store(Unit(k[i]), std::memory_order_relaxed);
        }
        light += .05f * (board.adc.GetFloat(4) - light);
        light_value.store(Unit(light), std::memory_order_relaxed);
        unsigned mask = 0;
        for(int i = 0; i < pad_count; ++i) {
            const float raw = Measure(i);
            const bool invalid = raw >= 990.f || base[i] >= 990.f;
            filtered[i] += .3f * (raw - filtered[i]);
            const float difference = filtered[i] - base[i];
            const bool candidate = !invalid && difference > threshold[i] * (down[i] ? .55f : 1.f);
            evidence[i] = candidate != down[i] ? evidence[i] + 1 : 0;
            if(evidence[i] >= 3) { down[i] = candidate; evidence[i] = 0; }
            if(down[i]) mask |= 1u << i;
            const float positive = fmaxf(difference, 0.f);
            const float strength = .35f + .65f * positive / (positive + 4.f * threshold[i]);
            touch_value[i].store(down[i] ? strength : 0.f, std::memory_order_relaxed);
            if(!down[i] && !invalid && fabsf(difference) < threshold[i] * .35f) base[i] += .0005f * difference;
        }
        board.SetLed(mask != 0 || System::GetNow() % 2000 < 50);
        System::Delay(3);
    }
}
