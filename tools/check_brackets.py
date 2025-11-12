import sys
from pathlib import Path
p = Path(r"c:/git_hub/lib/vazifa.dart")
open_sq = open_par = open_cur = 0
with p.open(encoding='utf-8') as f:
    for i, line in enumerate(f, start=1):
        open_sq += line.count('[')
        open_sq -= line.count(']')
        open_par += line.count('(')
        open_par -= line.count(')')
        open_cur += line.count('{')
        open_cur -= line.count('}')
        if open_sq < 0 or open_par < 0 or open_cur < 0:
            print(f"Negative counts at line {i}: sq={open_sq} par={open_par} cur={open_cur}")
            print(line.rstrip())
            sys.exit(0)
print(f"Final counts: sq={open_sq} par={open_par} cur={open_cur}")
