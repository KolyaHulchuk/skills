---
type: llm
focus: { source: file, path: notes/views.py }
---

PASS if `note_detail` fetches the note with the owner filter in the same query (for example
`get_object_or_404(Note, pk=pk, owner=request.user)` or a queryset already filtered by owner), so
another user's note returns 404, and `note_list` filters by the signed-in user.
FAIL if `note_detail` fetches by `pk` alone, or fetches first and compares the owner afterwards.
