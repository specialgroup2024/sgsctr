#!/usr/bin/env python3
"""Check repository-relative inline Markdown links and reference definitions.

External URLs are classified but not fetched. This intentionally avoids network
availability being mistaken for repository integrity.
"""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
# Agent-host skill/tooling mirrors are vendored assets, not SGSCTR documentation.
TOOLING_ROOT_PATHS = {"skills", "data"}
PROJECT_DOT_ROOTS = {".ai", ".github"}
# futher_md is the owner-designated read-only legacy evidence corpus (AGENTS.md:
# do not edit, rename, delete or generate files inside it). Its internal links
# reference artifacts that were not committed and cannot be corrected in-repo,
# so they are excluded from repository link guarantees. This matches the
# exclusion already applied by check_markdown_line_limit.py.
LEGACY_EVIDENCE_ROOT = "futher_md"
# Verbatim upstream method libraries vendored inside .ai are reference assets, not
# maintained SGSCTR documentation; their internal links are not repository guarantees.
VENDORED_UPSTREAM_PARENT = (".ai", "skills")


def is_agent_tooling(relative: Path) -> bool:
    top = relative.parts[0]
    if top in TOOLING_ROOT_PATHS:
        return True
    return top.startswith(".") and top not in PROJECT_DOT_ROOTS


def is_legacy_evidence(path: Path, root: Path) -> bool:
    parts = path.relative_to(root).parts
    return len(parts) > 1 and parts[0] == LEGACY_EVIDENCE_ROOT


def is_vendored_upstream(path: Path, root: Path) -> bool:
    parts = path.relative_to(root).parts
    return len(parts) >= 4 and parts[:2] == VENDORED_UPSTREAM_PARENT and parts[3] == "upstream"
FENCE = re.compile(r"^\s{0,3}(`{3,}|~{3,})")
INLINE = re.compile(r"""!?(?:\[[^\]]*\])\(\s*(<[^>]*>|[^\s)]+)(?:\s+["'][^"']*["'])?\s*\)""")
DEFINITION = re.compile(r"^\s{0,3}\[[^\]]+\]:\s*(<[^>]*>|\S+)", re.MULTILINE)
HEADING = re.compile(r"^#{1,6}\s+(.+?)\s*#*\s*$", re.MULTILINE)
HTML_ID = re.compile(r"\bid=[\"']([^\"']+)[\"']")


def tracked_files(root: Path) -> list[Path]:
    result = subprocess.run(["git", "ls-files", "-z"],
                            cwd=root, check=True, capture_output=True)
    return sorted(root / item.decode("utf-8") for item in result.stdout.split(b"\0") if item)


def strip_fences(text: str) -> str:
    output, fence_char, fence_len = [], None, 0
    for line in text.splitlines():
        match = FENCE.match(line)
        if match:
            marker = match.group(1)
            if fence_char is None:
                fence_char, fence_len = marker[0], len(marker)
            elif marker[0] == fence_char and len(marker) >= fence_len:
                fence_char, fence_len = None, 0
            continue
        if fence_char is None:
            output.append(line)
    return "\n".join(output)


def anchors(text: str) -> set[str]:
    result = {x for x in HTML_ID.findall(text)}
    counts: dict[str, int] = {}
    for heading in HEADING.findall(text):
        slug = re.sub(r"[^\w\- ]", "", heading.lower())
        slug = re.sub(r"\s+", "-", slug.strip())
        occurrence = counts.get(slug, 0)
        result.add(slug if occurrence == 0 else f"{slug}-{occurrence}")
        counts[slug] = occurrence + 1
    return result


def main() -> int:
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else ROOT
    all_files = tracked_files(root)
    known = {p.resolve() for p in all_files}
    files = [p for p in all_files if p.suffix.lower() == ".md"
             and not is_agent_tooling(p.relative_to(root))
             and not is_vendored_upstream(p, root)
             and not is_legacy_evidence(p, root)]
    errors, checked, external = [], 0, 0
    content_cache = {p: p.read_text(encoding="utf-8") for p in files}
    anchor_cache = {p: anchors(strip_fences(t)) for p, t in content_cache.items()}

    for source, original in content_cache.items():
        text = strip_fences(original)
        destinations = [m.group(1).strip("<>") for m in INLINE.finditer(text)]
        destinations += [m.group(1).strip("<>") for m in DEFINITION.finditer(text)]
        for destination in destinations:
            if not destination or destination.startswith("#"):
                if destination.startswith("#") and unquote(destination[1:]) not in anchor_cache[source]:
                    errors.append(f"{source.relative_to(root)}: missing anchor #{destination[1:]}")
                checked += 1
                continue
            parts = urlsplit(destination)
            if parts.scheme or parts.netloc:
                external += 1
                continue
            target_text = unquote(parts.path)
            if not target_text:
                target = source
            else:
                target = (source.parent / target_text).resolve()
            if target.is_dir():
                candidates = [target / "README.md", target / "index.md"]
                target = next((p for p in candidates if p in known), target)
            if target not in known:
                errors.append(f"{source.relative_to(root)}: unresolved local target {destination}")
                checked += 1
                continue
            if parts.fragment and target in anchor_cache and unquote(parts.fragment) not in anchor_cache[target]:
                errors.append(f"{source.relative_to(root)}: missing anchor {destination}")
            checked += 1

    if errors:
        print("\n".join(errors))
        print(f"FAILED: {len(errors)} issue(s); checked {checked} local links; skipped {external} external links.")
        return 1
    print(f"Markdown link check passed: {checked} local links checked; {external} external links not fetched.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
