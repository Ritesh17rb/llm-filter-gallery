#!/usr/bin/env bash
# Filter v22: Copper Plate Etching
# Apply with: bash filter.sh [input.avif]
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
DEFAULT_INPUT="$PROJECT_ROOT/inputs/comic.avif"
INPUT="${1:-$DEFAULT_INPUT}"
OUTPUT="$SCRIPT_DIR/output.webp"
TMP=$(mktemp /tmp/filter_v22_XXXXXX.png)

ffmpeg -y -i "$INPUT" "$TMP" 2>/dev/null

FILTER_PROJECT_ROOT="$PROJECT_ROOT" python3 - "$TMP" "$OUTPUT" <<'PYEOF'
import sys, os, math
import numpy as np
from PIL import Image, ImageFilter, ImageOps, ImageEnhance, ImageDraw
from scipy.ndimage import gaussian_filter, uniform_filter

src, dst = sys.argv[1], sys.argv[2]
img = Image.open(src).convert('RGB')

# ---- Filter v22: Copper Plate Etching ----
# Run: python3 gallery_filters.py  to regenerate all outputs.
# This script is auto-generated. For the full implementation see gallery_filters.py

import subprocess, importlib.util, tempfile, pathlib
gen = pathlib.Path(os.environ['FILTER_PROJECT_ROOT']) / 'gallery_filters.py'
spec = importlib.util.spec_from_file_location('gen', gen)
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
result = mod.APPLY_FNS[22](img)
result.save(dst, 'WEBP', quality=75, method=6)
print(f'Saved: {dst}')
PYEOF

rm -f "$TMP"
echo "Done: $OUTPUT"
