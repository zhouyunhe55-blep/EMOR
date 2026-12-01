#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include "genlib.h"

namespace {
constexpr size_t capacity = 4 * 1024 * 1024;
#if defined(__arm__)
alignas(32) unsigned char memory[capacity] __attribute__((section(".sdram_bss")));
#else
alignas(32) unsigned char memory[capacity];
#endif
size_t used = 0;
bool failed = false;
struct alignas(32) Header { size_t size; };
struct Data { t_genlib_data_info info; long cursor; };
Data data[16] = {};
size_t data_count = 0;
}

size_t DspMemoryUsed() { return used; }
bool DspMemoryError() { return failed; }

t_ptr sysmem_newptr(t_ptr_size size) {
    const size_t aligned = (size + 31u) & ~size_t(31u);
    if(aligned > capacity - sizeof(Header) || used > capacity - aligned - sizeof(Header)) {
        failed = true;
        return nullptr;
    }
    Header* h = reinterpret_cast<Header*>(memory + used);
    h->size = size;
    used += sizeof(Header) + aligned;
    return reinterpret_cast<t_ptr>(h + 1);
}
t_ptr sysmem_newptrclear(t_ptr_size size) {
    auto p = sysmem_newptr(size);
    if(p) std::memset(p, 0, size);
    return p;
}
t_ptr_size sysmem_ptrsize(void* p) {
    return p ? (reinterpret_cast<Header*>(p) - 1)->size : 0;
}
t_ptr sysmem_resizeptr(void* p, t_ptr_size size) {
    if(p && sysmem_ptrsize(p) >= size) return static_cast<t_ptr>(p);
    auto next = sysmem_newptrclear(size);
    if(next && p) std::memcpy(next, p, sysmem_ptrsize(p));
    return next;
}
t_ptr sysmem_resizeptrclear(void* p, t_ptr_size size) { return sysmem_resizeptr(p, size); }
void sysmem_freeptr(void*) {}
void sysmem_copyptr(const void* source, void* dest, t_ptr_size size) { std::memcpy(dest, source, size); }
void set_zero64(t_sample* p, long count) { std::memset(p, 0, sizeof(t_sample) * count); }
void genlib_report_error(const char*) { failed = true; }
void genlib_report_message(const char*) {}
unsigned long systime_ticks() { return 0; }

extern "C" {
t_sample gen_msp_pow(t_sample a, t_sample b) { return std::pow(a, b); }
void* genlib_obtain_reference_from_string(const char*) { return nullptr; }
char* genlib_reference_getname(void*) { return nullptr; }
t_genlib_data* genlib_obtain_data_from_reference(void*) {
    if(data_count == 16) { failed = true; return nullptr; }
    return reinterpret_cast<t_genlib_data*>(&data[data_count++]);
}
t_genlib_err genlib_data_getinfo(t_genlib_data* p, t_genlib_data_info* result) {
    if(!p) return GENLIB_ERR_INVALID_PTR;
    *result = reinterpret_cast<Data*>(p)->info;
    return GENLIB_ERR_NONE;
}
void genlib_data_resize(t_genlib_data* p, long frames, long channels) {
    auto d = reinterpret_cast<Data*>(p);
    if(!d || frames <= 0 || channels <= 0) { failed = true; return; }
    const size_t bytes = size_t(frames) * size_t(channels) * sizeof(t_sample);
    if(!d->info.data) d->info.data = reinterpret_cast<t_sample*>(sysmem_newptrclear(bytes));
    else if(sysmem_ptrsize(d->info.data) >= bytes) set_zero64(d->info.data, frames * channels);
    else d->info.data = reinterpret_cast<t_sample*>(sysmem_resizeptrclear(d->info.data, bytes));
    if(!d->info.data) { failed = true; return; }
    d->info.dim = frames;
    d->info.channels = channels;
}
void genlib_data_release(t_genlib_data*) {}
void genlib_data_setcursor(t_genlib_data* p, long n) { reinterpret_cast<Data*>(p)->cursor = n; }
long genlib_data_getcursor(t_genlib_data* p) { return reinterpret_cast<Data*>(p)->cursor; }
void genlib_data_setbuffer(t_genlib_data*, void*) { failed = true; }
void genlib_reset_complete(void*) {}
size_t genlib_getstatesize(CommonState*, getparameter_method) { return 0; }
short genlib_getstate(CommonState*, char*, getparameter_method) { return 0; }
short genlib_setstate(CommonState*, const char*, setparameter_method) { return 0; }
}
