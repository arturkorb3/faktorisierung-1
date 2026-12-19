"""Reproduce the checked declarations and numerical checks of Preprint X.

Python 3.10+, standard library only. Use --lean PATH with Lean 4.37.0,
optionally --typst PATH with Typst 0.15.1, and --full when external
independent proof-term checkers are installed beside lean. No network calls.
"""
from pathlib import Path
import argparse
import gzip
import hashlib
import json
import os
import re
import shutil
import subprocess as sp
import tempfile
import sys

ROOT = Path(__file__).resolve().parent
VERSION = "4.37.0"
OK = {"propext", "Classical.choice", "Quot.sound"}


def check_manifest():
    data = (ROOT / "SHA256SUMS").read_text("utf-8").splitlines()
    for line in data:
        checksum, name = line.split("  ", 1)
        if name != Path(name).name or checksum != hashlib.sha256((ROOT / name).read_bytes()).hexdigest():
            raise SystemExit("Changed file: " + name)
    print("Release hashes match.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--typst", help="Optional Typst executable for packages that include the manuscript")
    parser.add_argument("--lean", default="lean", help="Lean executable or complete path to lean")
    parser.add_argument("--full", action="store_true", help="Also re-export, replay, and run independent checkers.")
    parser.add_argument("--hash-only", action="store_true", help="Check the packaged files without compiling.")
    parser.add_argument("--edited", action="store_true", help="Recompile an edited working copy without comparing release hashes.")
    parser.add_argument("--save", type=Path, help="Save the new report and statement listing in this directory.")
    args = parser.parse_args()
    if args.hash_only and args.edited:
        parser.error("--hash-only requires the release manifest")
    if not args.edited:
        check_manifest()
    if args.hash_only:
        return
    plan = json.loads((ROOT / "proofs.json").read_text("utf-8"))
    pdf = ROOT / plan["reference"].split("/")[-1]
    if pdf.is_file() and not args.edited and hashlib.sha256(pdf.read_bytes()).hexdigest() != plan["pdf_sha256"]:
        raise SystemExit("PDF does not match the reference manuscript.")
    decls = plan["declarations"]
    if not decls or len(set(decls)) != len(decls):
        raise SystemExit("Empty or duplicated declaration list")
    lean = shutil.which(args.lean)
    if not lean:
        raise SystemExit("Install Lean " + VERSION + " or supply --lean PATH")
    report = []

    def log(s):
        report.append(str(s))
        print(s, flush=True)

    with tempfile.TemporaryDirectory(prefix="preprint-") as tmp:
        tmp = Path(tmp)
        env = os.environ.copy()
        env["LEAN_PATH"] = str(tmp)
        env["LEAN_NUM_THREADS"] = "2"
        shutil.copyfile(ROOT / "lean-toolchain", tmp / "lean-toolchain")

        def command(*cmd):
            r = sp.run(
                list(map(str, cmd)),
                cwd=tmp,
                env=env,
                encoding="utf-8",
                errors="replace",
                stdout=sp.PIPE,
                stderr=sp.STDOUT,
            )
            if r.returncode:
                raise SystemExit(r.stdout or f"Failed: {cmd[0]} ({r.returncode})")
            return r.stdout.strip()

        version = command(lean, "--version")
        if "version " + VERSION + "," not in version:
            raise SystemExit("Wrong toolchain: " + version)
        log(plan["title"])
        log(version)
        lb = Path(command(lean, "--print-prefix")) / "bin"

        def tool(name):
            exe = lb / (name + (".exe" if os.name == "nt" else ""))
            if not exe.is_file():
                raise SystemExit("Tool missing in this distribution: " + str(exe))
            return exe

        modules = plan["modules"]
        allowed = {"Std"}
        for m in modules:
            if not re.fullmatch(r"[A-Za-z0-9_]+", m):
                raise SystemExit("Invalid module name")
            name = m + ".lean"
            source = ROOT / name
            s = source.read_text("utf-8-sig")
            imports = re.findall(r"^import\s+(\S+)", s, re.M)
            if not set(imports) <= allowed:
                raise SystemExit("Unexpected import in " + name)
            shutil.copyfile(source, tmp / name)
            out = command(lean, "-o", m + ".olean", name)
            if re.search(r"\bsorry(Ax)?\b|warning:|error:", out):
                raise SystemExit(out)
            allowed.add(m)
            log(f"PASS {name}")
        head = "".join("import " + m + "\n" for m in modules)
        audit = head + "".join("#print axioms " + d + "\n" for d in decls)
        (tmp / "Audit.lean").write_text(audit, "utf8")
        out = command(lean, "Audit.lean")
        names = re.findall(r"'([^']+)' (?:depends on axioms|does not depend on any axioms)", out)
        if names != decls:
            raise SystemExit("Axiom report differs from declared theorem list.\n" + out)
        for group in re.findall(r"depends on axioms:\s*\[([^\]]*)\]", out):
            others = {v.strip() for v in group.split(",")} - OK
            if others:
                raise SystemExit("Unexpected axioms: " + str(others))
        log(out)
        log(f"PASS axiom checks for {len(decls)} declarations")
        types = head + "".join("#check " + d + "\n" for d in plan["focus"])
        (tmp / "Statements.lean").write_text(types, "utf8")
        types_out = command(lean, "Statements.lean")
        if args.save:
            args.save.mkdir(exist_ok=True, parents=True)
            (args.save / "statements.txt").write_bytes((types_out + "\n").encode("utf-8"))
        if args.full:
            dest = tmp / "proof.ndjson"
            with dest.open("wb") as stream:
                sp.run([tool("leanexport"), *modules, "--", *decls], cwd=tmp, env=env, stdout=stream, check=True)
            payload = dest.read_bytes()
            digest = hashlib.sha256(payload).hexdigest()
            log(f"Lean export: {len(payload)} bytes, SHA-256 {digest}")
            if args.save:
                (args.save / "proof.ndjson.gz").write_bytes(gzip.compress(payload, compresslevel=6, mtime=0))
            if not args.edited and (ROOT / "proof.ndjson.gz").is_file():
                frozen = gzip.decompress((ROOT / "proof.ndjson.gz").read_bytes())
                log("Export byte comparison: " + ("identical" if frozen == payload else
                    "different ordering or contents, checking both exports separately"))
                if frozen != payload:
                    (tmp / "packaged.ndjson").write_bytes(frozen)
            for proof in sorted(tmp.glob("*.ndjson")):
                config = {
                    "export_file_path": str(proof),
                    "permitted_axioms": sorted(OK),
                    "unpermitted_axiom_hard_error": True,
                    "nat_extension": True,
                    "string_extension": True,
                    "num_threads": 2,
                }
                (tmp / "nanoda.json").write_text(json.dumps(config), "utf8")
                for name, params in [
                    ("leanchecker", ["--from-export", proof]),
                    ("leanchecker-paranoid", ["--from-export", proof]),
                    ("con-ron", ["--verified", "--jobs=2", proof]),
                    ("con-leche", [proof]),
                    ("nanoda_bin", [tmp / "nanoda.json"]),
                ]:
                    result = command(tool(name), *params)
                    if name.startswith("leanchecker") and "accepts the solution" not in result:
                        raise SystemExit(result)
                    if name.startswith("con-") and not re.search(r"accepted \d+ declarations", result):
                        raise SystemExit(result)
                    log(f"PASS {name} ({proof.name})" + (" | " + result.splitlines()[-1] if result else " | exit 0"))
        if (ROOT / "unconditional_check.py").is_file():
            observed = command(sys.executable, "-B", "-X", "utf8", ROOT / "unconditional_check.py")
            expected = (ROOT / "unconditional_check.txt").read_text("utf-8").strip()
            if observed != expected:
                raise SystemExit("The numerical check output changed.")
            log("PASS unconditional_check.py (reproducible rational & finite checks)")
        if args.typst:
            if not (ROOT / "paper.typ").is_file():
                raise SystemExit("Use the full paper package for --typst.")
            (tmp / "typeset").mkdir()
            src = tmp / "typeset" / "paper.typ"
            shutil.copyfile(ROOT / "paper.typ", src)
            msg = command(args.typst, "compile", "--ignore-system-fonts", src, src.with_suffix(".pdf"))
            if msg:
                raise SystemExit(msg)
            log("PASS isolated manuscript build with " + command(args.typst, "--version"))
        log("All requested checks passed.")
        if args.save:
            (args.save / "lean-report.txt").write_bytes(("\n".join(report) + "\n").encode("utf-8"))


if __name__ == "__main__":
    main()
