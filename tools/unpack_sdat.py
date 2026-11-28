"""Unwrap the block-interleaved NPD v3 SDAT variant used on this disc."""
import hmac
import struct
import sys
from pathlib import Path
from Crypto.Cipher import AES
from Crypto.Util.strxor import strxor


def unpack(path, output=None):
    output = output or path.with_suffix("")
    partial = output.with_suffix(output.suffix + ".partial")
    with path.open("rb") as source, partial.open("wb") as dest:
        header = source.read(256)
        flags, block, size = struct.unpack_from(">IIQ", header, 128)
        if header[:8] != b"NPD\0\0\0\0\3" or flags != 0x0100003c or not block:
            raise ValueError(f"Unsupported SDAT {path}")
        dev = header[96:112]
        master = strxor(dev, bytes.fromhex("0d655ef8e674a98ab8505cfa7d012933"))
        derive = AES.new(master, AES.MODE_ECB)
        unwrap = AES.new(bytes.fromhex("be959ca8308defa2e5e180c63712a9ae"), AES.MODE_ECB)
        for i, offset in enumerate(range(0, size, block)):
            length = min(block, size - offset)
            meta = source.read(32)
            encrypted = source.read((length + 15) & ~15)
            key = derive.encrypt(dev[:12] + i.to_bytes(4, "big"))
            mac_key = unwrap.decrypt(derive.encrypt(key))
            if hmac.digest(mac_key, encrypted, "sha1") != strxor(meta[:16], meta[16:]) + meta[16:20]:
                raise ValueError(f"{path} block {i} failed authentication")
            cipher = AES.new(unwrap.decrypt(key), AES.MODE_CBC, header[64:80])
            dest.write(cipher.decrypt(encrypted)[:length])
    partial.replace(output)


if __name__ == "__main__":
    for arg in sys.argv[1:]:
        unpack(Path(arg))
