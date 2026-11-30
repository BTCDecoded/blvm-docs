#!/usr/bin/env python3
"""Add a home link to the book's own menu bar.

The chapter sidebar and its toggle stay as mdBook built them. A second menu
in front of #body-container sits under the fixed sidebar, so those links
do not receive clicks.
"""
from __future__ import annotations

import sys
from pathlib import Path

HOME = '<a class="site-home" href="https://btcdecoded.org/" title="BTCDecoded">BTCDecoded</a>'
NEEDLE = '<div class="right-buttons">'


def insert(html: str) -> str:
    if 'class="site-home"' in html:
        return html
    if NEEDLE not in html:
        return html
    return html.replace(
        NEEDLE,
        NEEDLE + "\n                        " + HOME,
        1,
    )


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else "book")
    if not root.is_dir():
        print(f"missing book dir: {root}", file=sys.stderr)
        return 1
    n = 0
    for path in root.rglob("*.html"):
        text = path.read_text(encoding="utf-8")
        updated = insert(text)
        if updated != text:
            path.write_text(updated, encoding="utf-8")
            n += 1
    print(f"home link inserted in {n} pages")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
