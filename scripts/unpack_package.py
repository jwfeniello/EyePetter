"""Extract EyePet's 32-bit PACKAGE v1 and record source ranges and output hashes."""
from pathlib import Path
import csv
import hashlib
import struct
import sys
import zlib


def entries(source):
    if source.read(14) != b"PACKAGE \x01\0\0\0\0\x07":
        raise ValueError("Unsupported package")
    directory = source.read(int.from_bytes(source.read(4), "big"))
    pos = 0
    while pos < len(directory):
        name_hash = int.from_bytes(directory[pos:pos+4], "big")
        end = directory.index(0, pos+4)
        name = directory[pos+4:end]
        if name_hash != zlib.crc32(name) ^ 0xffffffff:
            raise ValueError(name)
        offset, length = struct.unpack_from(">II", directory, end+1)
        yield name.decode("ascii").replace("\\", "/"), offset, length
        pos = end+9


def unpack(package, root, manifest_path="manifest.csv"):
    root.mkdir(parents=True, exist_ok=True)
    with package.open("rb") as source, Path(manifest_path).open("w", newline="", encoding="utf-8") as manifest:
        writer = csv.writer(manifest)
        writer.writerow(("path", "package_offset", "stored_bytes", "asset_bytes", "sha256"))
        for name, offset, length in entries(source):
            dest = (root / name).resolve()
            if not dest.is_relative_to(root.resolve()):
                raise ValueError(name)
            source.seek(offset)
            data = source.read(length)
            if len(data) != length:
                raise EOFError(name)
            if data[:4] in (b"ZLIB", b"ERDA") and data[4:8] == bytes.fromhex("00000001"):
                sized = data[:4] == b"ZLIB"
                expected = int.from_bytes(data[8:12], "big")
                data = zlib.decompress(data[12:] if sized else data[8:])
                if sized and len(data) != expected:
                    raise ValueError(name)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(data)
            writer.writerow((name, offset, length, len(data), hashlib.sha256(data).hexdigest()))


if __name__ == "__main__":
    unpack(Path(sys.argv[1]), Path(sys.argv[2]), *sys.argv[3:])

