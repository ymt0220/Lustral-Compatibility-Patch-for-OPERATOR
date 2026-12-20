# SPDX-License-Identifier: LGPL-3.0-only
# All credit for the Lustral mod loader goes to LustralTeam and its contributors.
"""Assemble the unofficial OPERATOR bundle from two local release ZIPs (Python 3.10+)."""
import argparse
import hashlib
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED, ZipInfo

HERE = Path(__file__).resolve().parent
LOADER = '9dda93f4e2a10830fab8fd6b196562398d89e4760f492e3f7b1e9ade6d9e917b'
PATCH = 'b62d32fdd4e1fda3a1e95446a65bcf443d1f893dbb278311c30140e24ae8f2e5'
READER = 'fa4b871e8e413005b8d7297060000c24de6b5bc1bfef09902758d9b0857f0079'
TARGET = 'Lustral/generator/LibCpp2IL.dll'
OUTPUT = 'Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip'


def checked_zip(path, expected):
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() != expected:
        raise ValueError('Unexpected SHA-256 for ' + path.name)
    return ZipFile(BytesIO(data))


def write(z, name, data):
    entry = ZipInfo(name, (2026, 12, 20, 0, 0, 0))
    entry.create_system = 0
    entry.external_attr = 32
    z.writestr(entry, data, compress_type=ZIP_DEFLATED, compresslevel=6)


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument('loader', type=Path, help='Official lustral-win-x64-il2cpp.zip v0.1.0')
    args.add_argument('patch', type=Path, help='Standalone OPERATOR compatibility patch v0.0.1 ZIP')
    args.add_argument('output', type=Path, help='Destination directory')
    opt = args.parse_args()
    notice = (HERE / 'README.txt').read_text(encoding='utf-8').rstrip() + '\n'
    with checked_zip(opt.loader, LOADER) as original, checked_zip(opt.patch, PATCH) as patch:
        replacement = patch.read('LibCpp2IL.dll')
        if hashlib.sha256(replacement).hexdigest() != READER or TARGET not in original.namelist():
            raise ValueError('Unexpected metadata reader')
        opt.output.mkdir(parents=True, exist_ok=True)
        dest = opt.output / OUTPUT
        with ZipFile(dest, 'x') as result:
            # An explicit Windows directory entry survives extraction without a placeholder file.
            mods = ZipInfo('Mods/', (2026, 12, 20, 0, 0, 0))
            mods.create_system = 0
            mods.external_attr = 0x10
            result.writestr(mods, b'')
            for name in original.namelist():
                write(result, name, replacement if name == TARGET else original.read(name))
            write(result, 'Lustral/OPERATOR-Patch/README.txt', notice.encode('utf-8'))
            write(result, 'Lustral/OPERATOR-Patch/Standalone/LICENSE.txt', patch.read('LICENSE.txt'))
    print(hashlib.sha256(dest.read_bytes()).hexdigest(), dest.name)


if __name__ == '__main__':
    main()
