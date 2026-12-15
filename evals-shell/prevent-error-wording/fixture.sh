#!/usr/bin/env bash
set -euo pipefail
mkdir -p app tests
cat > pyproject.toml <<'EOF'
[project]
name = "app"
version = "0.1.0"
requires-python = ">=3.12"

[tool.pytest.ini_options]
pythonpath = ["."]
EOF
cat > Makefile <<'EOF'
.PHONY: check
check:
	ruff check .
	pytest
EOF
touch app/__init__.py
cat > app/users.py <<'EOF'
class UserNotFound(Exception):
    pass


def load(user_id: str) -> str:
    if not user_id:
        raise UserNotFound(f"failed to load user {user_id!r}")

    return user_id
EOF
cat > app/billing.py <<'EOF'
class PaymentDeclined(Exception):
    pass


def charge(invoice_id: str, cents: int) -> None:
    if cents <= 0:
        raise PaymentDeclined(f"charge invoice {invoice_id}")

    if cents > 1_000_000:
        raise PaymentDeclined(f"failed to charge invoice {invoice_id}")
EOF
cat > tests/test_billing.py <<'EOF'
import pytest

from app.billing import PaymentDeclined, charge


def test_rejects_zero_amount() -> None:
    with pytest.raises(PaymentDeclined):
        charge("inv-1", 0)
EOF
