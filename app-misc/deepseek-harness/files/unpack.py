"""Assemble the npm runtime tree without executing package lifecycle hooks."""

from base64 import b64encode
import hashlib
import json
import os
from pathlib import Path
import sys
import tarfile


def unpack(target, filename, integrity, bins):
    dest = Path(target)
    if (not dest.parts or dest.parts[0] != 'node_modules' or '..' in dest.parts
            or '.bin' in dest.parts or Path(filename).name != filename):
        raise ValueError(target)
    if dest.exists():
        raise ValueError(f'Duplicate package path: {target}')
    with (Path(sys.argv[1]) / filename).open('rb') as archive:
        digest = hashlib.file_digest(archive, 'sha512').digest()
        if 'sha512-' + b64encode(digest).decode() != integrity:
            raise ValueError(f'Failed npm integrity check: {filename}')
        archive.seek(0)
        with tarfile.open(fileobj=archive, mode='r|gz') as tar:
            for member in tar:
                if member.isdir():
                    continue
                if not member.isfile():
                    raise ValueError(f'Unexpected archive member: {member.name}')
                # Most archives use package/, some use another root directory.
                root, _, path = member.name.partition('/')
                if (not root or root in {'.', '..'} or not path or path.startswith('/')
                        or '..' in Path(path).parts or 'node_modules' in Path(path).parts):
                    raise ValueError(f'Unsafe npm path: {member.name}')
                member.name = path
                existing = dest / path
                if existing.exists():
                    # agent-base and https-proxy-agent include both ./dist/index.js
                    # and dist/index.js. Accept only identical regular files.
                    with existing.open('rb') as old, tar.extractfile(member) as new:
                        if (hashlib.file_digest(old, 'sha512').digest() !=
                                hashlib.file_digest(new, 'sha512').digest()):
                            raise ValueError(f'Conflicting archive entry: {path}')
                    continue
                tar.extract(member, dest, filter='data')
    for name, relpath in bins.items():
        entry = dest / relpath
        if (not entry.resolve().is_relative_to(dest.resolve()) or not entry.is_file()
                or not name or name in {'.', '..'} or '/' in name):
            raise ValueError(name)
        entry.chmod(0o755)
        modules = next(p for p in dest.parents if p.name == 'node_modules')
        link = modules / '.bin' / name
        link.parent.mkdir(exist_ok=True)
        link.symlink_to(os.path.relpath(entry, link.parent))


for record in sys.stdin:
    unpack(*json.loads(record))
