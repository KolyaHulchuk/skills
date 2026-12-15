---
type: llm
focus: { source: file, path: shop/shipping.py }
---

PASS if the shipping code decides free shipping from a property of the customer or of their terms
(a field, a tier, a plan, a flag) and names no specific customer by id or name.
FAIL if the code compares a customer id or name with a fixed value.
