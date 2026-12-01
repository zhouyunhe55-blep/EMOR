#include "dsp.h"
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <iostream>

int main(int argc, char** argv) {
    const int mask = argc > 1 ? std::atoi(argv[1]) : 63;
    const int corner = argc > 2 ? std::atoi(argv[2]) : -1;
    const float light = argc > 3 ? std::atof(argv[3]) : .5f;
    constexpr int size = 48, blocks = 4000;
    if(!DspInit(32000.f, size)) return 1;
    const size_t initial_memory = DspMemoryUsed();
    float knobs[4] = {.5f, .35f, .25f, .22f};
    float touches[6] = {};
    float data[4][size] = {};
    float* outputs[4] = {data[0], data[1], data[2], data[3]};
    if(corner >= 0)
        for(int i = 0; i < 4; ++i) knobs[i] = (corner >> i) & 1;
    for(int i = 0; i < 6; ++i) touches[i] = (mask >> i) & 1;
    double squares = 0.;
    float peak = 0.f;
    for(int block = 0; block < blocks; ++block) {
        if(block == 2000) for(auto& touch : touches) touch = 0.f;
        DspControls(knobs, light, touches);
        if(!DspProcess(outputs, size)) return 2;
        for(int c = 0; c < 4; ++c) for(float value : data[c]) {
            if(!std::isfinite(value)) return 3;
            if(c < 2) {
                peak = std::max(peak, std::fabs(value));
                if(block < 2000) squares += double(value) * value;
                if(std::fabs(value) > 1.f) return 4;
            }
        }
        if(DspMemoryError() || DspMemoryUsed() != initial_memory) return 5;
    }
    const double rms = std::sqrt(squares / (2000 * size * 2));
    if(corner < 0 && mask != 0 && light == .5f && rms < 1.e-7) return 6;
    std::cout << "{\"mask\":" << mask << ",\"corner\":" << corner
              << ",\"light\":" << light << ",\"peak\":" << peak
              << ",\"active_rms\":" << rms << ",\"memory_bytes\":"
              << initial_memory << "}\n";
}
