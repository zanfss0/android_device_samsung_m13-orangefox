#!/usr/bin/env python3
#
# SPDX-License-Identifier: Apache-2.0
#
# Extrai kernel, dtb.img e dtbo.img do recovery.img stock do SM-M135M.
# Uso: extract-stock.py recovery.img
import hashlib
import struct
import sys
from pathlib import Path

# SHA-256 dos arquivos da firmware M135MUBSEEZE2
KNOWN = {
    "kernel": "74aec8ca00da7a4a809c9a9e3dc1e214e6f7f85b14f60733c489cf424eda1972",
    "dtbo.img": "7df051f4797abb81d687a9e0d6cd8d0f6d5453505eae0ccdae6e560dc7487fef",
    "dtb.img": "23de2420872da6b94fc2711c828fc109f983dcbb992073888bd2cd8a32f9aa22",
}

if len(sys.argv) != 2:
    sys.exit("Uso: extract-stock.py recovery.img")
data = Path(sys.argv[1]).read_bytes()
if data[:8] != b"ANDROID!" or struct.unpack_from("<I", data, 40)[0] != 2:
    sys.exit("ERRO: nao e uma imagem de boot v2 (se for .lz4, rode lz4 -d antes)")

page = struct.unpack_from("<I", data, 36)[0]
sizes = {
    "kernel": struct.unpack_from("<I", data, 8)[0],
    "ramdisk": struct.unpack_from("<I", data, 16)[0],
    "second": struct.unpack_from("<I", data, 24)[0],
    "dtbo.img": struct.unpack_from("<I", data, 1632)[0],
    "dtb.img": struct.unpack_from("<I", data, 1648)[0],
}
out = Path(__file__).resolve().parent.parent / "prebuilt"
out.mkdir(exist_ok=True)
pos = page
for name, size in sizes.items():
    blob = data[pos:pos + size]
    pos += (size + page - 1) // page * page
    if name not in KNOWN:
        continue
    if not size or len(blob) != size:
        sys.exit(f"ERRO: {name} ausente ou incompleto")
    (out / name).write_bytes(blob)
    same = hashlib.sha256(blob).hexdigest() == KNOWN[name]
    print(f"{name}: {size} bytes,", "igual a M135MUBSEEZE2" if same else "AVISO: de outra firmware")
