TARGET = EMOR
CPP_SOURCES = EMOR.cpp dsp.cpp gen/emor_dsp.cpp gen_runtime.cpp emor_math.cpp
LIBDAISY_DIR ?= ../vendor/libDaisy
SYSTEM_FILES_DIR = $(LIBDAISY_DIR)/core
OPT = -O3
C_INCLUDES += -Igen -Igen/gen_dsp
C_DEFS += -DGENLIB_USE_FLOAT32 -DGENLIB_NO_JSON -DEMOR_RATE_32K
include $(SYSTEM_FILES_DIR)/Makefile
CPPFLAGS += -fsingle-precision-constant -fno-math-errno
