#!/usr/bin/env bash
set -euo pipefail
mkdir -p shop
cat > pyproject.toml <<'EOF'
[project]
name = "shop"
version = "0.1.0"
requires-python = ">=3.12"
EOF
touch shop/__init__.py
cat > shop/customer.py <<'EOF'
from dataclasses import dataclass
from enum import StrEnum


class Tier(StrEnum):
    STANDARD = "standard"
    GOLD = "gold"


@dataclass(frozen=True)
class Customer:
    id: int
    name: str
    tier: Tier


class CustomerNotFound(Exception):
    pass


class Store:
    def __init__(self) -> None:
        self._by_id = {
            7: Customer(id=7, name="Globex", tier=Tier.GOLD),
            42: Customer(id=42, name="Acme", tier=Tier.STANDARD),
            99: Customer(id=99, name="Initech", tier=Tier.STANDARD),
        }

    def get(self, customer_id: int) -> Customer:
        try:
            return self._by_id[customer_id]
        except KeyError as err:
            raise CustomerNotFound(f"get customer {customer_id}") from err
EOF
cat > shop/order.py <<'EOF'
from dataclasses import dataclass


@dataclass(frozen=True)
class Order:
    customer_id: int
    subtotal_cents: int
EOF
cat > shop/shipping.py <<'EOF'
from shop.customer import Customer, Tier
from shop.order import Order

STANDARD_CENTS = 799
FREE_OVER_CENTS = 10_000
GOLD_FREE_OVER_CENTS = 5_000


def cost_cents(customer: Customer, order: Order) -> int:
    if customer.tier == Tier.GOLD and order.subtotal_cents >= GOLD_FREE_OVER_CENTS:
        return 0

    if order.subtotal_cents >= FREE_OVER_CENTS:
        return 0

    return STANDARD_CENTS
EOF
