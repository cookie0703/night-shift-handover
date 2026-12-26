"""Letters between assistants as plain files: <root>/<to>/<time>_<from>_<subject>.md

Same letters and folders as mail.ps1. Python 3.8 or later, standard library only.
"""
import argparse
import os
import re
import sys
import time
from datetime import datetime
from pathlib import Path


def box_name(text):
    if not re.fullmatch(r"[\w-]+", text):
        raise argparse.ArgumentTypeError("letters, digits, _ and - only")
    return text


def again(work, tries=6):
    """Another program may hold the file for a moment: try again, then give up aloud."""
    for n in range(tries):
        try:
            return work()
        except PermissionError:
            if n == tries - 1:
                raise
            time.sleep(0.2 * 2 ** n)


def move(old, new):
    if new.exists():
        raise SystemExit(f"already there, nothing moved: {new}")
    again(lambda: os.rename(old, new))


def main():
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("do", choices=["send", "list", "read", "done"])
    p.add_argument("--root", required=True, type=Path)
    p.add_argument("--to", required=True, type=box_name)
    p.add_argument("--from", dest="sender", type=box_name)
    p.add_argument("--subject")
    p.add_argument("--body", default="")
    p.add_argument("--name", help="a file name from list")
    a = p.parse_args()

    box = a.root / a.to
    (box / "done").mkdir(parents=True, exist_ok=True)

    if a.do == "send":
        if not a.sender or not a.subject:
            p.error("give --from and --subject")
        short = re.sub(r"[^\w-]+", "_", a.subject).strip("_")[:60]
        now = datetime.now()
        name = f"{now:%Y%m%d-%H%M%S}-{now.microsecond // 1000:03d}_{a.sender}_{short}.md"
        # Written under another name first, so that a listener never sees half a letter.
        part = box / (name + ".part")
        text = f"From: {a.sender}\nSubject: {a.subject}\n\n{a.body}\n"
        again(lambda: part.write_bytes(text.encode("utf-8")))
        move(part, box / name)
        print(name)
    elif a.do == "list":
        for f in sorted(box.glob("*.md")):
            print(f.name)
    else:
        if not a.name or a.name in (".", "..") or re.search(r"[\\/:]", a.name):
            p.error("give --name, a file name from list")
        if a.do == "read":
            print(again(lambda: (box / a.name).read_text(encoding="utf-8-sig")), end="")
        else:
            move(box / a.name, box / "done" / a.name)


if __name__ == "__main__":
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8")
    main()
