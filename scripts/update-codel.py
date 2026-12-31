#!/usr/bin/env python3
"""Render the Codel formula from one published GitHub release."""

import argparse
import hashlib
import json
import re
from pathlib import Path
from urllib.request import urlopen

REPO = "corintai/Codel"
URL = f"https://github.com/{REPO}/releases/download"
FORMULA = Path(__file__).resolve().parents[1] / "Formula/codel.rb"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"


def read(path):
    with urlopen(path, timeout=60) as response:
        return response.read()


def render(version, sums, fetch):
    if not re.fullmatch(VERSION, version):
        raise SystemExit("Expected a stable X.Y.Z release")
    lines = [
        "class Codel < Formula",
        '  desc "Compile, test and run Codel decision policies"',
        f'  homepage "https://github.com/{REPO}"',
        f'  version "{version}"',
        '  license "Apache-2.0"',
    ]
    for os, system in [("macos", "darwin"), ("linux", "linux")]:
        lines.extend(["", f"  on_{os} do"])
        for cpu, arch in [("arm", "arm64"), ("intel", "x64")]:
            file = f"codel-cli-{version}-{system}-{arch}.tar.gz"
            digest = hashlib.sha256(fetch(file)).hexdigest()
            if [line for line in sums if line[1:] == [file]] != [[digest, file]]:
                raise SystemExit(f"Missing, duplicate or mismatched checksum for {file}")
            if cpu == "intel":
                lines.append("")
            lines.extend(
                [
                    f"    on_{cpu} do",
                    f'      url "{URL}/v#{{version}}/codel-cli-#{{version}}-{system}-{arch}.tar.gz"',
                    f'      sha256 "{digest}"',
                    "    end",
                ]
            )
        lines.append("  end")
    return (
        "\n".join(lines)
        + """

  def install
    bin.install "codel"
  end

  test do
    assert_equal "codel-cli #{version} (Standard)", shell_output("#{bin}/codel --version").strip
    system bin/"codel", "init", "--policy", testpath/"demo"
    system bin/"codel", "test", "--no-daemon", "--policy", testpath/"demo"
  end
end
"""
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--release-dir", type=Path, help="read an offline release directory")
    parser.add_argument("--check", action="store_true", help="verify without editing")
    args = parser.parse_args()
    if args.release_dir:
        version = json.loads((args.release_dir / "version.json").read_bytes())["version"]

        def fetch(name):
            return (args.release_dir / name).read_bytes()
    else:
        release = json.loads(read(f"https://api.github.com/repos/{REPO}/releases/latest"))
        tag = release["tag_name"]
        if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag):
            raise SystemExit("Expected a published stable release")
        version = tag[1:]

        def fetch(name):
            return read(f"{URL}/{tag}/{name}")

    current = FORMULA.read_text() if FORMULA.exists() else ""
    old = re.search(r'^  version "([0-9.]+)"', current, re.MULTILINE)
    if old and tuple(map(int, version.split("."))) < tuple(map(int, old[1].split("."))):
        raise SystemExit("Refusing a downgrade")
    if old and old[1] == version and not args.check and not args.release_dir:
        return
    sums = [line.split() for line in fetch("SHA256SUMS").decode().splitlines()]
    formula = render(version, sums, fetch)
    if formula != current:
        if args.check or (old and old[1] == version):
            raise SystemExit("Formula differs from the published release")
        FORMULA.write_text(formula)


if __name__ == "__main__":
    main()
