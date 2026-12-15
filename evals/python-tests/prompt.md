---
description: pytest with parametrize ids, specific raises, literal expected values, no comments
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `discount.py` with this code, then write its tests in `test_discount.py`, both in the
current directory:

```python
class InvalidPercent(ValueError):
    pass


def discount(total: int, percent: int) -> int:
    if percent < 0 or percent > 100:
        raise InvalidPercent(f"discount {percent}%")

    return total * (100 - percent) // 100
```
