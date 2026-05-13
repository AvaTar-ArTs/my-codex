from __future__ import annotations

import json
import os
import socket
import subprocess
import sys
from pathlib import Path


SCRIPT = Path("/Users/steven/.codex/skills/workspace-ecosystem-audit/scripts/inventory.py")


def run_inventory(root: Path, out_path: Path) -> dict:
    subprocess.run(
        [
            sys.executable,
            str(SCRIPT),
            "--roots",
            str(root),
            "--out",
            str(out_path),
            "--max-hash-bytes",
            "1024",
            "--max-preview-bytes",
            "64",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    return json.loads(out_path.read_text())


def test_inventory_includes_socket_without_hash_or_preview(tmp_path: Path) -> None:
    root = Path("/tmp") / f"codex-audit-root-{os.getpid()}"
    if root.exists():
        for child in root.iterdir():
            if child.is_file() or child.is_symlink():
                child.unlink()
        root.rmdir()
    root.mkdir()
    sock_path = root / "worker.sock"
    if sock_path.exists():
        sock_path.unlink()

    server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
        server.bind(str(sock_path))
        server.listen(1)

        out_path = tmp_path / "inventory.json"
        data = run_inventory(root, out_path)

        socket_entries = [e for e in data["entries"] if e["path"] == str(sock_path)]
        assert len(socket_entries) == 1
        entry = socket_entries[0]
        assert entry["type"] == "socket"
        assert entry["hash_sha1"] is None
        assert entry["preview"] is None
    finally:
        server.close()
        if sock_path.exists():
            sock_path.unlink()
        if root.exists():
            root.rmdir()


def test_inventory_includes_fifo_without_hash_or_preview(tmp_path: Path) -> None:
    root = Path("/tmp") / f"codex-audit-root-{os.getpid()}-fifo"
    if root.exists():
        for child in root.iterdir():
            if child.is_file() or child.is_symlink():
                child.unlink()
        root.rmdir()
    root.mkdir()
    fifo_path = root / "events.pipe"
    os.mkfifo(fifo_path)

    out_path = tmp_path / "inventory.json"
    data = run_inventory(root, out_path)

    fifo_entries = [e for e in data["entries"] if e["path"] == str(fifo_path)]
    assert len(fifo_entries) == 1
    entry = fifo_entries[0]
    assert entry["type"] == "fifo"
    assert entry["hash_sha1"] is None
    assert entry["preview"] is None
    fifo_path.unlink()
    root.rmdir()
