# EyePetter

Tools for unpacking and converting EyePet on PS3 (US disc, BCUS98214).

[Download the animated pet (.glb)](https://github.com/jwfeniello/EyePetter/releases/download/pet-walk-v1/EyePet-walk.glb)

## Extract a disc

Install Python 3.10+, the .NET 10 SDK, and 7-Zip for ISO input. From the repo folder, run

```sh
python -m pip install -r requirements.txt
python extract_all.py "EyePet (USA).iso" out
```

An extracted disc folder, `EYEPET.PKF.SDAT`, or a decoded PKF also works. Use a fresh output folder for each disc.

- `out/raw/` holds the unpacked game files. Archive-specific files go in `out/nested/`.
- `out/converted/` holds models, skeletons, animations, textures, collision meshes, and the animated pet GLB.
- `out/manifest.csv` lists package paths, offsets, sizes, and hashes. The other CSVs cover individual converters.

For WAV export, put `vgmstream-cli` on PATH or pass `--vgmstream PATH`. For Flash resources, install Java and pass `--ffdec PATH/TO/ffdec.jar`.

## Blender fur

After extraction, build the furry child pet with Blender 5.3.

```sh
blender -b --python-exit-code 1 -P blender/blender_fur.py -- out
```

Open `out/converted/EyePet-fur.blend` and press Space to play the walk.

[Converters](tools/) · [IDA scripts](ida_scripts/) · [File formats](docs/FORMATS.md) · [Fur simulation](docs/FUR.md)
