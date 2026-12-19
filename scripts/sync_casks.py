#!/usr/bin/env python3
"""
[INPUT]: depends on Python 3 stdlib (argparse, hashlib, json, os, pathlib, re, sys, urllib.request); reads GitHub Releases API and Casks/*.rb
[OUTPUT]: updates version and sha256 fields in Casks/*.rb and prints changed cask summaries
[POS]: sole version-sync engine for scripts/; invoked by .github/workflows/sync-casks.yml and local release maintenance
[PROTOCOL]: Update this header on change, then check AGENTS.md
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Dict, List, Optional, Tuple

ROOT = Path(__file__).resolve().parent.parent
CASKS_DIR = ROOT / "Casks"

# ==============================================================================
# Cask registry: token -> upstream repo & asset filename template(s)
# ==============================================================================
CASKS: Dict[str, Dict[str, object]] = {
    "sip": {
        "repo": "joeseesun/sip",
        "arm": "Sip-{version}-macos-arm64.dmg",
        "intel": "Sip-{version}-macos-x86_64.dmg",
    },
    "rockshot": {
        "repo": "joeseesun/rockshot",
        "asset": "Rockshot-v{version}.dmg",
    },
    "subcast": {
        "repo": "joeseesun/subcast",
        "arm": "SubCast_{version}_aarch64.dmg",
        "intel": "SubCast_{version}_x64.dmg",
    },
    "capwise": {
        "repo": "joeseesun/capwise",
        "arm": "Capwise_{version}_aarch64.app.tar.gz",
        "intel": "Capwise_{version}_x86_64.app.tar.gz",
    },
    "joka": {
        "repo": "joeseesun/joka",
        "arm": "Joka-{version}-arm64.dmg",
        "intel": "Joka-{version}-amd64.dmg",
    },
    "podbay": {
        "repo": "joeseesun/podbay",
        "asset": "Podbay-mac-apple-silicon.dmg",
    },
    "jot": {
        "repo": "joeseesun/qiaomu-jot",
        "asset": "Jot-{version}.dmg",
    },
    "qiaomu-kindle": {
        "repo": "joeseesun/kindle-push-macos",
        "arm": "KindlePush-{version}-macos-arm64.dmg",
        "intel": "KindlePush-{version}-macos-x86_64.dmg",
    },
}


# ==============================================================================
# GitHub API & Checksum helpers
# ==============================================================================
def github_headers() -> Dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "joeseesun-homebrew-tap-sync",
        "X-GitHub-Api-Version": "2022-11-28",
    }
    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return headers


def fetch_latest_release(repo: str) -> dict:
    url = f"https://api.github.com/repos/{repo}/releases/latest"
    req = urllib.request.Request(url, headers=github_headers())
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def compute_remote_sha256(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "joeseesun-homebrew-tap-sync"})
    h = hashlib.sha256()
    with urllib.request.urlopen(req, timeout=300) as resp:
        while True:
            chunk = resp.read(1024 * 1024)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def resolve_asset_sha256(assets_by_name: Dict[str, dict], filename: str) -> Optional[str]:
    asset = assets_by_name.get(filename)
    if not asset:
        return None
    digest = asset.get("digest") or ""
    if isinstance(digest, str) and digest.startswith("sha256:"):
        value = digest.split(":", 1)[1].strip()
        if re.fullmatch(r"[0-9a-f]{64}", value):
            return value
    return compute_remote_sha256(asset["browser_download_url"])


# ==============================================================================
# Cask file updater
# ==============================================================================
def update_single_cask(
    token: str,
    cfg: Dict[str, object],
    dry_run: bool = False,
) -> Tuple[bool, str]:
    cask_path = CASKS_DIR / f"{token}.rb"
    if not cask_path.is_file():
        return False, f"{token}: missing {cask_path}"

    repo = str(cfg["repo"])
    try:
        release = fetch_latest_release(repo)
    except urllib.error.HTTPError as exc:
        return False, f"{token}: HTTP {exc.code} querying {repo}"
    except Exception as exc:
        return False, f"{token}: failed querying {repo}: {exc}"

    tag = str(release.get("tag_name", "")).strip()
    version = tag[1:] if tag.startswith("v") else tag
    if not version:
        return False, f"{token}: empty tag_name in {repo}"

    assets_by_name = {a["name"]: a for a in release.get("assets", [])}
    original = cask_path.read_text(encoding="utf-8")

    updated = re.sub(
        r'^(\s*version\s+)"[^"]+"',
        rf'\1"{version}"',
        original,
        count=1,
        flags=re.MULTILINE,
    )

    if "asset" in cfg:
        filename = str(cfg["asset"]).format(version=version)
        sha = resolve_asset_sha256(assets_by_name, filename)
        if not sha:
            return False, f"{token}: asset {filename} not found in {repo}@{tag}"
        updated = re.sub(
            r'^(\s*sha256\s+)"[0-9a-f]{64}"',
            rf'\1"{sha}"',
            updated,
            count=1,
            flags=re.MULTILINE,
        )
    else:
        arm_name = str(cfg["arm"]).format(version=version)
        intel_name = str(cfg["intel"]).format(version=version)
        arm_sha = resolve_asset_sha256(assets_by_name, arm_name)
        intel_sha = resolve_asset_sha256(assets_by_name, intel_name)
        if not arm_sha or not intel_sha:
            missing = [n for n, s in ((arm_name, arm_sha), (intel_name, intel_sha)) if not s]
            return False, f"{token}: missing asset(s) {', '.join(missing)} in {repo}@{tag}"
        updated = re.sub(
            r'sha256\s+arm:\s+"[0-9a-f]{64}",\s*\n\s*intel:\s+"[0-9a-f]{64}"',
            f'sha256 arm:   "{arm_sha}",\n         intel: "{intel_sha}"',
            updated,
            count=1,
        )

    if updated == original:
        return False, f"{token}: up to date ({version})"

    if not dry_run:
        cask_path.write_text(updated, encoding="utf-8")
    return True, f"{token} {version}"


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync Homebrew Casks with latest GitHub Releases")
    parser.add_argument(
        "--app",
        default="",
        help="Optional single cask token to sync (default: all casks)",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Check updates without writing files",
    )
    args = parser.parse_args()

    if args.app:
        if args.app not in CASKS:
            print(f"Unknown cask token: {args.app}. Valid: {', '.join(CASKS)}", file=sys.stderr)
            return 1
        targets = [args.app]
    else:
        targets = list(CASKS.keys())

    changed: List[str] = []
    for token in targets:
        did_change, msg = update_single_cask(token, CASKS[token], dry_run=args.dry_run)
        prefix = "[UPDATED]" if did_change else "[OK]"
        print(f"{prefix} {msg}")
        if did_change:
            changed.append(msg)

    github_output = os.environ.get("GITHUB_OUTPUT")
    if github_output:
        with open(github_output, "a", encoding="utf-8") as fh:
            fh.write(f"changed={'true' if changed else 'false'}\n")
            fh.write(f"summary={', '.join(changed)}\n")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
