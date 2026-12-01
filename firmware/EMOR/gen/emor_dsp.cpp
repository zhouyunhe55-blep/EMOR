#include "emor.h"

namespace emor {

/****************************************************************************************
Copyright (c) 2023 Cycling '74

The code that Max generates automatically and that end users are capable of
exporting and using, and any associated documentation files (the “Software”)
is a work of authorship for which Cycling '74 is the author and owner for
copyright purposes.

This Software is dual-licensed either under the terms of the Cycling '74
License for Max-Generated Code for Export, or alternatively under the terms
of the General Public License (GPL) Version 3. You may use the Software
according to either of these licenses as it is most appropriate for your
project on a case-by-case basis (proprietary or not).

A) Cycling '74 License for Max-Generated Code for Export

A license is hereby granted, free of charge, to any person obtaining a copy
of the Software (“Licensee”) to use, copy, modify, merge, publish, and
distribute copies of the Software, and to permit persons to whom the Software
is furnished to do so, subject to the following conditions:

The Software is licensed to Licensee for all uses that do not include the sale,
sublicensing, or commercial distribution of software that incorporates this
source code. This means that the Licensee is free to use this software for
educational, research, and prototyping purposes, to create musical or other
creative works with software that incorporates this source code, or any other
use that does not constitute selling software that makes use of this source
code. Commercial distribution also includes the packaging of free software with
other paid software, hardware, or software-provided commercial services.

For entities with UNDER 200k USD in annual revenue or funding, a license is hereby
granted, free of charge, for the sale, sublicensing, or commercial distribution
of software that incorporates this source code, for as long as the entity's
annual revenue remains below 200k USD annual revenue or funding.

For entities with OVER 200k USD in annual revenue or funding interested in the
sale, sublicensing, or commercial distribution of software that incorporates
this source code, please send inquiries to licensing (at) cycling74.com.

The above copyright notice and this license shall be included in all copies or
substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

Please see
https://support.cycling74.com/hc/en-us/articles/360050779193-Gen-Code-Export-Licensing-FAQ
for additional information

B) General Public License Version 3 (GPLv3)
Details of the GPLv3 license can be found at: https://www.gnu.org/licenses/gpl-3.0.html
****************************************************************************************/

Noise noise;
static const int GENLIB_LOOPCOUNT_BAIL = 100000;


typedef struct State {
	CommonState __commonstate;
	DCBlock __m_dcblock_248;
	DCBlock __m_dcblock_158;
	DCBlock __m_dcblock_172;
	DCBlock __m_dcblock_191;
	DCBlock __m_dcblock_147;
	DCBlock __m_dcblock_247;
	DCBlock __m_dcblock_141;
	DCBlock __m_dcblock_209;
	DCBlock __m_dcblock_166;
	DCBlock __m_dcblock_219;
	DCBlock __m_dcblock_240;
	DCBlock __m_dcblock_214;
	DCBlock __m_dcblock_236;
	DCBlock __m_dcblock_229;
	DCBlock __m_dcblock_228;
	DCBlock __m_dcblock_224;
	Delay m_delay_39;
	Delay m_delay_38;
	Delay m_delay_40;
	Delay m_delay_50;
	Delay m_delay_42;
	Delay m_delay_41;
	Delay m_delay_37;
	Delay m_delay_36;
	int __exception;
	int vectorsize;
	Phasor __m_phasor_171;
	Phasor __m_phasor_192;
	Sah __m_sah_173;
	Sah __m_sah_177;
	Sah __m_sah_135;
	Sah __m_sah_181;
	SineCycle __m_cycle_134;
	SineCycle __m_cycle_189;
	SineCycle __m_cycle_188;
	SineCycle __m_cycle_190;
	SineCycle __m_cycle_170;
	SineCycle __m_cycle_159;
	SineCycle __m_cycle_205;
	SineCycle __m_cycle_160;
	SineCycle __m_cycle_133;
	SineCycle __m_cycle_165;
	SineCycle __m_cycle_161;
	SineCycle __m_cycle_164;
	SineCycle __m_cycle_163;
	SineCycle __m_cycle_146;
	SineCycle __m_cycle_151;
	SineCycle __m_cycle_210;
	SineCycle __m_cycle_143;
	SineCycle __m_cycle_215;
	SineCycle __m_cycle_220;
	SineCycle __m_cycle_139;
	SineCycle __m_cycle_140;
	SineCycle __m_cycle_144;
	SineCycle __m_cycle_142;
	SineCycle __m_cycle_145;
	SineData __sinedata;
	t_sample __m_slide_155;
	t_sample m_history_9;
	t_sample __m_slide_167;
	t_sample __m_slide_136;
	t_sample __m_slide_148;
	t_sample m_history_12;
	t_sample m_history_10;
	t_sample m_history_11;
	t_sample __m_slide_152;
	t_sample samples_to_seconds;
	t_sample __m_slide_174;
	t_sample m_history_8;
	t_sample m_history_5;
	t_sample __m_slide_216;
	t_sample __m_slide_211;
	t_sample m_history_6;
	t_sample __m_slide_206;
	t_sample m_history_4;
	t_sample m_history_3;
	t_sample m_history_1;
	t_sample __m_slide_221;
	t_sample m_history_2;
	t_sample __m_slide_225;
	t_sample __m_slide_244;
	t_sample __m_slide_202;
	t_sample __m_slide_196;
	t_sample __m_slide_237;
	t_sample __m_slide_178;
	t_sample __m_slide_233;
	t_sample __m_slide_241;
	t_sample __m_slide_199;
	t_sample __m_slide_182;
	t_sample m_history_7;
	t_sample __m_slide_185;
	t_sample __m_slide_193;
	t_sample samplerate;
	t_sample __m_slide_230;
	t_sample m_history_23;
	t_sample __m_slide_130;
	t_sample m_history_44;
	t_sample m_history_45;
	t_sample m_history_46;
	t_sample m_history_43;
	t_sample m_history_16;
	t_sample m_history_15;
	t_sample m_history_17;
	t_sample m_history_47;
	t_sample m_history_49;
	t_sample m_coupling_53;
	t_sample m_history_48;
	t_sample m_history_52;
	t_sample m_history_14;
	t_sample m_history_51;
	t_sample m_material_54;
	t_sample m_history_18;
	t_sample m_history_20;
	t_sample m_history_27;
	t_sample m_history_28;
	t_sample m_history_29;
	t_sample m_history_26;
	t_sample m_history_24;
	t_sample m_history_25;
	t_sample m_history_19;
	t_sample m_history_30;
	t_sample m_history_32;
	t_sample m_history_21;
	t_sample m_history_31;
	t_sample m_tone_state_35;
	t_sample m_history_33;
	t_sample m_history_34;
	t_sample m_history_22;
	t_sample m_pitch_55;
	t_sample m_touch_a_57;
	t_sample m_history_13;
	t_sample __m_slide_103;
	t_sample __m_slide_106;
	t_sample __m_slide_97;
	t_sample __m_slide_91;
	t_sample __m_slide_94;
	t_sample __m_slide_88;
	t_sample __m_slide_109;
	t_sample __m_slide_115;
	t_sample __m_slide_127;
	t_sample __m_slide_112;
	t_sample __m_slide_124;
	t_sample __m_slide_118;
	t_sample __m_slide_121;
	t_sample m_touch_d_56;
	t_sample __m_slide_85;
	t_sample __m_slide_79;
	t_sample m_light_61;
	t_sample m_touch_e_62;
	t_sample m_touch_f_63;
	t_sample m_optical_60;
	t_sample m_volume_58;
	t_sample m_touch_b_59;
	t_sample __m_slide_82;
	t_sample m_drive_64;
	t_sample m_touch_c_66;
	t_sample __m_slide_76;
	t_sample m_motion_65;
	t_sample __m_slide_73;
	t_sample __m_slide_67;
	t_sample __m_slide_70;
	t_sample __m_slide_100;
	inline void reset(t_param __sr, int __vs) {
		__exception = 0;
		vectorsize = __vs;
		samplerate = __sr;
		m_history_1 = ((int)0);
		m_history_2 = ((int)0);
		m_history_3 = ((int)0);
		m_history_4 = ((int)0);
		m_history_5 = ((int)0);
		m_history_6 = ((int)0);
		m_history_7 = ((int)0);
		m_history_8 = ((int)0);
		m_history_9 = ((int)0);
		m_history_10 = ((int)0);
		m_history_11 = ((int)0);
		m_history_12 = ((int)0);
		m_history_13 = ((int)0);
		m_history_14 = ((int)0);
		m_history_15 = ((int)0);
		m_history_16 = ((int)0);
		m_history_17 = ((int)0);
		m_history_18 = ((int)0);
		m_history_19 = ((int)0);
		m_history_20 = ((int)0);
		m_history_21 = ((int)0);
		m_history_22 = ((int)0);
		m_history_23 = ((int)0);
		m_history_24 = ((int)0);
		m_history_25 = ((int)0);
		m_history_26 = ((int)0);
		m_history_27 = ((int)0);
		m_history_28 = ((int)0);
		m_history_29 = ((int)0);
		m_history_30 = ((int)0);
		m_history_31 = ((int)0);
		m_history_32 = ((int)0);
		m_history_33 = ((int)0);
		m_history_34 = ((int)0);
		m_tone_state_35 = ((t_sample)0.5);
		m_delay_36.reset("m_delay_36", ((int)65536));
		m_delay_37.reset("m_delay_37", ((int)65536));
		m_delay_38.reset("m_delay_38", ((int)32768));
		m_delay_39.reset("m_delay_39", ((int)32768));
		m_delay_40.reset("m_delay_40", ((int)32768));
		m_delay_41.reset("m_delay_41", ((int)32768));
		m_delay_42.reset("m_delay_42", ((int)32768));
		m_history_43 = ((int)0);
		m_history_44 = ((int)0);
		m_history_45 = ((int)0);
		m_history_46 = ((int)0);
		m_history_47 = ((int)0);
		m_history_48 = ((int)0);
		m_history_49 = ((int)0);
		m_delay_50.reset("m_delay_50", ((int)8192));
		m_history_51 = ((int)0);
		m_history_52 = ((int)0);
		m_coupling_53 = ((t_sample)0.22);
		m_material_54 = ((t_sample)0.35);
		m_pitch_55 = ((t_sample)0.5);
		m_touch_d_56 = ((int)0);
		m_touch_a_57 = ((int)0);
		m_volume_58 = ((t_sample)0.42);
		m_touch_b_59 = ((int)0);
		m_optical_60 = ((int)0);
		m_light_61 = ((t_sample)0.5);
		m_touch_e_62 = ((int)0);
		m_touch_f_63 = ((int)0);
		m_drive_64 = ((int)0);
		m_motion_65 = ((t_sample)0.25);
		m_touch_c_66 = ((int)0);
		__m_slide_67 = 0;
		__m_slide_70 = 0;
		__m_slide_73 = 0;
		__m_slide_76 = 0;
		__m_slide_79 = 0;
		__m_slide_82 = 0;
		__m_slide_85 = 0;
		__m_slide_88 = 0;
		__m_slide_91 = 0;
		__m_slide_94 = 0;
		__m_slide_97 = 0;
		__m_slide_100 = 0;
		__m_slide_103 = 0;
		__m_slide_106 = 0;
		__m_slide_109 = 0;
		__m_slide_112 = 0;
		__m_slide_115 = 0;
		__m_slide_118 = 0;
		__m_slide_121 = 0;
		__m_slide_124 = 0;
		__m_slide_127 = 0;
		__m_slide_130 = 0;
		__m_cycle_133.reset(samplerate, 0);
		__m_cycle_134.reset(samplerate, 0);
		__m_sah_135.reset(0);
		__m_slide_136 = 0;
		__m_cycle_139.reset(samplerate, 0);
		__m_cycle_140.reset(samplerate, 0);
		__m_dcblock_141.reset();
		__m_cycle_142.reset(samplerate, 0);
		__m_cycle_143.reset(samplerate, 0);
		__m_cycle_144.reset(samplerate, 0);
		__m_cycle_145.reset(samplerate, 0);
		__m_cycle_146.reset(samplerate, 0);
		__m_dcblock_147.reset();
		__m_slide_148 = 0;
		__m_cycle_151.reset(samplerate, 0);
		__m_slide_152 = 0;
		__m_slide_155 = 0;
		__m_dcblock_158.reset();
		__m_cycle_159.reset(samplerate, 0);
		__m_cycle_160.reset(samplerate, 0);
		__m_cycle_161.reset(samplerate, 0);
		__m_cycle_163.reset(samplerate, 0);
		__m_cycle_164.reset(samplerate, 0);
		__m_cycle_165.reset(samplerate, 0);
		__m_dcblock_166.reset();
		__m_slide_167 = 0;
		__m_cycle_170.reset(samplerate, 0);
		samples_to_seconds = (1 / samplerate);
		__m_phasor_171.reset(0);
		__m_dcblock_172.reset();
		__m_sah_173.reset(0);
		__m_slide_174 = 0;
		__m_sah_177.reset(0);
		__m_slide_178 = 0;
		__m_sah_181.reset(0);
		__m_slide_182 = 0;
		__m_slide_185 = 0;
		__m_cycle_188.reset(samplerate, 0);
		__m_cycle_189.reset(samplerate, 0);
		__m_cycle_190.reset(samplerate, 0);
		__m_dcblock_191.reset();
		__m_phasor_192.reset(0);
		__m_slide_193 = 0;
		__m_slide_196 = 0;
		__m_slide_199 = 0;
		__m_slide_202 = 0;
		__m_cycle_205.reset(samplerate, 0);
		__m_slide_206 = 0;
		__m_dcblock_209.reset();
		__m_cycle_210.reset(samplerate, 0);
		__m_slide_211 = 0;
		__m_dcblock_214.reset();
		__m_cycle_215.reset(samplerate, 0);
		__m_slide_216 = 0;
		__m_dcblock_219.reset();
		__m_cycle_220.reset(samplerate, 0);
		__m_slide_221 = 0;
		__m_dcblock_224.reset();
		__m_slide_225 = 0;
		__m_dcblock_228.reset();
		__m_dcblock_229.reset();
		__m_slide_230 = 0;
		__m_slide_233 = 0;
		__m_dcblock_236.reset();
		__m_slide_237 = 0;
		__m_dcblock_240.reset();
		__m_slide_241 = 0;
		__m_slide_244 = 0;
		__m_dcblock_247.reset();
		__m_dcblock_248.reset();
		genlib_reset_complete(this);
		
	};
	inline int perform(t_sample ** __ins, t_sample ** __outs, int __n) {
		vectorsize = __n;
		const t_sample * __in1 = __ins[0];
		t_sample * __out1 = __outs[0];
		t_sample * __out2 = __outs[1];
		t_sample * __out3 = __outs[2];
		t_sample * __out4 = __outs[3];
		if (__exception) {
			return __exception;
			
		} else if (( (__in1 == 0) || (__out1 == 0) || (__out2 == 0) || (__out3 == 0) || (__out4 == 0) )) {
			__exception = GENLIB_ERR_NULL_BUFFER;
			return __exception;
			
		};
		t_sample clamp_36161 = ((m_motion_65 <= ((int)0)) ? ((int)0) : ((m_motion_65 >= ((int)1)) ? ((int)1) : m_motion_65));
		t_sample pow_36162 = safepow(clamp_36161, ((t_sample)1.5));
		t_sample gen_36163 = pow_36162;
		t_sample mstosamps_35349 = (((int)500) * (samplerate * 0.001));
		t_sample mstosamps_35355 = (((int)120) * (samplerate * 0.001));
		t_sample clamp_35338 = ((m_coupling_53 <= ((int)0)) ? ((int)0) : ((m_coupling_53 >= ((int)1)) ? ((int)1) : m_coupling_53));
		t_sample iup_68 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_69 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35336 = ((m_motion_65 <= ((int)0)) ? ((int)0) : ((m_motion_65 >= ((int)1)) ? ((int)1) : m_motion_65));
		t_sample iup_71 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_72 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35352 = ((gen_36163 <= ((int)0)) ? ((int)0) : ((gen_36163 >= ((int)1)) ? ((int)1) : gen_36163));
		t_sample iup_74 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_75 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35346 = ((m_optical_60 <= ((int)0)) ? ((int)0) : ((m_optical_60 >= ((int)1)) ? ((int)1) : m_optical_60));
		t_sample iup_77 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_78 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35344 = ((m_drive_64 <= ((int)0)) ? ((int)0) : ((m_drive_64 >= ((int)1)) ? ((int)1) : m_drive_64));
		t_sample iup_80 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_81 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35340 = ((m_light_61 <= ((int)0)) ? ((int)0) : ((m_light_61 >= ((int)1)) ? ((int)1) : m_light_61));
		t_sample iup_83 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_84 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35342 = ((m_volume_58 <= ((int)0)) ? ((int)0) : ((m_volume_58 >= ((int)1)) ? ((int)1) : m_volume_58));
		t_sample iup_86 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_87 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35334 = ((m_material_54 <= ((int)0)) ? ((int)0) : ((m_material_54 >= ((int)1)) ? ((int)1) : m_material_54));
		t_sample iup_89 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_90 = (1 / maximum(1, abs(((int)7000))));
		t_sample clamp_35322 = ((m_touch_c_66 <= ((int)0)) ? ((int)0) : ((m_touch_c_66 >= ((int)1)) ? ((int)1) : m_touch_c_66));
		t_sample mstosamps_35351 = (((int)450) * (samplerate * 0.001));
		t_sample iup_92 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_93 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_95 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_96 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35318 = ((m_touch_a_57 <= ((int)0)) ? ((int)0) : ((m_touch_a_57 >= ((int)1)) ? ((int)1) : m_touch_a_57));
		t_sample iup_98 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_99 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_101 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_102 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35328 = ((m_touch_f_63 <= ((int)0)) ? ((int)0) : ((m_touch_f_63 >= ((int)1)) ? ((int)1) : m_touch_f_63));
		t_sample iup_104 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_105 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_107 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_108 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35326 = ((m_touch_e_62 <= ((int)0)) ? ((int)0) : ((m_touch_e_62 >= ((int)1)) ? ((int)1) : m_touch_e_62));
		t_sample iup_110 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_111 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_113 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_114 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35324 = ((m_touch_d_56 <= ((int)0)) ? ((int)0) : ((m_touch_d_56 >= ((int)1)) ? ((int)1) : m_touch_d_56));
		t_sample iup_116 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_117 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_119 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_120 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35320 = ((m_touch_b_59 <= ((int)0)) ? ((int)0) : ((m_touch_b_59 >= ((int)1)) ? ((int)1) : m_touch_b_59));
		t_sample iup_122 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_123 = (1 / maximum(1, abs(mstosamps_35351)));
		t_sample iup_125 = (1 / maximum(1, abs(mstosamps_35349)));
		t_sample idown_126 = (1 / maximum(1, abs(mstosamps_35355)));
		t_sample clamp_35330 = ((m_pitch_55 <= ((int)0)) ? ((int)0) : ((m_pitch_55 >= ((int)1)) ? ((int)1) : m_pitch_55));
		t_sample iup_128 = (1 / maximum(1, abs(((int)3000))));
		t_sample idown_129 = (1 / maximum(1, abs(((int)7000))));
		t_sample iup_131 = (1 / maximum(1, abs(((int)18))));
		t_sample idown_132 = (1 / maximum(1, abs(((int)18))));
		t_sample iup_137 = (1 / maximum(1, abs(((int)40000))));
		t_sample idown_138 = (1 / maximum(1, abs(((int)120000))));
		t_sample iup_149 = (1 / maximum(1, abs(((int)400))));
		t_sample idown_150 = (1 / maximum(1, abs(((int)400))));
		t_sample iup_153 = (1 / maximum(1, abs(((int)4))));
		t_sample idown_154 = (1 / maximum(1, abs(((int)4))));
		t_sample iup_156 = (1 / maximum(1, abs(((int)40))));
		t_sample idown_157 = (1 / maximum(1, abs(((int)40))));
		int min_162 = (-1);
		t_sample iup_168 = (1 / maximum(1, abs(((int)7))));
		t_sample idown_169 = (1 / maximum(1, abs(((int)7))));
		samples_to_seconds = (1 / samplerate);
		t_sample iup_175 = (1 / maximum(1, abs(((int)360))));
		t_sample idown_176 = (1 / maximum(1, abs(((int)1800))));
		t_sample rdiv_35605 = safediv(((t_sample)0.9), samplerate);
		t_sample rsub_35606 = (((int)1) - rdiv_35605);
		t_sample iup_179 = (1 / maximum(1, abs(((int)1))));
		t_sample idown_180 = (1 / maximum(1, abs(((int)6000))));
		t_sample iup_183 = (1 / maximum(1, abs(((int)2400))));
		t_sample idown_184 = (1 / maximum(1, abs(((int)6500))));
		t_sample iup_186 = (1 / maximum(1, abs(((int)4000))));
		t_sample idown_187 = (1 / maximum(1, abs(((int)7000))));
		t_sample mstosamps_35754 = (((t_sample)0.1075) * (samplerate * 0.001));
		t_sample mstosamps_35752 = (((int)17) * (samplerate * 0.001));
		t_sample iup_194 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample idown_195 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample iup_197 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample idown_198 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample iup_200 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample idown_201 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample iup_203 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample idown_204 = (1 / maximum(1, abs(mstosamps_35754)));
		t_sample mstosamps_35814 = (((t_sample)0.1275) * (samplerate * 0.001));
		t_sample max_35815 = ((mstosamps_35814 < ((t_sample)1.2)) ? ((t_sample)1.2) : mstosamps_35814);
		t_sample iup_207 = (1 / maximum(1, abs(max_35815)));
		t_sample idown_208 = (1 / maximum(1, abs(max_35815)));
		t_sample iup_212 = (1 / maximum(1, abs(max_35815)));
		t_sample idown_213 = (1 / maximum(1, abs(max_35815)));
		t_sample iup_217 = (1 / maximum(1, abs(max_35815)));
		t_sample idown_218 = (1 / maximum(1, abs(max_35815)));
		t_sample iup_222 = (1 / maximum(1, abs(max_35815)));
		t_sample idown_223 = (1 / maximum(1, abs(max_35815)));
		t_sample iup_226 = (1 / maximum(1, abs(((int)1200))));
		t_sample idown_227 = (1 / maximum(1, abs(((int)12000))));
		t_sample iup_231 = (1 / maximum(1, abs(((int)1800))));
		t_sample idown_232 = (1 / maximum(1, abs(((int)18000))));
		t_sample iup_234 = (1 / maximum(1, abs(((int)4))));
		t_sample idown_235 = (1 / maximum(1, abs(((int)4))));
		t_sample iup_238 = (1 / maximum(1, abs(((int)4))));
		t_sample idown_239 = (1 / maximum(1, abs(((int)4))));
		t_sample iup_242 = (1 / maximum(1, abs(((int)1800))));
		t_sample idown_243 = (1 / maximum(1, abs(((int)18000))));
		t_sample iup_245 = (1 / maximum(1, abs(((int)8000))));
		t_sample idown_246 = (1 / maximum(1, abs(((int)22000))));
		t_sample mstosamps_35934 = (((int)210) * (samplerate * 0.001));
		t_sample t_35935 = exp(safediv(-6.9077552789821, mstosamps_35934));
		t_sample mul_35982 = (samplerate * ((t_sample)0.45));
		t_sample mul_35959 = (samplerate * ((t_sample)0.45));
		while ((__n--)) {
			const t_sample in1 = (*(__in1++));
			__m_slide_67 = fixdenorm((__m_slide_67 + (((clamp_35338 > __m_slide_67) ? iup_68 : idown_69) * (clamp_35338 - __m_slide_67))));
			t_sample slide_35339 = __m_slide_67;
			t_sample gen_35371 = slide_35339;
			__m_slide_70 = fixdenorm((__m_slide_70 + (((clamp_35336 > __m_slide_70) ? iup_71 : idown_72) * (clamp_35336 - __m_slide_70))));
			t_sample slide_35337 = __m_slide_70;
			t_sample gen_35370 = slide_35337;
			__m_slide_73 = fixdenorm((__m_slide_73 + (((clamp_35352 > __m_slide_73) ? iup_74 : idown_75) * (clamp_35352 - __m_slide_73))));
			t_sample slide_35353 = __m_slide_73;
			t_sample gen_35376 = slide_35353;
			__m_slide_76 = fixdenorm((__m_slide_76 + (((clamp_35346 > __m_slide_76) ? iup_77 : idown_78) * (clamp_35346 - __m_slide_76))));
			t_sample slide_35347 = __m_slide_76;
			t_sample gen_35375 = slide_35347;
			__m_slide_79 = fixdenorm((__m_slide_79 + (((clamp_35344 > __m_slide_79) ? iup_80 : idown_81) * (clamp_35344 - __m_slide_79))));
			t_sample slide_35345 = __m_slide_79;
			__m_slide_82 = fixdenorm((__m_slide_82 + (((clamp_35340 > __m_slide_82) ? iup_83 : idown_84) * (clamp_35340 - __m_slide_82))));
			t_sample slide_35341 = __m_slide_82;
			t_sample gen_35372 = slide_35341;
			__m_slide_85 = fixdenorm((__m_slide_85 + (((clamp_35342 > __m_slide_85) ? iup_86 : idown_87) * (clamp_35342 - __m_slide_85))));
			t_sample slide_35343 = __m_slide_85;
			__m_slide_88 = fixdenorm((__m_slide_88 + (((clamp_35334 > __m_slide_88) ? iup_89 : idown_90) * (clamp_35334 - __m_slide_88))));
			t_sample slide_35335 = __m_slide_88;
			t_sample gen_35369 = slide_35335;
			__m_slide_91 = fixdenorm((__m_slide_91 + (((clamp_35322 > __m_slide_91) ? iup_92 : idown_93) * (clamp_35322 - __m_slide_91))));
			t_sample slide_35323 = __m_slide_91;
			__m_slide_94 = fixdenorm((__m_slide_94 + (((slide_35323 > __m_slide_94) ? iup_95 : idown_96) * (slide_35323 - __m_slide_94))));
			t_sample slide_35358 = __m_slide_94;
			t_sample gen_35364 = slide_35358;
			__m_slide_97 = fixdenorm((__m_slide_97 + (((clamp_35318 > __m_slide_97) ? iup_98 : idown_99) * (clamp_35318 - __m_slide_97))));
			t_sample slide_35319 = __m_slide_97;
			__m_slide_100 = fixdenorm((__m_slide_100 + (((slide_35319 > __m_slide_100) ? iup_101 : idown_102) * (slide_35319 - __m_slide_100))));
			t_sample slide_35356 = __m_slide_100;
			t_sample gen_35362 = slide_35356;
			__m_slide_103 = fixdenorm((__m_slide_103 + (((clamp_35328 > __m_slide_103) ? iup_104 : idown_105) * (clamp_35328 - __m_slide_103))));
			t_sample slide_35329 = __m_slide_103;
			__m_slide_106 = fixdenorm((__m_slide_106 + (((slide_35329 > __m_slide_106) ? iup_107 : idown_108) * (slide_35329 - __m_slide_106))));
			t_sample slide_35361 = __m_slide_106;
			t_sample gen_35367 = slide_35361;
			__m_slide_109 = fixdenorm((__m_slide_109 + (((clamp_35326 > __m_slide_109) ? iup_110 : idown_111) * (clamp_35326 - __m_slide_109))));
			t_sample slide_35327 = __m_slide_109;
			__m_slide_112 = fixdenorm((__m_slide_112 + (((slide_35327 > __m_slide_112) ? iup_113 : idown_114) * (slide_35327 - __m_slide_112))));
			t_sample slide_35360 = __m_slide_112;
			t_sample gen_35366 = slide_35360;
			__m_slide_115 = fixdenorm((__m_slide_115 + (((clamp_35324 > __m_slide_115) ? iup_116 : idown_117) * (clamp_35324 - __m_slide_115))));
			t_sample slide_35325 = __m_slide_115;
			__m_slide_118 = fixdenorm((__m_slide_118 + (((slide_35325 > __m_slide_118) ? iup_119 : idown_120) * (slide_35325 - __m_slide_118))));
			t_sample slide_35359 = __m_slide_118;
			t_sample gen_35365 = slide_35359;
			__m_slide_121 = fixdenorm((__m_slide_121 + (((clamp_35320 > __m_slide_121) ? iup_122 : idown_123) * (clamp_35320 - __m_slide_121))));
			t_sample slide_35321 = __m_slide_121;
			__m_slide_124 = fixdenorm((__m_slide_124 + (((slide_35321 > __m_slide_124) ? iup_125 : idown_126) * (slide_35321 - __m_slide_124))));
			t_sample slide_35357 = __m_slide_124;
			t_sample gen_35363 = slide_35357;
			__m_slide_127 = fixdenorm((__m_slide_127 + (((clamp_35330 > __m_slide_127) ? iup_128 : idown_129) * (clamp_35330 - __m_slide_127))));
			t_sample slide_35331 = __m_slide_127;
			t_sample sub_36203 = (slide_35331 - ((int)0));
			t_sample scale_36200 = ((safepow((sub_36203 * ((t_sample)1)), ((int)1)) * ((int)24)) + ((int)24));
			t_sample scale_35332 = scale_36200;
			t_sample mtof_35333 = mtof(scale_35332, ((int)440));
			t_sample gen_35368 = mtof_35333;
			t_sample add_35389 = (m_history_44 + m_history_48);
			t_sample add_35390 = (add_35389 + m_history_45);
			t_sample add_35391 = (add_35390 + m_history_46);
			t_sample add_35392 = (add_35391 + m_history_43);
			t_sample add_35393 = (add_35392 + m_history_47);
			t_sample gen_35394 = add_35393;
			t_sample pow_35397 = safepow(gen_35371, ((int)2));
			t_sample mul_35398 = (pow_35397 * ((t_sample)3.8));
			t_sample mul_35395 = (m_history_2 * ((t_sample)0.28));
			t_sample add_35396 = (gen_35394 + mul_35395);
			t_sample sub_35440 = (add_35396 - m_history_48);
			t_sample mul_35441 = (sub_35440 * mul_35398);
			t_sample tanh_35442 = emor_math::Tanh(mul_35441);
			t_sample sub_36207 = (gen_35363 - ((int)0));
			t_sample scale_36204 = ((safepow((sub_36207 * ((t_sample)1)), ((int)1)) * ((t_sample)0.8)) + ((t_sample)0.4));
			t_sample scale_35475 = scale_36204;
			t_sample noise_35469 = noise();
			__m_slide_130 = fixdenorm((__m_slide_130 + (((noise_35469 > __m_slide_130) ? iup_131 : idown_132) * (noise_35469 - __m_slide_130))));
			t_sample slide_35470 = __m_slide_130;
			t_sample sub_36215 = (gen_35369 - ((int)0));
			t_sample scale_36212 = ((safepow((sub_36215 * ((t_sample)1)), ((int)1)) * ((t_sample)0.145)) + ((t_sample)0.015));
			t_sample scale_35471 = scale_36212;
			t_sample mul_35472 = (slide_35470 * scale_35471);
			t_sample mul_35449 = (tanh_35442 * ((t_sample)0.28));
			t_sample sub_36219 = (gen_35370 - ((int)0));
			t_sample scale_36216 = ((safepow((sub_36219 * ((t_sample)1)), ((int)1)) * ((t_sample)0.179)) + ((t_sample)0.011));
			t_sample scale_35460 = scale_36216;
			__m_cycle_133.freq(scale_35460);
			t_sample cycle_35461 = __m_cycle_133(__sinedata);
			t_sample cycleindex_35462 = __m_cycle_133.phase();
			t_sample mul_35463 = (cycle_35461 * ((t_sample)0.8));
			t_sample add_35464 = (mul_35463 + ((t_sample)130.81));
			__m_cycle_134.freq(add_35464);
			t_sample cycle_35465 = __m_cycle_134(__sinedata);
			t_sample cycleindex_35466 = __m_cycle_134.phase();
			t_sample mul_35468 = (cycle_35465 * ((t_sample)0.135));
			t_sample add_35473 = (mul_35468 + mul_35472);
			t_sample noise_35443 = noise();
			t_sample noise_35444 = noise();
			int gt_35445 = (noise_35444 > ((t_sample)0.99997));
			t_sample sah_35446 = __m_sah_135(noise_35443, gt_35445, ((int)0));
			__m_slide_136 = fixdenorm((__m_slide_136 + (((sah_35446 > __m_slide_136) ? iup_137 : idown_138) * (sah_35446 - __m_slide_136))));
			t_sample slide_35447 = __m_slide_136;
			t_sample mul_35448 = (slide_35447 * ((t_sample)0.11));
			t_sample add_35450 = (mul_35448 + mul_35449);
			t_sample add_35451 = (add_35450 + ((int)1));
			t_sample mul_35452 = (add_35451 * ((t_sample)65.406));
			__m_cycle_139.freq(mul_35452);
			t_sample cycle_35454 = __m_cycle_139(__sinedata);
			t_sample cycleindex_35455 = __m_cycle_139.phase();
			t_sample mul_35453 = (add_35451 * ((t_sample)98.19));
			__m_cycle_140.freq(mul_35453);
			t_sample cycle_35456 = __m_cycle_140(__sinedata);
			t_sample cycleindex_35457 = __m_cycle_140.phase();
			t_sample mul_35458 = (cycle_35456 * ((t_sample)0.47));
			t_sample add_35459 = (cycle_35454 + mul_35458);
			t_sample add_35474 = (add_35459 + add_35473);
			t_sample mul_35476 = (add_35474 * scale_35475);
			t_sample dcblock_35477 = __m_dcblock_141(mul_35476);
			t_sample tanh_35478 = emor_math::Tanh(dcblock_35477);
			t_sample mul_35479 = (tanh_35478 * gen_35363);
			t_sample mul_35480 = (mul_35479 * ((t_sample)0.4));
			t_sample gen_35481 = mul_35480;
			t_sample gen_35713 = gen_35481;
			t_sample sub_35656 = (add_35396 - m_history_47);
			t_sample mul_35657 = (sub_35656 * mul_35398);
			t_sample tanh_35658 = emor_math::Tanh(mul_35657);
			t_sample sub_36223 = (gen_35370 - ((int)0));
			t_sample scale_36220 = ((safepow((sub_36223 * ((t_sample)1)), ((int)1)) * ((t_sample)0.217)) + ((t_sample)0.013));
			t_sample scale_35683 = scale_36220;
			__m_cycle_142.freq(scale_35683);
			t_sample cycle_35684 = __m_cycle_142(__sinedata);
			t_sample cycleindex_35685 = __m_cycle_142.phase();
			t_sample mul_35686 = (cycle_35684 * ((t_sample)0.13));
			t_sample add_35687 = (mul_35686 + ((t_sample)0.82));
			t_sample mul_35673 = (((t_sample)0.5) * gen_35367);
			t_sample mul_35675 = (gen_35369 * mul_35673);
			t_sample sub_36227 = (mul_35675 - ((int)0));
			t_sample scale_36224 = ((safepow((sub_36227 * ((t_sample)1)), ((int)1)) * ((t_sample)0.575)) + ((t_sample)0.025));
			t_sample scale_35676 = scale_36224;
			t_sample mul_35659 = (tanh_35658 * ((t_sample)0.8));
			t_sample add_35660 = (mul_35659 + ((int)2));
			t_sample mul_35661 = (gen_35368 * add_35660);
			__m_cycle_143.freq(mul_35661);
			t_sample cycle_35662 = __m_cycle_143(__sinedata);
			t_sample cycleindex_35663 = __m_cycle_143.phase();
			t_sample mul_35664 = (mul_35661 * ((t_sample)1.5002));
			__m_cycle_144.freq(mul_35664);
			t_sample cycle_35667 = __m_cycle_144(__sinedata);
			t_sample cycleindex_35668 = __m_cycle_144.phase();
			t_sample mul_35674 = (cycle_35667 * ((t_sample)0.48));
			t_sample add_35680 = (cycle_35662 + mul_35674);
			t_sample mul_35665 = (mul_35661 * ((t_sample)2.5007));
			__m_cycle_145.freq(mul_35665);
			t_sample cycle_35669 = __m_cycle_145(__sinedata);
			t_sample cycleindex_35670 = __m_cycle_145.phase();
			t_sample mul_35677 = (cycle_35669 * scale_35676);
			t_sample mul_35666 = (mul_35661 * ((t_sample)3.5011));
			__m_cycle_146.freq(mul_35666);
			t_sample cycle_35671 = __m_cycle_146(__sinedata);
			t_sample cycleindex_35672 = __m_cycle_146.phase();
			t_sample mul_35678 = (cycle_35671 * mul_35673);
			t_sample mul_35679 = (mul_35678 * ((t_sample)0.14));
			t_sample add_35681 = (mul_35677 + mul_35679);
			t_sample add_35682 = (add_35680 + add_35681);
			t_sample mul_35688 = (add_35682 * add_35687);
			t_sample dcblock_35689 = __m_dcblock_147(mul_35688);
			t_sample tanh_35690 = emor_math::Tanh(dcblock_35689);
			t_sample mul_35691 = (tanh_35690 * gen_35367);
			t_sample mul_35692 = (mul_35691 * ((t_sample)0.37));
			t_sample gen_35693 = mul_35692;
			t_sample gen_35717 = gen_35693;
			t_sample abs_35703 = fabs(tanh_35658);
			t_sample sub_35534 = (add_35396 - m_history_46);
			t_sample mul_35535 = (sub_35534 * mul_35398);
			t_sample tanh_35536 = emor_math::Tanh(mul_35535);
			t_sample sub_36231 = (gen_35365 - ((int)0));
			t_sample scale_36228 = ((safepow((sub_36231 * ((t_sample)1)), ((int)1)) * ((t_sample)1.4)) + ((t_sample)0.6));
			t_sample scale_35583 = scale_36228;
			t_sample noise_35537 = noise();
			__m_slide_148 = fixdenorm((__m_slide_148 + (((noise_35537 > __m_slide_148) ? iup_149 : idown_150) * (noise_35537 - __m_slide_148))));
			t_sample slide_35540 = __m_slide_148;
			t_sample mul_35543 = (slide_35540 * ((int)4));
			t_sample mul_35547 = (noise_35537 * ((t_sample)0.12));
			t_sample sub_36239 = (gen_35370 - ((int)0));
			t_sample scale_36236 = ((safepow((sub_36239 * ((t_sample)1)), ((int)1)) * ((t_sample)0.271)) + ((t_sample)0.019));
			t_sample scale_35577 = scale_36236;
			__m_cycle_151.freq(scale_35577);
			t_sample cycle_35578 = __m_cycle_151(__sinedata);
			t_sample cycleindex_35579 = __m_cycle_151.phase();
			t_sample mul_35580 = (cycle_35578 * ((t_sample)0.18));
			t_sample add_35581 = (mul_35580 + ((t_sample)0.78));
			__m_slide_152 = fixdenorm((__m_slide_152 + (((noise_35537 > __m_slide_152) ? iup_153 : idown_154) * (noise_35537 - __m_slide_152))));
			t_sample slide_35538 = __m_slide_152;
			t_sample mul_35541 = (slide_35538 * ((t_sample)0.5));
			__m_slide_155 = fixdenorm((__m_slide_155 + (((noise_35537 > __m_slide_155) ? iup_156 : idown_157) * (noise_35537 - __m_slide_155))));
			t_sample slide_35539 = __m_slide_155;
			t_sample mul_35542 = (slide_35539 * ((t_sample)1.5));
			t_sample add_35544 = (mul_35541 + mul_35542);
			t_sample add_35545 = (add_35544 + mul_35543);
			t_sample mix_36240 = (add_35545 + (gen_35369 * (mul_35547 - add_35545)));
			t_sample mix_35548 = mix_36240;
			t_sample mul_35549 = (tanh_35536 * ((t_sample)0.9));
			t_sample add_35550 = (mul_35549 + ((int)2));
			t_sample mul_35551 = (gen_35368 * add_35550);
			t_sample mul_35568 = (m_history_52 * ((t_sample)0.984064));
			t_sample clamp_35553 = ((mul_35551 <= ((int)25)) ? ((int)25) : ((mul_35551 >= ((int)11000)) ? ((int)11000) : mul_35551));
			t_sample div_35554 = safediv(clamp_35553, samplerate);
			t_sample mul_35555 = (div_35554 * ((t_sample)6.283185));
			t_sample sin_35557 = emor_math::Sin(mul_35555);
			t_sample mul_35563 = (((t_sample)0.008) * sin_35557);
			t_sample mul_35564 = (mix_35548 * mul_35563);
			t_sample cos_35556 = emor_math::Cos(mul_35555);
			t_sample mul_35559 = (cos_35556 * ((t_sample)0.992));
			t_sample mul_35560 = (mul_35559 * ((int)2));
			t_sample mul_35567 = (m_history_51 * mul_35560);
			t_sample sub_35569 = (mul_35567 - mul_35568);
			t_sample add_35570 = (mul_35564 + sub_35569);
			t_sample tanh_35571 = emor_math::Tanh(add_35570);
			t_sample gen_35574 = tanh_35571;
			t_sample history_35566_next_35572 = fixdenorm(m_history_51);
			t_sample history_35565_next_35573 = fixdenorm(tanh_35571);
			t_sample mul_35575 = (gen_35574 * ((int)3));
			t_sample mix_36241 = (mix_35548 + (((t_sample)0.44) * (mul_35575 - mix_35548)));
			t_sample mix_35576 = mix_36241;
			t_sample mul_35582 = (mix_35576 * add_35581);
			t_sample mul_35584 = (mul_35582 * scale_35583);
			t_sample dcblock_35585 = __m_dcblock_158(mul_35584);
			t_sample tanh_35586 = emor_math::Tanh(dcblock_35585);
			t_sample mul_35587 = (tanh_35586 * gen_35365);
			t_sample mul_35588 = (mul_35587 * ((t_sample)0.75));
			t_sample gen_35589 = mul_35588;
			t_sample gen_35715 = gen_35589;
			t_sample abs_35699 = fabs(tanh_35536);
			t_sample sub_35482 = (add_35396 - m_history_45);
			t_sample mul_35483 = (sub_35482 * mul_35398);
			t_sample tanh_35484 = emor_math::Tanh(mul_35483);
			t_sample clamp_35531 = ((gen_35364 <= ((int)0)) ? ((int)0) : ((gen_35364 >= ((int)1)) ? ((int)1) : gen_35364));
			t_sample sub_36245 = (gen_35370 - ((int)0));
			t_sample scale_36242 = ((safepow((sub_36245 * ((t_sample)1)), ((int)1)) * ((t_sample)0.096)) + ((t_sample)0.009));
			t_sample scale_35486 = scale_36242;
			__m_cycle_159.freq(scale_35486);
			t_sample cycle_35487 = __m_cycle_159(__sinedata);
			t_sample cycleindex_35488 = __m_cycle_159.phase();
			t_sample mul_35489 = (cycle_35487 * ((t_sample)0.0009));
			t_sample add_35490 = (mul_35489 + ((int)1));
			t_sample gen_35501 = add_35490;
			t_sample mul_35491 = (scale_35486 * ((t_sample)0.731));
			__m_cycle_160.freq(mul_35491);
			t_sample cycle_35492 = __m_cycle_160(__sinedata);
			t_sample cycleindex_35493 = __m_cycle_160.phase();
			t_sample mul_35494 = (cycle_35492 * ((t_sample)0.0006));
			t_sample add_35495 = (mul_35494 + ((int)1));
			t_sample gen_35502 = add_35495;
			t_sample mul_35496 = (scale_35486 * ((t_sample)0.413));
			__m_cycle_161.freq(mul_35496);
			t_sample cycle_35497 = __m_cycle_161(__sinedata);
			t_sample cycleindex_35498 = __m_cycle_161.phase();
			t_sample mul_35499 = (cycle_35497 * ((t_sample)0.17));
			t_sample add_35500 = (mul_35499 + ((t_sample)0.8));
			t_sample gen_35503 = add_35500;
			t_sample mul_35485 = (gen_35368 * ((int)12));
			t_sample mul_35522 = (gen_35369 * ((t_sample)0.5));
			t_sample sub_36249 = (mul_35522 - ((int)0));
			t_sample scale_36246 = ((safepow((sub_36249 * ((t_sample)1)), ((int)1)) * ((t_sample)0.12)) + ((t_sample)0.03));
			t_sample scale_35523 = scale_36246;
			t_sample sub_36253 = (gen_35369 - ((int)0));
			t_sample scale_36250 = ((safepow((sub_36253 * ((t_sample)1)), ((int)1)) * ((t_sample)0.0024000000000002)) + ((t_sample)1.0008));
			t_sample scale_35512 = scale_36250;
			t_sample clamp_35504 = ((tanh_35484 <= min_162) ? min_162 : ((tanh_35484 >= ((int)1)) ? ((int)1) : tanh_35484));
			t_sample mul_35505 = (clamp_35504 * ((t_sample)0.14));
			t_sample add_35506 = (mul_35505 + ((int)1));
			t_sample mul_35507 = (mul_35485 * add_35506);
			t_sample mul_35508 = (mul_35507 * gen_35501);
			__m_cycle_163.freq(mul_35508);
			t_sample cycle_35509 = __m_cycle_163(__sinedata);
			t_sample cycleindex_35510 = __m_cycle_163.phase();
			t_sample mul_35511 = (cycle_35509 * ((t_sample)0.58));
			t_sample mul_35518 = (mul_35507 * ((t_sample)2.0031));
			t_sample mul_35519 = (mul_35518 * gen_35501);
			__m_cycle_164.freq(mul_35519);
			t_sample cycle_35520 = __m_cycle_164(__sinedata);
			t_sample cycleindex_35521 = __m_cycle_164.phase();
			t_sample mul_35524 = (cycle_35520 * scale_35523);
			t_sample mul_35513 = (mul_35507 * scale_35512);
			t_sample mul_35514 = (mul_35513 * gen_35502);
			__m_cycle_165.freq(mul_35514);
			t_sample cycle_35515 = __m_cycle_165(__sinedata);
			t_sample cycleindex_35516 = __m_cycle_165.phase();
			t_sample mul_35517 = (cycle_35515 * ((t_sample)0.34));
			t_sample add_35525 = (mul_35511 + mul_35517);
			t_sample add_35526 = (add_35525 + mul_35524);
			t_sample gen_35527 = add_35526;
			t_sample mul_35528 = (gen_35527 * gen_35503);
			t_sample dcblock_35529 = __m_dcblock_166(mul_35528);
			t_sample mul_35530 = (dcblock_35529 * ((t_sample)0.24));
			t_sample mul_35532 = (mul_35530 * clamp_35531);
			t_sample gen_35533 = mul_35532;
			t_sample gen_35714 = gen_35533;
			t_sample abs_35697 = fabs(tanh_35484);
			t_sample sub_35399 = (add_35396 - m_history_44);
			t_sample mul_35400 = (sub_35399 * mul_35398);
			t_sample tanh_35401 = emor_math::Tanh(mul_35400);
			t_sample sub_36261 = (gen_35362 - ((int)0));
			t_sample scale_36258 = ((safepow((sub_36261 * ((t_sample)1)), ((int)1)) * ((t_sample)0.67)) + ((t_sample)0.18));
			t_sample sub_36265 = (gen_35369 - ((int)0));
			t_sample scale_36262 = ((safepow((sub_36265 * ((t_sample)1)), ((int)1)) * ((t_sample)0.021)) + ((t_sample)0.972));
			t_sample sub_36269 = (gen_35369 - ((int)0));
			t_sample scale_36266 = ((safepow((sub_36269 * ((t_sample)1)), ((int)1)) * ((t_sample)0.54)) + ((t_sample)0.24));
			t_sample scale_35413 = scale_36266;
			t_sample mul_35406 = (tanh_35401 * ((t_sample)0.42));
			t_sample noise_35417 = noise();
			__m_slide_167 = fixdenorm((__m_slide_167 + (((noise_35417 > __m_slide_167) ? iup_168 : idown_169) * (noise_35417 - __m_slide_167))));
			t_sample slide_35418 = __m_slide_167;
			t_sample mul_35419 = (slide_35418 * ((t_sample)0.19));
			t_sample sub_36273 = (gen_35370 - ((int)0));
			t_sample scale_36270 = ((safepow((sub_36273 * ((t_sample)1)), ((int)1)) * ((t_sample)0.293)) + ((t_sample)0.017));
			t_sample scale_35402 = scale_36270;
			__m_cycle_170.freq(scale_35402);
			t_sample cycle_35403 = __m_cycle_170(__sinedata);
			t_sample cycleindex_35404 = __m_cycle_170.phase();
			t_sample mul_35405 = (cycle_35403 * ((t_sample)0.004));
			t_sample add_35407 = (mul_35405 + mul_35406);
			t_sample add_35408 = (add_35407 + ((int)1));
			t_sample mul_35409 = (gen_35368 * add_35408);
			t_sample clamp_35410 = ((mul_35409 <= ((int)25)) ? ((int)25) : ((mul_35409 >= ((int)600)) ? ((int)600) : mul_35409));
			t_sample div_35411 = safediv(samplerate, clamp_35410);
			t_sample tap_35427 = m_delay_50.read_linear(div_35411);
			t_sample mix_36274 = (m_history_49 + (((t_sample)0.4) * (tap_35427 - m_history_49)));
			t_sample mix_35429 = mix_36274;
			t_sample mul_35430 = (mix_35429 * scale_36262);
			t_sample phasor_35412 = __m_phasor_171(clamp_35410, samples_to_seconds);
			t_sample triangle_35414 = triangle(phasor_35412, scale_35413);
			t_sample mul_35415 = (triangle_35414 * ((int)2));
			t_sample sub_35416 = (mul_35415 - ((int)1));
			t_sample mix_36275 = (sub_35416 + (((t_sample)0.82) * (mix_35429 - sub_35416)));
			t_sample mix_35433 = mix_36275;
			t_sample dcblock_35434 = __m_dcblock_172(mix_35433);
			t_sample tanh_35435 = emor_math::Tanh(dcblock_35434);
			t_sample mul_35436 = (tanh_35435 * gen_35362);
			t_sample mul_35437 = (mul_35436 * ((t_sample)0.48));
			t_sample gen_35439 = mul_35437;
			t_sample add_35420 = (sub_35416 + mul_35419);
			t_sample mul_35422 = (add_35420 * scale_36258);
			t_sample mul_35423 = (mul_35422 * ((t_sample)0.035));
			t_sample add_35431 = (mul_35423 + mul_35430);
			t_sample tanh_35432 = emor_math::Tanh(add_35431);
			t_sample history_35428_next_35438 = fixdenorm(mix_35429);
			t_sample gen_35712 = gen_35439;
			t_sample sub_35590 = (add_35396 - m_history_43);
			t_sample mul_35591 = (sub_35590 * mul_35398);
			t_sample tanh_35592 = emor_math::Tanh(mul_35591);
			t_sample mul_35618 = (tanh_35592 * ((int)650));
			t_sample noise_35627 = noise();
			t_sample noise_35625 = noise();
			t_sample noise_35599 = noise();
			t_sample noise_35597 = noise();
			t_sample noise_35607 = noise();
			t_sample sub_36279 = (gen_35370 - ((int)0));
			t_sample scale_36276 = ((safepow((sub_36279 * ((t_sample)1)), ((int)1)) * ((t_sample)4.5)) + ((t_sample)0.7));
			t_sample scale_35621 = scale_36276;
			t_sample div_35622 = safediv(scale_35621, samplerate);
			t_sample mul_35623 = (div_35622 * ((int)2));
			t_sample rsub_35624 = (((int)1) - mul_35623);
			int gt_35626 = (noise_35625 > rsub_35624);
			t_sample sah_35628 = __m_sah_173(noise_35627, gt_35626, ((int)0));
			int gt_35629 = (sah_35628 > (-0.55));
			int sub_36283 = (gt_35629 - ((int)0));
			t_sample scale_36280 = ((safepow((sub_36283 * ((t_sample)1)), ((int)1)) * ((t_sample)0.94)) + ((t_sample)0.06));
			t_sample scale_35630 = scale_36280;
			__m_slide_174 = fixdenorm((__m_slide_174 + (((scale_35630 > __m_slide_174) ? iup_175 : idown_176) * (scale_35630 - __m_slide_174))));
			t_sample slide_35631 = __m_slide_174;
			t_sample gen_35633 = slide_35631;
			int gt_35608 = (noise_35607 > rsub_35606);
			t_sample sah_35609 = __m_sah_177(noise_35599, gt_35608, ((int)0));
			int gt_35610 = (sah_35609 > ((t_sample)0.55));
			int sub_36287 = (gt_35610 - ((int)0));
			t_sample scale_36284 = ((safepow((sub_36287 * ((t_sample)1)), ((int)1)) * ((int)1)) + ((int)1));
			t_sample scale_35611 = scale_36284;
			t_sample sub_36291 = (gen_35370 - ((int)0));
			t_sample scale_36288 = ((safepow((sub_36291 * ((t_sample)1)), ((int)1)) * ((t_sample)2.75)) + ((t_sample)0.35));
			t_sample scale_35593 = scale_36288;
			t_sample div_35594 = safediv(scale_35593, samplerate);
			t_sample mul_35595 = (div_35594 * ((int)2));
			t_sample rsub_35596 = (((int)1) - mul_35595);
			int gt_35598 = (noise_35597 > rsub_35596);
			__m_slide_178 = fixdenorm((__m_slide_178 + (((gt_35598 > __m_slide_178) ? iup_179 : idown_180) * (gt_35598 - __m_slide_178))));
			t_sample slide_35614 = __m_slide_178;
			t_sample sah_35600 = __m_sah_181(noise_35599, gt_35598, ((int)0));
			t_sample mul_35615 = (slide_35614 * sah_35600);
			t_sample mul_35616 = (mul_35615 * ((int)90));
			__m_slide_182 = fixdenorm((__m_slide_182 + (((sah_35600 > __m_slide_182) ? iup_183 : idown_184) * (sah_35600 - __m_slide_182))));
			t_sample slide_35601 = __m_slide_182;
			t_sample mul_35602 = (slide_35601 * ((t_sample)0.58));
			t_sample exp_35603 = exp(mul_35602);
			t_sample mul_35604 = (exp_35603 * ((int)610));
			t_sample mul_35612 = (mul_35604 * scale_35611);
			__m_slide_185 = fixdenorm((__m_slide_185 + (((mul_35612 > __m_slide_185) ? iup_186 : idown_187) * (mul_35612 - __m_slide_185))));
			t_sample slide_35613 = __m_slide_185;
			t_sample add_35617 = (slide_35613 + mul_35616);
			t_sample add_35619 = (add_35617 + mul_35618);
			t_sample clamp_35620 = ((add_35619 <= ((int)180)) ? ((int)180) : ((add_35619 >= ((int)1800)) ? ((int)1800) : add_35619));
			t_sample gen_35632 = clamp_35620;
			t_sample mul_35643 = (gen_35632 * ((t_sample)1.731));
			__m_cycle_188.freq(mul_35643);
			t_sample cycle_35644 = __m_cycle_188(__sinedata);
			t_sample cycleindex_35645 = __m_cycle_188.phase();
			t_sample mul_35647 = (cycle_35644 * ((t_sample)0.195));
			t_sample mul_35634 = (gen_35632 * ((t_sample)1.4142));
			__m_cycle_189.freq(mul_35634);
			t_sample cycle_35635 = __m_cycle_189(__sinedata);
			t_sample cycleindex_35636 = __m_cycle_189.phase();
			t_sample mul_35637 = (gen_35369 * gen_35366);
			t_sample sub_36299 = (mul_35637 - ((int)0));
			t_sample scale_36296 = ((safepow((sub_36299 * ((t_sample)1)), ((int)1)) * ((int)30)) + ((int)2));
			t_sample scale_35638 = scale_36296;
			t_sample mul_35639 = (cycle_35635 * scale_35638);
			t_sample add_35640 = (gen_35632 + mul_35639);
			__m_cycle_190.freq(add_35640);
			t_sample cycle_35641 = __m_cycle_190(__sinedata);
			t_sample cycleindex_35642 = __m_cycle_190.phase();
			t_sample add_35648 = (cycle_35641 + mul_35647);
			t_sample mul_35649 = (add_35648 * gen_35633);
			t_sample mul_35650 = (mul_35649 * ((t_sample)0.62));
			t_sample dcblock_35651 = __m_dcblock_191(mul_35650);
			t_sample tanh_35652 = emor_math::Tanh(dcblock_35651);
			t_sample mul_35653 = (tanh_35652 * gen_35366);
			t_sample mul_35654 = (mul_35653 * ((t_sample)0.255));
			t_sample gen_35655 = mul_35654;
			t_sample gen_35716 = gen_35655;
			t_sample abs_35701 = fabs(tanh_35592);
			t_sample abs_35694 = fabs(tanh_35401);
			t_sample abs_35695 = fabs(tanh_35442);
			t_sample add_35696 = (abs_35694 + abs_35695);
			t_sample add_35698 = (add_35696 + abs_35697);
			t_sample add_35700 = (add_35698 + abs_35699);
			t_sample add_35702 = (add_35700 + abs_35701);
			t_sample add_35704 = (add_35702 + abs_35703);
			t_sample mul_35705 = (add_35704 * ((t_sample)0.166667));
			t_sample gen_35718 = mul_35705;
			t_sample history_35384_next_35706 = fixdenorm(gen_35481);
			t_sample history_35388_next_35707 = fixdenorm(gen_35693);
			t_sample history_35386_next_35708 = fixdenorm(gen_35589);
			t_sample history_35385_next_35709 = fixdenorm(gen_35533);
			t_sample history_35383_next_35710 = fixdenorm(gen_35439);
			t_sample history_35387_next_35711 = fixdenorm(gen_35655);
			t_sample mul_35723 = (gen_35716 * ((t_sample)0.26));
			t_sample mul_35734 = (gen_35716 * ((t_sample)0.38));
			t_sample mul_35724 = (gen_35717 * ((t_sample)0.47));
			t_sample add_35727 = (mul_35723 + mul_35724);
			t_sample mul_35735 = (gen_35717 * ((t_sample)0.32));
			t_sample add_35738 = (mul_35734 + mul_35735);
			t_sample mul_35719 = (gen_35712 * ((t_sample)0.58));
			t_sample mul_35730 = (gen_35712 * ((t_sample)0.49));
			t_sample mul_35720 = (gen_35713 * ((t_sample)0.34));
			t_sample add_35725 = (mul_35719 + mul_35720);
			t_sample mul_35731 = (gen_35713 * ((t_sample)0.31));
			t_sample add_35736 = (mul_35730 + mul_35731);
			t_sample mul_35721 = (gen_35714 * ((t_sample)0.27));
			t_sample mul_35732 = (gen_35714 * ((t_sample)0.49));
			t_sample mul_35722 = (gen_35715 * ((t_sample)0.33));
			t_sample add_35726 = (mul_35721 + mul_35722);
			t_sample add_35728 = (add_35725 + add_35726);
			t_sample add_35729 = (add_35728 + add_35727);
			t_sample gen_35743 = add_35729;
			t_sample mul_35733 = (gen_35715 * ((t_sample)0.27));
			t_sample add_35737 = (mul_35732 + mul_35733);
			t_sample add_35739 = (add_35736 + add_35737);
			t_sample add_35740 = (add_35739 + add_35738);
			t_sample gen_35744 = add_35740;
			t_sample add_35741 = (add_35729 + add_35740);
			t_sample mul_35742 = (add_35741 * ((t_sample)0.34));
			t_sample mul_35894 = (gen_35744 * ((t_sample)0.64));
			t_sample mul_35888 = (gen_35743 * ((t_sample)0.64));
			t_sample sub_36303 = (gen_35369 - ((int)0));
			t_sample scale_36300 = ((safepow((sub_36303 * ((t_sample)1)), ((int)1)) * ((t_sample)0.32)) + ((t_sample)0.72));
			t_sample scale_35802 = scale_36300;
			t_sample sub_36311 = (gen_35370 - ((int)0));
			t_sample scale_36308 = ((safepow((sub_36311 * ((t_sample)1)), ((int)1)) * ((int)-390)) + ((int)560));
			t_sample scale_35746 = scale_36308;
			t_sample mstosamps_35750 = (scale_35746 * (samplerate * 0.001));
			t_sample mul_35747 = (scale_35746 * ((t_sample)0.001));
			t_sample rdiv_35748 = safediv(((t_sample)0.5), mul_35747);
			t_sample phasor_35749 = __m_phasor_192(rdiv_35748, samples_to_seconds);
			t_sample add_35755 = (phasor_35749 + ((int)0));
			t_sample wrap_35756 = wrap(add_35755, ((int)0), ((int)1));
			t_sample mul_35757 = (wrap_35756 * mstosamps_35750);
			t_sample add_35758 = (mul_35757 + mstosamps_35752);
			t_sample mul_35759 = (wrap_35756 * ((t_sample)6.283185));
			t_sample cos_35760 = emor_math::Cos(mul_35759);
			t_sample rsub_35761 = (((int)1) - cos_35760);
			t_sample mul_35762 = (rsub_35761 * ((t_sample)0.5));
			t_sample add_35763 = (phasor_35749 + ((t_sample)0.25));
			t_sample wrap_35764 = wrap(add_35763, ((int)0), ((int)1));
			t_sample mul_35765 = (wrap_35764 * mstosamps_35750);
			t_sample add_35766 = (mul_35765 + mstosamps_35752);
			t_sample mul_35767 = (wrap_35764 * ((t_sample)6.283185));
			t_sample cos_35768 = emor_math::Cos(mul_35767);
			t_sample rsub_35769 = (((int)1) - cos_35768);
			t_sample mul_35770 = (rsub_35769 * ((t_sample)0.5));
			t_sample add_35771 = (phasor_35749 + ((t_sample)0.5));
			t_sample wrap_35772 = wrap(add_35771, ((int)0), ((int)1));
			t_sample mul_35773 = (wrap_35772 * mstosamps_35750);
			t_sample add_35774 = (mul_35773 + mstosamps_35752);
			t_sample mul_35775 = (wrap_35772 * ((t_sample)6.283185));
			t_sample cos_35776 = emor_math::Cos(mul_35775);
			t_sample rsub_35777 = (((int)1) - cos_35776);
			t_sample mul_35778 = (rsub_35777 * ((t_sample)0.5));
			t_sample add_35779 = (phasor_35749 + ((t_sample)0.75));
			t_sample wrap_35780 = wrap(add_35779, ((int)0), ((int)1));
			t_sample mul_35781 = (wrap_35780 * mstosamps_35750);
			t_sample add_35782 = (mul_35781 + mstosamps_35752);
			t_sample tap_35788 = m_delay_42.read_linear(add_35758);
			t_sample tap_35789 = m_delay_42.read_linear(add_35766);
			t_sample tap_35790 = m_delay_42.read_linear(add_35774);
			t_sample tap_35791 = m_delay_42.read_linear(add_35782);
			t_sample mul_35792 = (tap_35788 * mul_35762);
			__m_slide_193 = fixdenorm((__m_slide_193 + (((mul_35792 > __m_slide_193) ? iup_194 : idown_195) * (mul_35792 - __m_slide_193))));
			t_sample slide_35793 = __m_slide_193;
			t_sample mul_35796 = (tap_35790 * mul_35778);
			__m_slide_196 = fixdenorm((__m_slide_196 + (((mul_35796 > __m_slide_196) ? iup_197 : idown_198) * (mul_35796 - __m_slide_196))));
			t_sample slide_35797 = __m_slide_196;
			t_sample add_35800 = (slide_35793 + slide_35797);
			t_sample mul_35803 = (add_35800 * scale_35802);
			t_sample gen_35805 = mul_35803;
			t_sample mul_35794 = (tap_35789 * mul_35770);
			__m_slide_199 = fixdenorm((__m_slide_199 + (((mul_35794 > __m_slide_199) ? iup_200 : idown_201) * (mul_35794 - __m_slide_199))));
			t_sample slide_35795 = __m_slide_199;
			t_sample mul_35783 = (wrap_35780 * ((t_sample)6.283185));
			t_sample cos_35784 = emor_math::Cos(mul_35783);
			t_sample rsub_35785 = (((int)1) - cos_35784);
			t_sample mul_35786 = (rsub_35785 * ((t_sample)0.5));
			t_sample mul_35798 = (tap_35791 * mul_35786);
			__m_slide_202 = fixdenorm((__m_slide_202 + (((mul_35798 > __m_slide_202) ? iup_203 : idown_204) * (mul_35798 - __m_slide_202))));
			t_sample slide_35799 = __m_slide_202;
			t_sample add_35801 = (slide_35795 + slide_35799);
			t_sample mul_35804 = (add_35801 * scale_35802);
			t_sample gen_35806 = mul_35804;
			t_sample mul_35895 = (gen_35806 * ((t_sample)0.62));
			t_sample add_35897 = (mul_35894 + mul_35895);
			t_sample mul_35889 = (gen_35805 * ((t_sample)0.62));
			t_sample add_35891 = (mul_35888 + mul_35889);
			t_sample add_35807 = (gen_35805 + gen_35806);
			t_sample mul_35808 = (add_35807 * ((t_sample)0.24));
			t_sample add_35809 = (mul_35742 + mul_35808);
			t_sample mul_35872 = (add_35809 * (-1));
			t_sample mul_35867 = (add_35809 * (-1));
			t_sample sub_36319 = (gen_35371 - ((int)0));
			t_sample scale_36316 = ((safepow((sub_36319 * ((t_sample)1)), ((int)1)) * ((t_sample)0.088)) + ((t_sample)0.885));
			t_sample sub_36323 = (gen_35371 - ((int)0));
			t_sample scale_36320 = ((safepow((sub_36323 * ((t_sample)1)), ((int)1)) * ((t_sample)4.65)) + ((t_sample)0.35));
			t_sample scale_35811 = scale_36320;
			t_sample sub_36327 = (gen_35370 - ((int)0));
			t_sample scale_36324 = ((safepow((sub_36327 * ((t_sample)1)), ((int)1)) * ((t_sample)0.191)) + ((t_sample)0.019));
			t_sample scale_35810 = scale_36324;
			t_sample mul_35816 = (scale_35810 * ((int)1));
			__m_cycle_205.freq(mul_35816);
			t_sample cycle_35817 = __m_cycle_205(__sinedata);
			t_sample cycleindex_35818 = __m_cycle_205.phase();
			t_sample mul_35819 = (cycle_35817 * scale_35811);
			t_sample add_35820 = (mul_35819 + ((int)149));
			t_sample mstosamps_35821 = (add_35820 * (samplerate * 0.001));
			t_sample tap_35823 = m_delay_41.read_linear(mstosamps_35821);
			__m_slide_206 = fixdenorm((__m_slide_206 + (((tap_35823 > __m_slide_206) ? iup_207 : idown_208) * (tap_35823 - __m_slide_206))));
			t_sample slide_35824 = __m_slide_206;
			t_sample dcblock_35825 = __m_dcblock_209(slide_35824);
			t_sample mul_35836 = (scale_35810 * ((t_sample)0.843));
			__m_cycle_210.freq(mul_35836);
			t_sample cycle_35837 = __m_cycle_210(__sinedata);
			t_sample cycleindex_35838 = __m_cycle_210.phase();
			t_sample mul_35839 = (cycle_35837 * scale_35811);
			t_sample add_35840 = (mul_35839 + ((int)263));
			t_sample mstosamps_35841 = (add_35840 * (samplerate * 0.001));
			t_sample tap_35843 = m_delay_40.read_linear(mstosamps_35841);
			__m_slide_211 = fixdenorm((__m_slide_211 + (((tap_35843 > __m_slide_211) ? iup_212 : idown_213) * (tap_35843 - __m_slide_211))));
			t_sample slide_35844 = __m_slide_211;
			t_sample dcblock_35845 = __m_dcblock_214(slide_35844);
			t_sample sub_35878 = (dcblock_35825 - dcblock_35845);
			t_sample mul_35880 = (sub_35878 * ((t_sample)0.62));
			t_sample gen_35885 = mul_35880;
			t_sample mul_35826 = (scale_35810 * ((t_sample)1.137));
			__m_cycle_215.freq(mul_35826);
			t_sample cycle_35827 = __m_cycle_215(__sinedata);
			t_sample cycleindex_35828 = __m_cycle_215.phase();
			t_sample mul_35829 = (cycle_35827 * scale_35811);
			t_sample add_35830 = (mul_35829 + ((int)211));
			t_sample mstosamps_35831 = (add_35830 * (samplerate * 0.001));
			t_sample tap_35833 = m_delay_39.read_linear(mstosamps_35831);
			__m_slide_216 = fixdenorm((__m_slide_216 + (((tap_35833 > __m_slide_216) ? iup_217 : idown_218) * (tap_35833 - __m_slide_216))));
			t_sample slide_35834 = __m_slide_216;
			t_sample dcblock_35835 = __m_dcblock_219(slide_35834);
			t_sample add_35856 = (dcblock_35825 + dcblock_35835);
			t_sample mul_35846 = (scale_35810 * ((t_sample)1.319));
			__m_cycle_220.freq(mul_35846);
			t_sample cycle_35847 = __m_cycle_220(__sinedata);
			t_sample cycleindex_35848 = __m_cycle_220.phase();
			t_sample mul_35849 = (cycle_35847 * scale_35811);
			t_sample add_35850 = (mul_35849 + ((int)337));
			t_sample mstosamps_35851 = (add_35850 * (samplerate * 0.001));
			t_sample tap_35853 = m_delay_38.read_linear(mstosamps_35851);
			__m_slide_221 = fixdenorm((__m_slide_221 + (((tap_35853 > __m_slide_221) ? iup_222 : idown_223) * (tap_35853 - __m_slide_221))));
			t_sample slide_35854 = __m_slide_221;
			t_sample dcblock_35855 = __m_dcblock_224(slide_35854);
			t_sample sub_35879 = (dcblock_35835 - dcblock_35855);
			t_sample mul_35881 = (sub_35879 * ((t_sample)0.62));
			t_sample gen_35886 = mul_35881;
			t_sample add_35857 = (dcblock_35845 + dcblock_35855);
			t_sample add_35858 = (add_35856 + add_35857);
			t_sample mul_35859 = (add_35858 * ((t_sample)0.5));
			t_sample abs_35882 = fabs(mul_35859);
			t_sample mul_35883 = (abs_35882 * gen_35371);
			t_sample mul_35884 = (mul_35883 * ((int)3));
			t_sample gen_35887 = mul_35884;
			t_sample sub_35860 = (dcblock_35825 - mul_35859);
			t_sample mul_35861 = (sub_35860 * scale_36316);
			t_sample tanh_35862 = emor_math::Tanh(mul_35861);
			t_sample add_35863 = (tanh_35862 + add_35809);
			t_sample sub_35869 = (dcblock_35845 - mul_35859);
			t_sample mul_35870 = (sub_35869 * scale_36316);
			t_sample tanh_35871 = emor_math::Tanh(mul_35870);
			t_sample add_35873 = (tanh_35871 + mul_35872);
			t_sample sub_35864 = (dcblock_35835 - mul_35859);
			t_sample mul_35865 = (sub_35864 * scale_36316);
			t_sample tanh_35866 = emor_math::Tanh(mul_35865);
			t_sample add_35868 = (tanh_35866 + mul_35867);
			t_sample sub_35874 = (dcblock_35855 - mul_35859);
			t_sample mul_35875 = (sub_35874 * scale_36316);
			t_sample tanh_35876 = emor_math::Tanh(mul_35875);
			t_sample add_35877 = (tanh_35876 + add_35809);
			__m_slide_225 = fixdenorm((__m_slide_225 + (((gen_35887 > __m_slide_225) ? iup_226 : idown_227) * (gen_35887 - __m_slide_225))));
			t_sample slide_35905 = __m_slide_225;
			t_sample clamp_35906 = ((slide_35905 <= ((int)0)) ? ((int)0) : ((slide_35905 >= ((int)1)) ? ((int)1) : slide_35905));
			t_sample gen_35910 = clamp_35906;
			t_sample mul_35896 = (gen_35886 * ((t_sample)0.83));
			t_sample add_35898 = (add_35897 + mul_35896);
			t_sample dcblock_35899 = __m_dcblock_228(add_35898);
			t_sample gen_35908 = dcblock_35899;
			t_sample abs_35901 = fabs(dcblock_35899);
			t_sample mul_35890 = (gen_35885 * ((t_sample)0.83));
			t_sample add_35892 = (add_35891 + mul_35890);
			t_sample dcblock_35893 = __m_dcblock_229(add_35892);
			t_sample gen_35907 = dcblock_35893;
			t_sample abs_35900 = fabs(dcblock_35893);
			t_sample add_35902 = (abs_35900 + abs_35901);
			__m_slide_230 = fixdenorm((__m_slide_230 + (((add_35902 > __m_slide_230) ? iup_231 : idown_232) * (add_35902 - __m_slide_230))));
			t_sample slide_35903 = __m_slide_230;
			t_sample clamp_35904 = ((slide_35903 <= ((int)0)) ? ((int)0) : ((slide_35903 >= ((int)1)) ? ((int)1) : slide_35903));
			t_sample mul_36169 = (gen_35376 * ((t_sample)0.52));
			t_sample sub_36331 = (gen_35376 - ((int)0));
			t_sample scale_36328 = ((safepow((sub_36331 * ((t_sample)1)), ((int)1)) * ((int)530)) + ((int)230));
			t_sample scale_36164 = scale_36328;
			t_sample mstosamps_36166 = (scale_36164 * (samplerate * 0.001));
			t_sample tap_36171 = m_delay_37.read_linear(mstosamps_36166);
			__m_slide_233 = fixdenorm((__m_slide_233 + (((tap_36171 > __m_slide_233) ? iup_234 : idown_235) * (tap_36171 - __m_slide_233))));
			t_sample slide_36174 = __m_slide_233;
			t_sample dcblock_36176 = __m_dcblock_236(slide_36174);
			t_sample mul_36184 = (dcblock_36176 * mul_36169);
			t_sample add_36186 = (gen_35907 + mul_36184);
			t_sample gen_36193 = add_36186;
			t_sample abs_36188 = fabs(mul_36184);
			t_sample mul_36165 = (scale_36164 * ((t_sample)1.37));
			t_sample mstosamps_36167 = (mul_36165 * (samplerate * 0.001));
			t_sample tap_36173 = m_delay_36.read_linear(mstosamps_36167);
			__m_slide_237 = fixdenorm((__m_slide_237 + (((tap_36173 > __m_slide_237) ? iup_238 : idown_239) * (tap_36173 - __m_slide_237))));
			t_sample slide_36175 = __m_slide_237;
			t_sample dcblock_36177 = __m_dcblock_240(slide_36175);
			t_sample mul_36185 = (dcblock_36177 * mul_36169);
			t_sample add_36187 = (gen_35908 + mul_36185);
			t_sample gen_36194 = add_36187;
			t_sample abs_36189 = fabs(mul_36185);
			t_sample add_36190 = (abs_36188 + abs_36189);
			__m_slide_241 = fixdenorm((__m_slide_241 + (((add_36190 > __m_slide_241) ? iup_242 : idown_243) * (add_36190 - __m_slide_241))));
			t_sample slide_36191 = __m_slide_241;
			t_sample clamp_36192 = ((slide_36191 <= ((int)0)) ? ((int)0) : ((slide_36191 >= ((int)1)) ? ((int)1) : slide_36191));
			t_sample sub_36335 = (gen_35376 - ((int)0));
			t_sample scale_36332 = ((safepow((sub_36335 * ((t_sample)1)), ((int)1)) * ((t_sample)0.62)) + ((t_sample)0.1));
			t_sample mul_36179 = (dcblock_36176 * scale_36332);
			t_sample add_36181 = (gen_35908 + mul_36179);
			t_sample tanh_36183 = emor_math::Tanh(add_36181);
			t_sample mul_36178 = (dcblock_36177 * scale_36332);
			t_sample add_36180 = (gen_35907 + mul_36178);
			t_sample tanh_36182 = emor_math::Tanh(add_36180);
			t_sample max_36196 = ((clamp_35904 < clamp_36192) ? clamp_36192 : clamp_35904);
			t_sample out3 = max_36196;
			t_sample add_35911 = (gen_35907 + gen_35908);
			t_sample mul_35912 = (add_35911 * ((t_sample)0.5));
			t_sample max_35913 = ((gen_35718 < gen_35910) ? gen_35910 : gen_35718);
			t_sample clamp_35914 = ((max_35913 <= ((int)0)) ? ((int)0) : ((max_35913 >= ((int)1)) ? ((int)1) : max_35913));
			t_sample out4 = clamp_35914;
			__m_slide_244 = fixdenorm((__m_slide_244 + (((m_history_1 > __m_slide_244) ? iup_245 : idown_246) * (m_history_1 - __m_slide_244))));
			t_sample slide_35378 = __m_slide_244;
			t_sample sub_36339 = (slide_35378 - ((int)0));
			t_sample scale_36336 = ((safepow((sub_36339 * ((t_sample)1)), ((int)1)) * ((t_sample)0.83)) + ((t_sample)0.12));
			t_sample scale_35379 = scale_36336;
			t_sample mul_35380 = (scale_35379 * gen_35372);
			t_sample mix_36340 = (gen_35372 + (gen_35375 * (mul_35380 - gen_35372)));
			t_sample mix_35381 = mix_36340;
			t_sample pow_35916 = safepow(slide_35343, ((t_sample)1.5));
			t_sample mul_35917 = (pow_35916 * ((t_sample)1.65));
			t_sample dcblock_35918 = __m_dcblock_247(gen_36193);
			t_sample dcblock_35925 = __m_dcblock_248(gen_36194);
			t_sample clamp_35932 = ((mix_35381 <= ((int)0)) ? ((int)0) : ((mix_35381 >= ((int)1)) ? ((int)1) : mix_35381));
			t_sample mix_36341 = (clamp_35932 + (t_35935 * (m_tone_state_35 - clamp_35932)));
			t_sample mix_35936 = mix_36341;
			t_sample sub_35940 = (mix_35936 - ((t_sample)0.53));
			t_sample div_35941 = (sub_35940 * ((t_sample)2.1276595744681));
			t_sample clamp_35942 = ((div_35941 <= ((int)0)) ? ((int)0) : ((div_35941 >= ((int)1)) ? ((int)1) : div_35941));
			t_sample mul_35952 = (clamp_35942 * ((int)4));
			t_sample clamp_35953 = ((mul_35952 <= ((int)0)) ? ((int)0) : ((mul_35952 >= ((int)1)) ? ((int)1) : mul_35952));
			t_sample mul_35947 = (clamp_35942 * ((t_sample)3.912023));
			t_sample exp_35948 = exp(mul_35947);
			t_sample mul_35949 = (exp_35948 * ((int)60));
			t_sample gen_35956 = mul_35949;
			t_sample rsub_35937 = (((t_sample)0.47) - mix_35936);
			t_sample div_35938 = (rsub_35937 * ((t_sample)2.1276595744681));
			t_sample clamp_35939 = ((div_35938 <= ((int)0)) ? ((int)0) : ((div_35938 >= ((int)1)) ? ((int)1) : div_35938));
			t_sample mul_35950 = (clamp_35939 * ((int)4));
			t_sample clamp_35951 = ((mul_35950 <= ((int)0)) ? ((int)0) : ((mul_35950 >= ((int)1)) ? ((int)1) : mul_35950));
			t_sample rsub_35943 = (((int)1) - clamp_35939);
			t_sample mul_35944 = (rsub_35943 * ((t_sample)4.60517));
			t_sample exp_35945 = exp(mul_35944);
			t_sample mul_35946 = (exp_35945 * ((int)180));
			t_sample gen_35955 = mul_35946;
			t_sample tone_state_next_35954 = fixdenorm(mix_35936);
			t_sample max_35983 = ((gen_35956 < ((int)5)) ? ((int)5) : gen_35956);
			t_sample min_35984 = ((mul_35982 < max_35983) ? mul_35982 : max_35983);
			t_sample div_35985 = safediv(min_35984, samplerate);
			t_sample mul_35986 = (div_35985 * ((t_sample)6.283185));
			t_sample cos_35988 = emor_math::Cos(mul_35986);
			t_sample mul_35996 = (cos_35988 * (-2));
			t_sample add_35992 = (cos_35988 + ((int)1));
			t_sample mul_35993 = (add_35992 * ((t_sample)0.5));
			t_sample sin_35987 = emor_math::Sin(mul_35986);
			t_sample mul_35989 = (sin_35987 * ((t_sample)0.707107));
			t_sample rsub_35998 = (((int)1) - mul_35989);
			t_sample add_35990 = (mul_35989 + ((int)1));
			t_sample rdiv_35991 = safediv(((int)1), add_35990);
			t_sample mul_35999 = (rsub_35998 * rdiv_35991);
			t_sample gen_36004 = mul_35999;
			t_sample mul_35997 = (mul_35996 * rdiv_35991);
			t_sample gen_36003 = mul_35997;
			t_sample mul_35994 = (mul_35993 * rdiv_35991);
			t_sample gen_36000 = mul_35994;
			t_sample gen_36002 = mul_35994;
			t_sample mul_35995 = (mul_35994 * (-2));
			t_sample gen_36001 = mul_35995;
			t_sample mul_36085 = (m_history_34 * gen_36002);
			t_sample mul_36086 = (m_history_31 * gen_36003);
			t_sample mul_36087 = (m_history_33 * gen_36004);
			t_sample add_36090 = (mul_36086 + mul_36087);
			t_sample mul_36083 = (dcblock_35918 * gen_36000);
			t_sample mul_36084 = (m_history_32 * gen_36001);
			t_sample add_36088 = (mul_36083 + mul_36084);
			t_sample add_36089 = (add_36088 + mul_36085);
			t_sample sub_36091 = (add_36089 - add_36090);
			t_sample gen_36096 = sub_36091;
			t_sample history_36080_next_36092 = fixdenorm(m_history_32);
			t_sample history_36082_next_36093 = fixdenorm(m_history_31);
			t_sample history_36079_next_36094 = fixdenorm(dcblock_35918);
			t_sample history_36081_next_36095 = fixdenorm(sub_36091);
			t_sample mul_36103 = (m_history_30 * gen_36002);
			t_sample mul_36104 = (m_history_27 * gen_36003);
			t_sample mul_36105 = (m_history_29 * gen_36004);
			t_sample add_36108 = (mul_36104 + mul_36105);
			t_sample mul_36101 = (gen_36096 * gen_36000);
			t_sample mul_36102 = (m_history_28 * gen_36001);
			t_sample add_36106 = (mul_36101 + mul_36102);
			t_sample add_36107 = (add_36106 + mul_36103);
			t_sample sub_36109 = (add_36107 - add_36108);
			t_sample gen_36114 = sub_36109;
			t_sample history_36098_next_36110 = fixdenorm(m_history_28);
			t_sample history_36100_next_36111 = fixdenorm(m_history_27);
			t_sample history_36097_next_36112 = fixdenorm(gen_36096);
			t_sample history_36099_next_36113 = fixdenorm(sub_36109);
			t_sample mul_36121 = (m_history_26 * gen_36002);
			t_sample mul_36122 = (m_history_23 * gen_36003);
			t_sample mul_36123 = (m_history_25 * gen_36004);
			t_sample add_36126 = (mul_36122 + mul_36123);
			t_sample mul_36119 = (dcblock_35925 * gen_36000);
			t_sample mul_36120 = (m_history_24 * gen_36001);
			t_sample add_36124 = (mul_36119 + mul_36120);
			t_sample add_36125 = (add_36124 + mul_36121);
			t_sample sub_36127 = (add_36125 - add_36126);
			t_sample gen_36132 = sub_36127;
			t_sample history_36116_next_36128 = fixdenorm(m_history_24);
			t_sample history_36118_next_36129 = fixdenorm(m_history_23);
			t_sample history_36115_next_36130 = fixdenorm(dcblock_35925);
			t_sample history_36117_next_36131 = fixdenorm(sub_36127);
			t_sample mul_36139 = (m_history_22 * gen_36002);
			t_sample mul_36140 = (m_history_19 * gen_36003);
			t_sample mul_36141 = (m_history_21 * gen_36004);
			t_sample add_36144 = (mul_36140 + mul_36141);
			t_sample mul_36137 = (gen_36132 * gen_36000);
			t_sample mul_36138 = (m_history_20 * gen_36001);
			t_sample add_36142 = (mul_36137 + mul_36138);
			t_sample add_36143 = (add_36142 + mul_36139);
			t_sample sub_36145 = (add_36143 - add_36144);
			t_sample gen_36150 = sub_36145;
			t_sample history_36134_next_36146 = fixdenorm(m_history_20);
			t_sample history_36136_next_36147 = fixdenorm(m_history_19);
			t_sample history_36133_next_36148 = fixdenorm(gen_36132);
			t_sample history_36135_next_36149 = fixdenorm(sub_36145);
			t_sample max_35960 = ((gen_35955 < ((int)5)) ? ((int)5) : gen_35955);
			t_sample min_35961 = ((mul_35959 < max_35960) ? mul_35959 : max_35960);
			t_sample div_35962 = safediv(min_35961, samplerate);
			t_sample mul_35963 = (div_35962 * ((t_sample)6.283185));
			t_sample cos_35965 = emor_math::Cos(mul_35963);
			t_sample mul_35973 = (cos_35965 * (-2));
			t_sample rsub_35969 = (((int)1) - cos_35965);
			t_sample mul_35970 = (rsub_35969 * ((t_sample)0.5));
			t_sample sin_35964 = emor_math::Sin(mul_35963);
			t_sample mul_35966 = (sin_35964 * ((t_sample)0.707107));
			t_sample rsub_35975 = (((int)1) - mul_35966);
			t_sample add_35967 = (mul_35966 + ((int)1));
			t_sample rdiv_35968 = safediv(((int)1), add_35967);
			t_sample mul_35971 = (mul_35970 * rdiv_35968);
			t_sample gen_35979 = mul_35971;
			t_sample gen_35977 = mul_35971;
			t_sample mul_35972 = (mul_35971 * ((int)2));
			t_sample gen_35978 = mul_35972;
			t_sample mul_35974 = (mul_35973 * rdiv_35968);
			t_sample gen_35980 = mul_35974;
			t_sample mul_35976 = (rsub_35975 * rdiv_35968);
			t_sample gen_35981 = mul_35976;
			t_sample mul_36047 = (m_history_17 * gen_35979);
			t_sample mul_36048 = (m_history_15 * gen_35980);
			t_sample mul_36049 = (m_history_18 * gen_35981);
			t_sample add_36052 = (mul_36048 + mul_36049);
			t_sample mul_36045 = (dcblock_35925 * gen_35977);
			t_sample mul_36046 = (m_history_16 * gen_35978);
			t_sample add_36050 = (mul_36045 + mul_36046);
			t_sample add_36051 = (add_36050 + mul_36047);
			t_sample sub_36053 = (add_36051 - add_36052);
			t_sample gen_36058 = sub_36053;
			t_sample history_36044_next_36054 = fixdenorm(m_history_15);
			t_sample history_36042_next_36055 = fixdenorm(m_history_16);
			t_sample history_36041_next_36056 = fixdenorm(dcblock_35925);
			t_sample history_36043_next_36057 = fixdenorm(sub_36053);
			t_sample mul_36065 = (m_history_13 * gen_35979);
			t_sample mul_36066 = (m_history_11 * gen_35980);
			t_sample mul_36067 = (m_history_14 * gen_35981);
			t_sample add_36070 = (mul_36066 + mul_36067);
			t_sample mul_36063 = (gen_36058 * gen_35977);
			t_sample mul_36064 = (m_history_12 * gen_35978);
			t_sample add_36068 = (mul_36063 + mul_36064);
			t_sample add_36069 = (add_36068 + mul_36065);
			t_sample sub_36071 = (add_36069 - add_36070);
			t_sample gen_36076 = sub_36071;
			t_sample history_36062_next_36072 = fixdenorm(m_history_11);
			t_sample history_36060_next_36073 = fixdenorm(m_history_12);
			t_sample history_36059_next_36074 = fixdenorm(gen_36058);
			t_sample history_36061_next_36075 = fixdenorm(sub_36071);
			t_sample mul_36011 = (m_history_10 * gen_35979);
			t_sample mul_36012 = (m_history_7 * gen_35980);
			t_sample mul_36013 = (m_history_9 * gen_35981);
			t_sample add_36016 = (mul_36012 + mul_36013);
			t_sample mul_36009 = (dcblock_35918 * gen_35977);
			t_sample mul_36010 = (m_history_8 * gen_35978);
			t_sample add_36014 = (mul_36009 + mul_36010);
			t_sample add_36015 = (add_36014 + mul_36011);
			t_sample sub_36017 = (add_36015 - add_36016);
			t_sample gen_36022 = sub_36017;
			t_sample history_36006_next_36018 = fixdenorm(m_history_8);
			t_sample history_36008_next_36019 = fixdenorm(m_history_7);
			t_sample history_36005_next_36020 = fixdenorm(dcblock_35918);
			t_sample history_36007_next_36021 = fixdenorm(sub_36017);
			t_sample mul_36029 = (m_history_6 * gen_35979);
			t_sample mul_36030 = (m_history_3 * gen_35980);
			t_sample mul_36031 = (m_history_5 * gen_35981);
			t_sample add_36034 = (mul_36030 + mul_36031);
			t_sample mul_36027 = (gen_36022 * gen_35977);
			t_sample mul_36028 = (m_history_4 * gen_35978);
			t_sample add_36032 = (mul_36027 + mul_36028);
			t_sample add_36033 = (add_36032 + mul_36029);
			t_sample sub_36035 = (add_36033 - add_36034);
			t_sample gen_36040 = sub_36035;
			t_sample history_36024_next_36036 = fixdenorm(m_history_4);
			t_sample history_36026_next_36037 = fixdenorm(m_history_3);
			t_sample history_36023_next_36038 = fixdenorm(gen_36022);
			t_sample history_36025_next_36039 = fixdenorm(sub_36035);
			t_sample mix_36342 = (dcblock_35918 + (clamp_35951 * (gen_36040 - dcblock_35918)));
			t_sample mix_36343 = (mix_36342 + (clamp_35953 * (gen_36114 - mix_36342)));
			t_sample mix_36344 = (dcblock_35925 + (clamp_35951 * (gen_36076 - dcblock_35925)));
			t_sample mix_36345 = (mix_36344 + (clamp_35953 * (gen_36150 - mix_36344)));
			t_sample sub_36349 = (slide_35345 - ((int)0));
			t_sample scale_36346 = ((safepow((sub_36349 * ((t_sample)1)), ((int)1)) * ((int)5)) + ((int)1));
			t_sample mul_35926 = (mix_36345 * scale_36346);
			t_sample tanh_35927 = emor_math::Tanh(mul_35926);
			t_sample mix_36350 = (mix_36345 + (slide_35345 * (tanh_35927 - mix_36345)));
			t_sample mul_35929 = (mix_36350 * mul_35917);
			t_sample tanh_35930 = emor_math::Tanh(mul_35929);
			t_sample mul_35931 = (tanh_35930 * ((t_sample)0.78));
			t_sample mul_35919 = (mix_36343 * scale_36346);
			t_sample tanh_35920 = emor_math::Tanh(mul_35919);
			t_sample mix_36351 = (mix_36343 + (slide_35345 * (tanh_35920 - mix_36343)));
			t_sample mul_35922 = (mix_36351 * mul_35917);
			t_sample tanh_35923 = emor_math::Tanh(mul_35922);
			t_sample mul_35924 = (tanh_35923 * ((t_sample)0.78));
			t_sample out1 = mul_35924;
			t_sample out2 = mul_35931;
			t_sample history_35382_next_36198 = fixdenorm(mul_35912);
			t_sample history_35377_next_36199 = fixdenorm(clamp_35914);
			m_history_52 = history_35566_next_35572;
			m_history_43 = history_35387_next_35711;
			m_history_44 = history_35383_next_35710;
			m_history_45 = history_35385_next_35709;
			m_history_46 = history_35386_next_35708;
			m_history_47 = history_35388_next_35707;
			m_history_48 = history_35384_next_35706;
			m_history_49 = history_35428_next_35438;
			m_delay_50.write(tanh_35432);
			m_history_51 = history_35565_next_35573;
			m_delay_42.write(gen_35713);
			m_delay_40.write(add_35873);
			m_delay_39.write(add_35868);
			m_delay_38.write(add_35877);
			m_delay_41.write(add_35863);
			m_delay_37.write(tanh_36182);
			m_delay_36.write(tanh_36183);
			m_tone_state_35 = tone_state_next_35954;
			m_history_34 = history_36080_next_36092;
			m_history_21 = history_36136_next_36147;
			m_history_20 = history_36133_next_36148;
			m_history_19 = history_36135_next_36149;
			m_history_22 = history_36134_next_36146;
			m_history_25 = history_36118_next_36129;
			m_history_24 = history_36115_next_36130;
			m_history_23 = history_36117_next_36131;
			m_history_26 = history_36116_next_36128;
			m_history_29 = history_36100_next_36111;
			m_history_28 = history_36097_next_36112;
			m_history_27 = history_36099_next_36113;
			m_history_30 = history_36098_next_36110;
			m_history_33 = history_36082_next_36093;
			m_history_32 = history_36079_next_36094;
			m_history_31 = history_36081_next_36095;
			m_history_18 = history_36044_next_36054;
			m_history_5 = history_36026_next_36037;
			m_history_4 = history_36023_next_36038;
			m_history_3 = history_36025_next_36039;
			m_history_6 = history_36024_next_36036;
			m_history_9 = history_36008_next_36019;
			m_history_8 = history_36005_next_36020;
			m_history_7 = history_36007_next_36021;
			m_history_10 = history_36006_next_36018;
			m_history_13 = history_36060_next_36073;
			m_history_12 = history_36059_next_36074;
			m_history_11 = history_36061_next_36075;
			m_history_14 = history_36062_next_36072;
			m_history_17 = history_36042_next_36055;
			m_history_16 = history_36041_next_36056;
			m_history_15 = history_36043_next_36057;
			m_history_2 = history_35382_next_36198;
			m_history_1 = history_35377_next_36199;
			m_delay_36.step();
			m_delay_37.step();
			m_delay_38.step();
			m_delay_39.step();
			m_delay_40.step();
			m_delay_41.step();
			m_delay_42.step();
			m_delay_50.step();
			(*(__out1++)) = out1;
			(*(__out2++)) = out2;
			(*(__out3++)) = out3;
			(*(__out4++)) = out4;
			
		};
		return __exception;
		
	};
	inline void set_coupling(t_param _value) {
		m_coupling_53 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_material(t_param _value) {
		m_material_54 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_pitch(t_param _value) {
		m_pitch_55 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_d(t_param _value) {
		m_touch_d_56 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_a(t_param _value) {
		m_touch_a_57 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_volume(t_param _value) {
		m_volume_58 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_b(t_param _value) {
		m_touch_b_59 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_optical(t_param _value) {
		m_optical_60 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_light(t_param _value) {
		m_light_61 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_e(t_param _value) {
		m_touch_e_62 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_f(t_param _value) {
		m_touch_f_63 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_drive(t_param _value) {
		m_drive_64 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_motion(t_param _value) {
		m_motion_65 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_touch_c(t_param _value) {
		m_touch_c_66 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	
} State;




int gen_kernel_numins = 1;
int gen_kernel_numouts = 4;

int num_inputs() { return gen_kernel_numins; }
int num_outputs() { return gen_kernel_numouts; }
int num_params() { return 14; }


const char *gen_kernel_innames[] = { "in1" };
const char *gen_kernel_outnames[] = { "out1", "out2", "out3", "out4" };


int perform(CommonState *cself, t_sample **ins, long numins, t_sample **outs, long numouts, long n) {
	State* self = (State *)cself;
	return self->perform(ins, outs, n);
}


void reset(CommonState *cself) {
	State* self = (State *)cself;
	self->reset(cself->sr, cself->vs);
}


void setparameter(CommonState *cself, long index, t_param value, void *ref) {
	State *self = (State *)cself;
	switch (index) {
		case 0: self->set_coupling(value); break;
		case 1: self->set_drive(value); break;
		case 2: self->set_light(value); break;
		case 3: self->set_material(value); break;
		case 4: self->set_motion(value); break;
		case 5: self->set_optical(value); break;
		case 6: self->set_pitch(value); break;
		case 7: self->set_touch_a(value); break;
		case 8: self->set_touch_b(value); break;
		case 9: self->set_touch_c(value); break;
		case 10: self->set_touch_d(value); break;
		case 11: self->set_touch_e(value); break;
		case 12: self->set_touch_f(value); break;
		case 13: self->set_volume(value); break;
		
		default: break;
	}
}


void getparameter(CommonState *cself, long index, t_param *value) {
	State *self = (State *)cself;
	switch (index) {
		case 0: *value = self->m_coupling_53; break;
		case 1: *value = self->m_drive_64; break;
		case 2: *value = self->m_light_61; break;
		case 3: *value = self->m_material_54; break;
		case 4: *value = self->m_motion_65; break;
		case 5: *value = self->m_optical_60; break;
		case 6: *value = self->m_pitch_55; break;
		case 7: *value = self->m_touch_a_57; break;
		case 8: *value = self->m_touch_b_59; break;
		case 9: *value = self->m_touch_c_66; break;
		case 10: *value = self->m_touch_d_56; break;
		case 11: *value = self->m_touch_e_62; break;
		case 12: *value = self->m_touch_f_63; break;
		case 13: *value = self->m_volume_58; break;
		
		default: break;
	}
}


const char *getparametername(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].name;
	}
	return 0;
}


t_param getparametermin(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].outputmin;
	}
	return 0;
}


t_param getparametermax(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].outputmax;
	}
	return 0;
}


char getparameterhasminmax(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].hasminmax;
	}
	return 0;
}


const char *getparameterunits(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].units;
	}
	return 0;
}


size_t getstatesize(CommonState *cself) {
	return genlib_getstatesize(cself, &getparameter);
}


short getstate(CommonState *cself, char *state) {
	return genlib_getstate(cself, state, &getparameter);
}


short setstate(CommonState *cself, const char *state) {
	return genlib_setstate(cself, state, &setparameter);
}


void *create(t_param sr, long vs) {
	State *self = new State;
	self->reset(sr, vs);
	ParamInfo *pi;
	self->__commonstate.inputnames = gen_kernel_innames;
	self->__commonstate.outputnames = gen_kernel_outnames;
	self->__commonstate.numins = gen_kernel_numins;
	self->__commonstate.numouts = gen_kernel_numouts;
	self->__commonstate.sr = sr;
	self->__commonstate.vs = vs;
	self->__commonstate.params = (ParamInfo *)genlib_sysmem_newptr(14 * sizeof(ParamInfo));
	self->__commonstate.numparams = 14;
	pi = self->__commonstate.params + 0;
	pi->name = "coupling";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_coupling_53;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 1;
	pi->name = "drive";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_drive_64;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 2;
	pi->name = "light";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_light_61;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 3;
	pi->name = "material";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_material_54;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 4;
	pi->name = "motion";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_motion_65;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 5;
	pi->name = "optical";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_optical_60;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 6;
	pi->name = "pitch";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_pitch_55;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 7;
	pi->name = "touch_a";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_a_57;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 8;
	pi->name = "touch_b";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_b_59;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 9;
	pi->name = "touch_c";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_c_66;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 10;
	pi->name = "touch_d";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_d_56;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 11;
	pi->name = "touch_e";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_e_62;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 12;
	pi->name = "touch_f";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_touch_f_63;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	pi = self->__commonstate.params + 13;
	pi->name = "volume";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_volume_58;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	
	return self;
}


void destroy(CommonState *cself) {
	State *self = (State *)cself;
	genlib_sysmem_freeptr(cself->params);
		
	delete self;
}


} // emor::
