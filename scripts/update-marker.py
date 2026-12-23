"""Update the Marker cask from GitHub release JSON on stdin."""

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
path = Path("Casks/marker.rb")
cask = path.read_text()


def checksum(arch):
    name = f"marker_{version}_{arch}.dmg"
    assets = [a for a in release["assets"] if a["name"] == name]
    if len(assets) != 1 or not re.fullmatch(r"sha256:[0-9a-f]{64}", assets[0].get("digest") or ""):
        sys.exit(f"Missing or invalid release checksum for {name}")
    return assets[0]["digest"][7:]


block = re.compile(
    r'^  version "(\d+\.\d+\.\d+)"\n'
    r'  sha256 arm: +"[0-9a-f]{64}",\n'
    r' +intel: +"[0-9a-f]{64}"$', re.MULTILINE
)
current = block.search(cask)
if not current:
    sys.exit("Unexpected Marker cask format")
if tuple(map(int, version.split("."))) <= tuple(map(int, current[1].split("."))):
    print(f"No update: current version {current[1]}, latest release {tag}")
    sys.exit(0)

updated = (
    f'  version "{version}"\n'
    f'  sha256 arm:   "{checksum("aarch64")}",\n'
    f'         intel: "{checksum("x64")}"'
)
path.write_text(block.sub(updated, cask, count=1))
