from pathlib import Path
import csv
import hashlib
import struct
import zlib


def files(data):
    magic, version, codec, toc, stride, count, block, flags = struct.unpack_from(">4sI4s5I", data)
    if (magic, version, codec, stride) != (b"PSAR", 65540, b"zlib", 30):
        raise ValueError("Unknown PSARC format")
    sizes = 32 + count * stride
    width = ((block-1).bit_length()+7)//8
    names = []
    for i in range(count):
        record = 32+i*stride
        idx = int.from_bytes(data[record+16:record+20], "big")
        length = int.from_bytes(data[record+20:record+25], "big")
        offset = int.from_bytes(data[record+25:record+30], "big")
        out = bytearray()
        while len(out) < length:
            pos = sizes+idx*width
            if pos+width > toc:
                raise ValueError("Block index out of range")
            size = int.from_bytes(data[pos:pos+width], "big") or block
            chunk = data[offset:offset+size]
            expected = min(block, length-len(out))
            if size != expected or chunk[:1] == b"x":
                try:
                    decoded = zlib.decompress(chunk)
                except zlib.error:
                    if size != expected:
                        raise
                else:
                    chunk = decoded
            if len(chunk) != expected:
                raise ValueError("Wrong block length")
            out.extend(chunk)
            idx += 1
            offset += size
        if i == 0:
            names = out.decode("utf8").splitlines()
            if len(names) != count-1:
                raise ValueError("Name count mismatch")
        else:
            yield names[i-1].lstrip("/").replace("\\","/"), out


def main():
    root = Path("raw").resolve()
    known = {r["path"].lower():r["sha256"] for r in csv.DictReader(open("manifest.csv"))}
    with open("psarc_manifest.csv","w",newline="",encoding="utf8") as stream:
        writer = csv.writer(stream)
        writer.writerow(("archive","member","file","bytes","sha256"))
        for archive in sorted(root.rglob("*.psarc")):
            for name, data in files(archive.read_bytes()):
                digest = hashlib.sha256(data).hexdigest()
                if known.get(name.lower()) == digest:
                    dest = root/name
                else:
                    dest = Path("nested")/archive.relative_to(root)/name
                    if not dest.resolve().is_relative_to(Path("nested").resolve()):
                        raise ValueError(name)
                    dest.parent.mkdir(exist_ok=True,parents=True)
                    dest.write_bytes(data)
                writer.writerow((archive.relative_to(root),name,dest,len(data),digest))


if __name__ == "__main__":
    main()
