#!/usr/bin/env bash
set -euo pipefail
mkdir -p search tests
cat > pyproject.toml <<'EOF'
[project]
name = "search"
version = "0.1.0"
requires-python = ">=3.12"

[tool.pytest.ini_options]
pythonpath = ["."]
EOF
touch search/__init__.py
cat > search/page.py <<'EOF'
def page(items: list[str], number: int, size: int) -> list[str]:
    start = (number - 1) * size
    if start >= len(items):
        return []

    end = start + size
    if end >= len(items):
        end = len(items) - 1

    return items[start:end]
EOF
cat > tests/test_page.py <<'EOF'
from search.page import page


def test_first_page() -> None:
    items = ["a", "b", "c", "d", "e"]

    assert page(items, 1, 2) == ["a", "b"]
EOF
