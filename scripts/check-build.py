"""Fail the deployment if essential pages, search or RSS are missing."""
from pathlib import Path
import json
import sys
import xml.etree.ElementTree as ET

root = Path(sys.argv[1] if len(sys.argv) > 1 else "public")
for relative in ("index.html", "posts/index.html", "search/index.html",
                 "categories/index.html", "about/index.html", "index.xml",
                 "index.json", "robots.txt"):
    f = root / relative
    assert f.is_file() and f.stat().st_size > 0, f"Missing or empty: {relative}"
index = json.loads((root / "index.json").read_text(encoding="utf-8"))
assert isinstance(index, list), "Expected PaperMod JSON search index"
feed = ET.parse(root / "index.xml")
assert feed.getroot().tag == "rss", "Expected RSS feed"
print(f"Verified essential pages, RSS and search index ({len(index)} entries).")
