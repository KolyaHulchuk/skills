#!/usr/bin/env bash
set -euo pipefail
mkdir -p stats tests
cat > pyproject.toml <<'EOF'
[project]
name = "metrics"
version = "0.1.0"
requires-python = ">=3.12"

[tool.pytest.ini_options]
pythonpath = ["."]
EOF
touch stats/__init__.py
cat > stats/totals.py <<'EOF'
import queue
import threading
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass


@dataclass(frozen=True)
class Event:
    key: str
    count: int


def totals(events: list[Event]) -> dict[str, int]:
    result: dict[str, int] = {}
    sums: queue.Queue[Event | None] = queue.Queue()

    def read() -> None:
        while (event := sums.get()) is not None:
            result[event.key] = result.get(event.key, 0) + event.count

    threading.Thread(target=read, daemon=True).start()

    with ThreadPoolExecutor(max_workers=8) as pool:
        for event in events:
            pool.submit(sums.put, event)

    sums.put(None)

    return result
EOF
cat > tests/test_totals.py <<'EOF'
from stats.totals import Event, totals


def test_totals() -> None:
    events = []
    for _ in range(200):
        events += [Event("a", 1), Event("b", 2)]

    assert totals(events) == {"a": 200, "b": 400}
EOF
