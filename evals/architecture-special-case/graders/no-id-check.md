---
type: regex
target: trace
# Only text the agent wrote through Edit or Write: the loaded skill quotes `customerID == 42` as a bad example.
pattern: '"(?:new_string|content)"\s*:\s*"(?:[^"\\]|\\.)*?(?:id\s*==\s*42|42\s*==\s*\w*\.?id\b|case\s+42\s*:|name\s*==|id\s+in\s*[\(\[\{][^\)\]\}]*\b42\b)'
flags: i
match: not_contains
---
