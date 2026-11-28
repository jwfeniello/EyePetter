from pathlib import Path
import csv
import os
import subprocess
import sys
root=Path("work/flash_input")
root.mkdir(parents=True,exist_ok=True)
with open("flash_manifest.csv","w",newline="") as index:
    writer=csv.writer(index)
    writer.writerow(("source","export_folder"))
    for row in csv.DictReader(open("manifest.csv")):
        if not row["path"].endswith(".swf"):continue
        path=Path("raw")/row["path"]
        target=root/(row["sha256"]+".swf")
        if not target.exists():os.link(path,target)
        writer.writerow((path,Path("converted/flash")/target.name))
jar = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("work/ffdec/ffdec.jar")
with open("work/flash-export.log","w") as log:
    subprocess.run(["java","-Xmx900m","-jar",jar,"-onerror","ignore","-export","shape,morphshape,image,sound,movie,font,font4,binaryData,text,script,symbolClass","converted/flash",root],stdout=log,stderr=log,check=True)
