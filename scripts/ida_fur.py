"""IDA batch script for the embedded fur job, loaded at SPU address zero."""
import re
from pathlib import Path
import ida_auto
import ida_bytes
import ida_funcs
import ida_ida
import ida_lines
import ida_name
import ida_ua
import idc

root=Path(idc.get_input_file_path()).resolve().parents[1]
symbols={int(k,16):v for k,v in re.findall(r"(?m)^([0-9a-f]{8}) ([^\r\n]+)",(root/"fur_spu_symbols.txt").read_text())}
ida_ida.inf_set_be(True)
for addr,name in sorted(symbols.items()):
    if addr<48 or name.startswith("."):continue
    ida_ua.create_insn(addr)
    ida_name.set_name(addr,re.sub(r"[^\w]","_",name),ida_name.SN_FORCE)
    ida_funcs.add_func(addr)
ida_auto.auto_wait()
with (root/"fur_spu.asm").open("w") as output:
    for start,name in sorted(symbols.items()):
        if not name.startswith("Etc::Fur::"):continue
        end=min(x for x in symbols if x>start)
        output.write(f"\n{name}\n")
        for pc in range(start,end,4):
            ida_ua.create_insn(pc)
            output.write(f"{pc:08x}  {ida_lines.tag_remove(idc.generate_disasm_line(pc,0) or '')}\n")
idc.qexit(0)
