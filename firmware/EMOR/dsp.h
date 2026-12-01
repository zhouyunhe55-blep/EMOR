#pragma once
#include <cstddef>

bool DspInit(float sample_rate, size_t block_size);
void DspControls(const float* knobs, float light, const float* touches);
bool DspProcess(float** output, size_t size);
size_t DspMemoryUsed();
bool DspMemoryError();
