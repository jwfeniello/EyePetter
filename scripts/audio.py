from pathlib import Path
import csv
import json
import subprocess

cli = "work/vgm/vgmstream-cli.exe"
with open("audio_status.csv", "w", newline="") as log:
    writer = csv.writer(log)
    writer.writerow(("source","streams","exported","detail"))
    for root in (Path("raw"),Path("nested"),Path("work/disc/PS3_GAME")):
        paths = list(root.rglob("*.bnk")) if root.name!="PS3_GAME" else list(root.glob("*.AT3"))
        for path in paths:
            meta = subprocess.run([cli,"-m","-I",path],capture_output=True)
            try:
                info = json.loads(meta.stdout)
            except ValueError:
                writer.writerow((path,0,0,meta.stderr.decode(errors="replace").strip()))
                continue
            count = max(1,(info.get("streamInfo") or {}).get("total",1))
            dest = Path("converted")/path
            dest.mkdir(exist_ok=True,parents=True)
            proc = subprocess.run([cli,"-i","-s","1","-S","0","-o",dest/"?s.wav",path],stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
            writer.writerow((path,count,len(list(dest.glob("*.wav"))),proc.stderr.decode(errors="replace").strip()))
