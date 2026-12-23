#!/bin/sh
# Makes a Mac copy of a Center Ice mod package (.cimspkg): the same file with the Windows-only items
# (launcher, emulator, tools) taken off its file list. The original is not changed.
printf 'Drag the Center Ice .cimspkg file into this window, then press Return:\n'
IFS= read SRC
[ -f "$SRC" ] || { echo "File not found."; exit 1; }
/usr/bin/python3 -I - "$SRC" <<'PY'
import json, os, struct, subprocess, sys
src = sys.argv[1]
if not src.endswith('.cimspkg'): sys.exit('That is not a .cimspkg file.')
with open(src, 'rb') as f:
    size = os.path.getsize(src); f.seek(size - 16); tail = f.read(16)
    if tail[8:] != b'CIMSPKG1': sys.exit('This is not a Center Ice mod package.')
    n = struct.unpack('<Q', tail[:8])[0]; f.seek(size - 16 - n); m = json.loads(f.read(n).decode('utf-8-sig'))
low = lambda d: {k.lower(): v for k, v in d.items()}
key = next(k for k in m if k.lower() == 'files')
keep = [e for e in m[key] if low(e)['path'].split('\\')[0] in ('game', 'game-UPDATE')]
if len(keep) == len(m[key]): sys.exit('Nothing to remove: use the file as it is.')
dst = src[:-len('.cimspkg')] + ' Mac.cimspkg'
if os.path.exists(dst): sys.exit('Already there: ' + dst)
print('Copying, this can take a few minutes...')
if subprocess.run(['cp', '-c', src, dst], stderr=subprocess.DEVNULL).returncode:
    subprocess.run(['cp', src, dst], check=True)
removed = len(m[key]) - len(keep); m[key] = keep
body = json.dumps(m, indent=2).replace('\n', '\r\n').encode()
with open(dst, 'r+b') as f:
    f.seek(size - 16 - n); f.truncate(); f.write(body + struct.pack('<Q', len(body)) + b'CIMSPKG1')
print('Done: %s (%d Windows-only items left out)' % (dst, removed))
PY
