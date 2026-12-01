#include "gen/emor_math.h"

namespace emor_math {
alignas(32) float saturation[table_size + 1];
alignas(32) float cosine[table_size + 1];

void Init() {
    for(int i = 0; i <= table_size; ++i) {
        saturation[i] = std::tanh(float(i) / 256.f);
        cosine[i] = std::cos(float(i) * (6.283185307179586f / float(table_size)));
    }
    cosine[table_size] = cosine[0];
}
}
