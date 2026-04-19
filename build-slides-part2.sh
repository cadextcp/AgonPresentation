#!/bin/bash
# Skript zum Zusammenbauen der Praesentation Teil 2 aus separaten Dateien

OUTPUT_FILE="slides-part2.md"
SLIDES_DIR="slides-part2"

python3 -c "
import os, glob

slides_dir = '$SLIDES_DIR'
output_file = '$OUTPUT_FILE'

files = sorted(glob.glob(os.path.join(slides_dir, '*.md')))
if not files:
    print('Keine Folien-Dateien gefunden!')
    exit(1)

parts = []
for i, f in enumerate(files):
    with open(f, 'r', encoding='utf-8') as fh:
        content = fh.read().strip()
    if i == 0:
        parts.append(content)
    else:
        if content.startswith('---'):
            parts.append(content)
        else:
            parts.append('---\n' + content)

result = '\n\n'.join(parts) + '\n'

with open(output_file, 'w', encoding='utf-8') as fh:
    fh.write(result)

print(f'\033[0;32mPraesentation Teil 2 wurde erstellt: {output_file}\033[0m')
print(f'\033[0;36mAnzahl Folien: {len(files)}\033[0m')
"
