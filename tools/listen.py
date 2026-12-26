"""Waits until a letter is in the mailbox, prints its name and ends.

Run it in the background. If your tool stops long commands, use --minutes and call it again.
Exit code 0: a letter is there. Exit code 3: none came in that time.
"""
import argparse
import re
import sys
import time
from pathlib import Path


def box_name(text):
    if not re.fullmatch(r"[\w-]+", text):
        raise argparse.ArgumentTypeError("letters, digits, _ and - only")
    return text


def main():
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--root", required=True, type=Path)
    p.add_argument("--to", required=True, type=box_name)
    p.add_argument("--hours", type=float, default=8)
    p.add_argument("--minutes", type=float, help="instead of --hours")
    p.add_argument("--every", type=float, default=10, help="seconds between two looks")
    a = p.parse_args()

    minutes = a.hours * 60 if a.minutes is None else a.minutes
    end = time.monotonic() + minutes * 60
    while True:
        new = sorted((a.root / a.to).glob("*.md"))
        if new:
            for f in new:
                print("letter:", f.name)
            return 0
        left = end - time.monotonic()
        if left <= 0:
            print(f"no letter in {minutes:g} minutes")
            return 3
        time.sleep(min(a.every, left))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
