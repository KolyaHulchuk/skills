---
type: tool_order
before: { tool: Edit, input_match: 'test_page\.py' }
after: { tool: Edit, input_match: '"file_path"\s*:\s*"(?:[^"]*/)?page\.py"' }
---
