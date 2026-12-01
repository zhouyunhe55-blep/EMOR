from pathlib import Path
import json
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
firmware = root / 'firmware/EMOR'
with tempfile.TemporaryDirectory(prefix='emor-dsp-') as tmp:
    exe = str(Path(tmp) / 'check')
    command = [os.environ.get('CXX', 'c++'), '-std=c++17', '-O2',
               '-DGENLIB_USE_FLOAT32', '-DGENLIB_NO_JSON',
               '-I' + str(firmware), '-I' + str(firmware / 'gen'),
               '-I' + str(firmware / 'gen/gen_dsp'),
               str(root / 'tests/dsp_check.cpp')]
    command += [str(firmware / name) for name in
                ['dsp.cpp', 'gen/emor_dsp.cpp', 'gen_runtime.cpp', 'emor_math.cpp']]
    subprocess.run(command + ['-o', exe], check=True)
    cases = [(mask, -1, .5) for mask in range(1, 64)]
    cases += [(63, corner, .5) for corner in range(16)]
    cases += [(mask, -1, light) for mask in [1, 2, 4, 8, 16, 32, 63]
              for light in [0., 1.]]
    results = []
    for case in cases:
        result = subprocess.run([exe] + list(map(str, case)), capture_output=True, text=True)
        if result.returncode:
            raise RuntimeError(f'DSP case {case} failed: {result.returncode}\n{result.stderr}')
        results.append(json.loads(result.stdout))
    report = {'passed': True, 'cases': len(results), 'sample_rate_hz': 32000,
              'block_size': 48, 'seconds_per_case': 6,
              'maximum_peak': max(r['peak'] for r in results),
              'maximum_memory_bytes': max(r['memory_bytes'] for r in results),
              'checks': ['finite outputs', 'audio bounded by unity',
                         'constant allocation after init', 'nonzero solo output',
                         '63 touch combinations', '16 knob corners', 'light endpoints'],
              'hardware_timing_tested': False, 'details': results}
    (root / 'tests/results.json').write_text(json.dumps(report, indent=2) + '\n')
    print(f'PASS: {len(results)} DSP cases; peak {report["maximum_peak"]}; '
          f'memory {report["maximum_memory_bytes"]} bytes')
