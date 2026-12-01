#include <cmath>
#include <cstring>
#include "dsp.h"
#include "emor.h"
#include "gen/emor_math.h"

namespace {
CommonState* state = nullptr;
int knobs_id[4], light_id, touch_id[6];
constexpr size_t max_block = 96;
float silent[max_block] = {};

int Find(const char* name) {
    for(int i = 0; i < emor::num_params(); ++i)
        if(std::strcmp(emor::getparametername(state, i), name) == 0) return i;
    return -1;
}
void Set(int id, float value) {
    emor::setparameter(state, id, value, nullptr);
}
}

bool DspInit(float sample_rate, size_t block_size) {
    if(block_size > max_block || state) return false;
    emor_math::Init();
    state = static_cast<CommonState*>(emor::create(sample_rate, block_size));
    if(!state || DspMemoryError()) return false;
    const char* names[] = {"pitch", "material", "motion", "coupling"};
    const char* pads[] = {"touch_a", "touch_b", "touch_c", "touch_d", "touch_e", "touch_f"};
    for(int i = 0; i < 4; ++i) {
        knobs_id[i] = Find(names[i]);
        if(knobs_id[i] < 0) return false;
    }
    for(int i = 0; i < 6; ++i) {
        touch_id[i] = Find(pads[i]);
        if(touch_id[i] < 0) return false;
        Set(touch_id[i], 0.f);
    }
    light_id = Find("light");
    if(light_id < 0) return false;
    Set(Find("volume"), .42f);
    Set(Find("drive"), 0.f);
    Set(Find("optical"), 0.f);
    Set(light_id, .5f);
    return true;
}

void DspControls(const float* knobs, float light, const float* touches) {
    for(int i = 0; i < 4; ++i) Set(knobs_id[i], knobs[i]);
    for(int i = 0; i < 6; ++i) Set(touch_id[i], touches[i]);
    Set(light_id, light);
}

bool DspProcess(float** output, size_t size) {
    if(!state || size > max_block || DspMemoryError()) return false;
    float* inputs[] = {silent};
    return emor::perform(state, inputs, 1, output, 4, size) == 0;
}
