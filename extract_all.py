"""Unpack a US EyePet disc or package and convert its assets."""
import argparse
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
TOOLS = ROOT / "tools"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="disc ISO, extracted disc folder, PKF.SDAT or PKF")
    parser.add_argument("output", type=Path)
    parser.add_argument("--vgmstream", type=Path, help="vgmstream-cli executable for WAV export")
    parser.add_argument("--ffdec", type=Path, help="JPEXS ffdec.jar for Flash export (requires Java)")
    args = parser.parse_args()
    source, output = args.source.resolve(), args.output.resolve()
    if not source.exists():
        parser.error(f"missing input: {source}")
    if source.is_dir() and output.is_relative_to(source):
        parser.error("choose an output folder outside the input disc")
    if not shutil.which("dotnet"):
        parser.error("install the .NET 10 SDK for GTF texture conversion")
    output.mkdir(exist_ok=True, parents=True)
    work = output / "work"
    work.mkdir(exist_ok=True)
    if source.suffix.lower() == ".iso":
        seven = shutil.which("7z") or shutil.which("7zz")
        if not seven and Path(r"C:\Program Files\7-Zip\7z.exe").is_file():
            seven = r"C:\Program Files\7-Zip\7z.exe"
        if not seven:
            parser.error("install 7-Zip to read the ISO")
        subprocess.run([seven, "x", "-y", f"-o{work / 'disc'}", source, "PS3_GAME/*", "-r"], check=True)
        source = work / "disc"
    disc = work / "disc" / "PS3_GAME"
    if source.is_dir():
        usrdir = next((p for p in source.rglob("*") if p.is_dir() and p.name.upper() == "USRDIR"), None)
        if source.name.upper() == "USRDIR":
            usrdir = source
        if usrdir is None:
            parser.error("disc folder has no PS3_GAME/USRDIR")
        disc = usrdir.parent
        source = next((p for p in usrdir.iterdir() if p.name.lower() in ("eyepet.pkf.sdat", "eyepet.pkf")), None)
        if source is None:
            parser.error("USRDIR has no EYEPET.PKF.SDAT or EYEPET.PKF")
    sys.path.insert(0, str(TOOLS))
    from unpack_package import unpack
    region = next((p for p in (disc / "USRDIR").glob("*") if p.name.lower() == "region.dat.sdat"), None)
    if region is not None:
        from unpack_sdat import unpack as unwrap
        unwrap(region, work / "region.dat")
    if source.suffix.lower() == ".sdat":
        from unpack_sdat import unpack as unwrap
        decoded = work / "eyepet.pkf"
        unwrap(source, decoded)
        source = decoded

    def run(tool, *params):
        print(f"Running {tool}", flush=True)
        subprocess.run([sys.executable, TOOLS / tool, *params], cwd=output, check=True)

    unpack(source, output / "raw", output / "manifest.csv")
    run("unpack_psarc.py")
    caustics = output / "raw/eyetoysdk/textures/causticanim.pkf"
    if caustics.is_file():
        unpack(caustics, output / "nested/causticanim", output / "nested_package.csv")
    for folder in ("raw", "nested"):
        if (output / folder).is_dir():
            subprocess.run(["dotnet", "run", "--project", TOOLS / "textures", "-c", "Release",
                            "--", folder, f"converted/{folder}"], cwd=output, check=True)
    for tool in ("geometry", "animation", "havok", "collision", "names_and_music", "misc"):
        run(tool + ".py")
    run("hair_and_trophies.py", disc)
    run("hair_roots.py")
    child = Path("converted/raw/release/pets/pet1_child")
    model = child / "models/pet1_child.model.glb"
    clip = child / "animations/common/compressiontests/pet1_child_walk_medium.anim.gltf"
    if (output / model).is_file() and (output / clip).is_file():
        run("combine.py", model, clip, "converted/EyePet-walk.glb")
    vgm = str(args.vgmstream.resolve()) if args.vgmstream else shutil.which("vgmstream-cli")
    if vgm:
        run("audio.py", vgm, disc)
    if args.ffdec:
        run("flash.py", args.ffdec.resolve())


if __name__ == "__main__":
    main()
