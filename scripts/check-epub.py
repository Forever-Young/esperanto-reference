"""Check every XHTML document in the generated EPUB for XML well-formedness."""
import sys
from pathlib import Path
from xml.etree import ElementTree
from zipfile import ZipFile

with ZipFile(Path(sys.argv[1])) as epub:
    documents = [name for name in epub.namelist() if name.endswith(".xhtml")]
    if not documents:
        raise SystemExit("EPUB contains no XHTML documents")
    for name in documents:
        ElementTree.fromstring(epub.read(name))
print(f"Checked {len(documents)} XHTML documents")
