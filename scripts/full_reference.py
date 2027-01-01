"""Copy every top-level declaration unchanged, removing only #eval and printing commands."""
from pathlib import Path
import re,sys
base=Path(__file__).resolve().parents[1]
src=base/'original/MUMUP ALPHA O.lean'
lines=src.read_text().splitlines()
strip=False
for i,line in enumerate(lines):
    if line and not line.startswith((' ','\t')):
        strip=bool(re.match('^#(eval|print|reduce)\\b',line))
    if strip: lines[i]=''
p=Path(sys.argv[1])
p.parent.mkdir(parents=True,exist_ok=True)
p.write_text('\n'.join(lines)+'\n#print axioms MUMUP.unifiedDecisionCorrect\n')
