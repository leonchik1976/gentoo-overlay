"""Materialize the two locked trees, without package-manager lifecycle hooks."""
import base64
import hashlib
import json
from pathlib import Path
import sys
import tarfile

dist, host, shell = map(Path, sys.argv[1:])
cache = Path('downloads')
cache.mkdir()
for layout, root in [(host, Path('out/resources/app/dsh')), (shell, Path('.'))]:
    for line in layout.read_text().splitlines():
        key, filename, digest, _ = json.loads(line)
        archive = dist / filename
        if not key:
            # preparePrimaryRuntime verifies these files before unpacking them.
            (cache / digest).symlink_to(archive)
            continue
        # Desktop-specific provider pins replace the corresponding CLI records.
        target = (Path('out/resources/app/dsh') if key.startswith('node_modules/@earendil-works/')
                  else root) / key
        if not key.startswith('node_modules/') or '..' in target.parts or target.exists():
            raise ValueError(key)
        with archive.open('rb') as stream:
            sri = base64.b64encode(hashlib.file_digest(stream, 'sha512').digest()).decode()
            if 'sha512-' + sri != digest:
                raise ValueError(filename)
            stream.seek(0)
            with tarfile.open(fileobj=stream, mode='r|gz') as tar:
                for item in tar:
                    if item.isdir():
                        continue
                    prefix, _, name = item.name.partition('/')
                    if (not item.isfile() or not prefix or not name or name.startswith('/')
                            or '..' in Path(name).parts):
                        raise ValueError(item.name)
                    item.name = name
                    tar.extract(item, target, filter='data')
