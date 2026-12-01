#pragma once
#include <cmath>
#include <cstdint>

namespace emor_math {
constexpr int table_size = 2048;
extern float saturation[table_size + 1];
extern float cosine[table_size + 1];
void Init();

inline float Tanh(float x) {
    const float a = std::fabs(x);
    if(!(a < 8.f)) return x == x ? std::copysign(1.f, x) : x;
    const float position = a * 256.f;
    const int index = int(position);
    const float fraction = position - float(index);
    const float y = saturation[index] + fraction * (saturation[index + 1] - saturation[index]);
    return std::copysign(y, x);
}

inline float Cycle(float phase) {
    if(!(std::fabs(phase) < 65536.f)) return std::cos(phase * 6.283185307179586f);
    const int whole = int(phase);
    phase -= float(whole);
    if(phase < 0.f) phase += 1.f;
    const float position = phase * float(table_size);
    const int index = int(position);
    const float fraction = position - float(index);
    const unsigned wrapped = unsigned(index) & (table_size - 1);
    return cosine[wrapped] + fraction * (cosine[wrapped + 1] - cosine[wrapped]);
}

inline float Cos(float x) { return Cycle(x * .15915494309189535f); }
inline float Sin(float x) { return Cycle(x * .15915494309189535f - .25f); }

inline uint32_t Phase(float x) {
    if(x >= 0.f && x < 4294967296.f) return uint32_t(x);
    if(x < 0.f && x > -4294967296.f) return 0u - uint32_t(-x);
    return uint32_t(int64_t(x));
}
}
