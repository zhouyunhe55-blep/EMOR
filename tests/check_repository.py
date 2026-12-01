from pathlib import Path
import hashlib
import json
import re
from urllib.parse import unquote

root = Path(__file__).resolve().parents[1]
errors = []
counts = {'patchers': 0, 'boxes': 0, 'connections': 0}

def check(p, filename):
    counts['patchers'] += 1
    boxes = {q['box']['id']: q['box'] for q in p.get('boxes', [])}
    if len(boxes) != len(p.get('boxes', [])): errors.append(f'{filename}: duplicate box IDs')
    counts['boxes'] += len(boxes)
    for box in boxes.values():
        if box.get('maxclass') in ['comment', 'codebox']:
            errors.append(f'{filename}: {box.get("maxclass")} object')
        if box.get('maxclass') == 'textbutton' and (box.get('text') or box.get('texton')):
            errors.append(f'{filename}: remaining button label')
        if 'patcher' in box: check(box['patcher'], filename + '/' + box['id'])
    for q in p.get('lines', []):
        line = q['patchline']
        counts['connections'] += 1
        for field, count in [('source', 'numoutlets'), ('destination', 'numinlets')]:
            ident, port = line[field]
            if ident not in boxes: errors.append(f'{filename}: dangling connection to {ident}')
            elif port < 0 or (count in boxes[ident] and port >= boxes[ident][count]):
                errors.append(f'{filename}: invalid port {ident}:{port}')

for path in (root / 'max').rglob('*'):
    if path.suffix in ['.maxpat', '.gendsp']:
        text = path.read_text()
        if re.search(r'rgb2|activity-value|/Users/|[\u4e00-\u9fff]', text):
            errors.append(f'{path.name}: unwanted text or local path')
        check(json.loads(text)['patcher'], path.name)

for path in root.rglob('*.md'):
    for target in re.findall(r'\]\(([^)]+)\)', path.read_text()):
        target = target.split('#')[0]
        if not target or '://' in target or target.startswith('mailto:'): continue
        if not (path.parent / unquote(target)).exists():
            errors.append(f'{path.relative_to(root)}: missing link {target}')

for path in root.rglob('*'):
    if not path.is_file() or any(part in ['.git', 'build', 'vendor'] for part in path.relative_to(root).parts):
        continue
    if path.stat().st_size >= 100 * 1024 * 1024: errors.append(f'{path.name}: exceeds repository file-size limit')
    if path.name in ['.DS_Store', '.env'] or path.suffix == '.mov': errors.append(f'{path.name}: unwanted file')

app = (root / 'firmware/EMOR/EMOR.cpp').read_text()
assert 'rgb_pins[3] = {27, 26, 22}' in app
assert 'lamps[6]' not in app
physical = json.loads((root / 'firmware/EMOR/provenance.json').read_text())['physical_pins']
pins = physical['touch_a_to_f'] + physical['pitch_material_motion_coupling'] + [physical['light_out']] + list(physical['rgb'].values())
assert len(pins) == len(set(pins))
for line in (root / 'firmware/releases/SHA256SUMS').read_text().splitlines():
    expected, filename = line.split()
    actual = hashlib.sha256((root / 'firmware/releases' / filename).read_bytes()).hexdigest()
    if actual != expected: errors.append(f'{filename}: checksum mismatch')
if errors: raise SystemExit('\n'.join(errors))
print('PASS:', counts)
