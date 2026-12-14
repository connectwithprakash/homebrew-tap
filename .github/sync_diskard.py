"""Sync only complete, newer stable Diskard releases. Never run downloaded code."""

import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile

REPO = "connectwithprakash/diskard"
FORMULA = Path("Formula/diskard.rb")
TARGETS = ("aarch64-apple-darwin", "x86_64-apple-darwin",
           "aarch64-unknown-linux-gnu", "x86_64-unknown-linux-gnu")


def version(value):
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", value):
        raise ValueError(f"Unexpected version {value!r}")
    return tuple(map(int, value.split(".")))


def update(text, tag, directory):
    old, = re.findall(r'^  version "([^"]+)"$', text, re.M)
    result = text.replace(f'version "{old}"', f'version "{tag[1:]}"')
    for target in TARGETS:
        name = f"diskard-{target}.tar.gz"
        digest = hashlib.sha256((directory / name).read_bytes()).hexdigest()
        if digest != (directory / (name + ".sha256")).read_text().split()[0]:
            raise ValueError(f"Checksum mismatch for {name}")
        base = f"https://github.com/{REPO}/releases/download"
        pattern = re.escape(f'{base}/v{old}/{name}"') + r'(\s+sha256 ")[a-f0-9]{64}"'
        result, count = re.subn(pattern, rf'{base}/{tag}/{name}"\g<1>{digest}"', result)
        if count != 1:
            raise ValueError(f"Unexpected formula entry for {target}")
    return result


def main():
    text = FORMULA.read_text()
    old, = re.findall(r'^  version "([^"]+)"$', text, re.M)
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{REPO}/releases/latest"]))
    tag = release["tag_name"]
    if not tag.startswith("v") or version(tag[1:]) <= version(old):
        print("No newer stable Diskard release")
        return
    names = {asset["name"] for asset in release["assets"]}
    cmd = ["gh", "release", "download", tag, "--repo", REPO]
    for target in TARGETS:
        for suffix in (".tar.gz", ".tar.gz.sha256"):
            name = f"diskard-{target}{suffix}"
            if name not in names:
                raise ValueError(f"Release incomplete, retry after upload of {name}")
            cmd.extend(["--pattern", name])
    with tempfile.TemporaryDirectory() as temp:
        subprocess.run([*cmd, "--dir", temp], check=True)
        FORMULA.write_text(update(text, tag, Path(temp)))
    print(f"Verified all four archives for {tag}")


if __name__ == "__main__":
    main()
