#!/usr/bin/env python3
"""Clean a folder tree using a keep list and a remove list.

Usage:
  python cleanup.py FOLDER keep.txt remove.txt            # preview only
  python cleanup.py FOLDER keep.txt remove.txt --delete   # really delete
"""

import argparse
import hashlib
import os
import shutil
import stat
import sys
from pathlib import Path

SKIP = {".git"}  # never searched for duplicates (would break repositories)


def read_names(path):
    return set(Path(path).read_text(encoding="utf-8-sig").split())


def is_link(path):
    """True for symlinks and Windows junctions."""
    return os.path.islink(path) or os.path.realpath(path) != os.path.abspath(path)


def contains_kept(folder, keep):
    return any(d.casefold() in keep for _, dirs, _ in os.walk(folder) for d in dirs)


def scan(root, keep, remove):
    folders, files = [], []

    def fail(err):
        sys.exit(f"Cannot read a folder, nothing was deleted: {err}")

    for current, dirs, names in os.walk(root, onerror=fail):
        visit = []
        for d in sorted(dirs):
            path = Path(current, d)
            if is_link(path) or d.casefold() in keep:
                continue  # leave links and kept folders completely alone
            if d in remove:
                if contains_kept(path, keep):
                    print(f"SKIPPED (has a kept folder inside): {path}")
                else:
                    folders.append(path)
            elif d not in SKIP:
                visit.append(d)
        dirs[:] = visit
        files += [Path(current, n) for n in names if not is_link(Path(current, n))]
    return folders, files


def find_readmes(root, removed):
    """Every README.md, including those in keep folders."""
    found = []
    for current, dirs, names in os.walk(root):
        dirs[:] = [
            d
            for d in sorted(dirs)
            if d not in SKIP
            and not is_link(Path(current, d))
            and Path(current, d) not in removed
        ]
        found += [
            Path(current, n)
            for n in names
            if n.casefold() == "readme.md" and not is_link(Path(current, n))
        ]
    return found


def file_hash(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def find_duplicates(files):
    duplicates, seen = [], {}
    # The copy closest to the top folder is the one that survives
    for path in sorted(files, key=lambda p: (len(p.parts), str(p))):
        if path.name.casefold() == "readme.md":
            continue  # handled by find_readmes
        try:
            if not path.is_file() or path.stat().st_size == 0:
                continue  # empty files are often intentional
            digest = file_hash(path)
        except OSError as err:
            print(f"SKIPPED (unreadable): {path}: {err}")
            continue
        if digest in seen:
            duplicates.append((path, seen[digest]))
        else:
            seen[digest] = path
    return duplicates


def force_remove(func, path, _):
    os.chmod(path, stat.S_IWRITE)  # Windows read-only files
    func(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("folder")
    parser.add_argument("keep_file")
    parser.add_argument("remove_file")
    parser.add_argument("--delete", action="store_true", help="actually delete")
    args = parser.parse_args()

    root = Path(args.folder).resolve()
    if not root.is_dir():
        sys.exit(f"Not a folder: {root}")
    keep = {n.casefold() for n in read_names(args.keep_file)}
    remove = read_names(args.remove_file)
    both = sorted(n for n in remove if n.casefold() in keep)
    if both:
        sys.exit(f"In both lists, fix this first: {' '.join(both)}")

    folders, files = scan(root, keep, remove)
    own = {Path(p).resolve() for p in (__file__, args.keep_file, args.remove_file)}
    readmes = find_readmes(root, set(folders))
    duplicates = find_duplicates([f for f in files if f not in own])

    for f in folders:
        print(f"FOLDER     {f}")
    for f in readmes:
        print(f"README     {f}")
    for f, original in duplicates:
        print(f"DUPLICATE  {f}  (same as {original})")
    print(
        f"\n{len(folders)} folders, {len(readmes)} READMEs, {len(duplicates)} duplicates"
    )

    if not args.delete:
        print("Preview only. Nothing was deleted. Add --delete to delete.")
        return
    if input("Permanently delete these? Type yes: ").strip() != "yes":
        sys.exit("Cancelled.")

    for path in folders + readmes + [d for d, _ in duplicates]:
        try:
            if path.is_dir():
                shutil.rmtree(path, onerror=force_remove)
            else:
                path.unlink()
        except OSError as err:
            print(f"FAILED: {path}: {err}")
    print("Done.")


if __name__ == "__main__":
    main()
