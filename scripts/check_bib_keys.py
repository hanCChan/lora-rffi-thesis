#!/usr/bin/env python3
"""检查 overleaf/*.tex 中的 \\cite{} 键是否均存在于 refs.bib。"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "overleaf"
BIB = ROOT / "refs.bib"


def main() -> int:
    tex = "\n".join(
        p.read_text(encoding="utf-8", errors="ignore")
        for p in ROOT.glob("**/*.tex")
    )
    bib = BIB.read_text(encoding="utf-8", errors="ignore")

    cite_cmds = re.findall(r"\\cite[a-zA-Z*]*\s*(?:\[[^\]]*\])*\s*\{([^}]+)\}", tex)
    cite_keys: set[str] = set()
    for group in cite_cmds:
        for k in group.split(","):
            k = k.strip()
            if k:
                cite_keys.add(k)

    bib_keys = set(re.findall(r"@\w+\s*\{\s*([^,\s]+)", bib))
    missing = sorted(cite_keys - bib_keys)
    unused = sorted(bib_keys - cite_keys)

    print(f"cite keys: {len(cite_keys)}")
    print(f"bib keys: {len(bib_keys)}")
    print(f"missing keys: {len(missing)}")
    for k in missing:
        print(f"  MISSING  {k}")
    print(f"unused bib keys (info): {len(unused)}")

    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
