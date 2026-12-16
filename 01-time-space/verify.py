"""Verify the release of one preprint. Requires Python 3.10+ and Lean 4.37.0."""
from argparse import ArgumentParser
from pathlib import Path
import hashlib
import re
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parent

def run(args):
    p = subprocess.run([str(x) for x in args], cwd=root, encoding="utf-8",
                       errors="replace", stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if p.returncode:
        raise SystemExit(p.stdout or "Process failed: " + str(args[0]))
    return p.stdout.strip()

def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Path to Lean 4.37.0")
    parser.add_argument("--typst", help="Also compile the manuscript in an isolated temporary directory")
    parser.add_argument("--hash-only", action="store_true", help="Only check the release files")
    opt = parser.parse_args()
    if (root/"SHA256SUMS").is_file():
        for line in (root/"SHA256SUMS").read_text("utf-8").splitlines():
            expected, name = line.split("  ", 1)
            if Path(name).name != name or expected != hashlib.sha256((root/name).read_bytes()).hexdigest():
                raise SystemExit("Checksum mismatch for " + name)
        print("Release checksums passed.")
    if opt.hash_only:
        if not (root/"SHA256SUMS").is_file():
            raise SystemExit("No checksum list in this directory.")
        return
    version = run([opt.lean,"--version"])
    if "version 4.37.0," not in version:
        raise SystemExit("Use the Lean version in lean-toolchain. Found " + version)
    print(version)
    for file in sorted(root.glob("*.lean")):
        print(file.name)
        report = run([opt.lean,file.name])
        print(report or "(no messages)")
        if re.search(r"\bsorry(Ax)?\b|warning:|error:", report):
            raise SystemExit("Unexpected Lean diagnostic.")
        lists = re.findall(r"depends on axioms:\s*\[([^\]]*)\]", report)
        if not lists:
            raise SystemExit("No axiom report.")
        for names in lists:
            extra={i.strip() for i in names.split(",")} - {"propext","Classical.choice","Quot.sound",""}
            if extra:
                raise SystemExit("Unexpected axiom: " + str(extra))
    if (root/"lift_check.py").is_file():
        expected = (root/"lift_check.txt").read_text("utf-8").strip()
        got = run([sys.executable,"-B","lift_check.py"])
        if got != expected:
            raise SystemExit("Numerical output differs from lift_check.txt.\n" + got)
        print("Finite examples reproduced.")
    if opt.typst:
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp)/"paper.typ"
            src.write_bytes((root/"paper.typ").read_bytes())
            print(run([opt.typst,"--version"]))
            messages=run([opt.typst,"compile","--ignore-system-fonts",src,src.with_suffix(".pdf")])
            if messages:
                raise SystemExit("Unexpected Typst message: " + messages)
            print("Isolated Typst compilation passed.")
    print("All requested checks passed. Only the stated Lean lemmas are formalized.")

if __name__=="__main__":
    main()
