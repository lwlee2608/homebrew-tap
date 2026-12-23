"""Update the Tokentop cask from GitHub release JSON on stdin."""

import json
import re
import sys
from pathlib import Path

release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    print(f"Skip non-stable release {tag}")
    sys.exit(0)

version = tag[1:]
path = Path("Casks/tokentop.rb")
cask = path.read_text()
current = re.search(r'^  version "(\d+\.\d+\.\d+)"$', cask, re.MULTILINE)
if not current:
    sys.exit("Unexpected Tokentop cask format")
if tuple(map(int, version.split("."))) <= tuple(map(int, current[1].split("."))):
    print(f"No update: current version {current[1]}, latest release {tag}")
    sys.exit(0)

cask = cask.replace(current[0], f'  version "{version}"', 1)
for system in ("darwin", "linux"):
    for arch in ("arm64", "amd64"):
        suffix = f"_{system}_{arch}.tar.gz"
        name = f"tokentop_{version}{suffix}"
        assets = [a for a in release["assets"] if a["name"] == name]
        digest = assets[0].get("digest") if len(assets) == 1 else None
        if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
            sys.exit(f"Missing or invalid release checksum for {name}")

        # Match the archive URL so the order of the platform blocks does not matter.
        pattern = r'sha256 "[0-9a-f]{64}"(?=\n +url "[^"\n]+' + re.escape(suffix) + r'")'
        cask, count = re.subn(pattern, f'sha256 "{digest[7:]}"', cask)
        if count != 1:
            sys.exit(f"Expected one checksum in the cask for {name}")

path.write_text(cask)
