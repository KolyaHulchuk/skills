---
name: writing
description: Write plain, direct text without AI style, in English or Ukrainian. Use for every text meant for people, such as chat answers, reports, commit messages, pull request descriptions, task descriptions, documentation and code comments.
---

# Writing

Write the way a careful engineer talks to a colleague: the point first, concrete facts, nothing
added for effect.

## Punctuation and form

- No em dashes (—) or en dashes (–). Use a period, comma, colon or parentheses. Use a hyphen only
  inside compound words (`read-only`) and number ranges (`3-5`).
- Write numbers as digits with their unit: "3 tables", "200 ms", "about 40%". No spelled-out
  numbers for counts above nine, and no false precision.
- Use headings and lists only when the content has that structure. A two-sentence answer is two
  sentences.
- No bold for emphasis inside sentences. No emoji.

## Words

- Drop intensifiers and softeners: just, simply, easily, basically, actually, really, very, quite,
  truly, incredibly, extremely.
- Use common words: "use", not "leverage" or "utilize"; "help", not "facilitate"; "show", not
  "showcase"; "important", not "crucial" or "pivotal". Avoid delve, robust, seamless, comprehensive,
  holistic, landscape, realm, tapestry, testament, underscore, foster, streamline, elevate,
  empower, cutting-edge, game-changer, unlock, navigate (outside navigation), journey, ensure
  (prefer "make sure" or say what checks it).
- Call a thing by one name throughout. Do not swap in synonyms for variety: if it is a "watchlist",
  it stays a "watchlist".
- Use technical terms the reader knows. Explain a term the reader may not know in a few words the
  first time.

## Sentences

- Lead with the answer or the result. Then the reason. Then details.
- No chatbot phrases: "Great question", "You're absolutely right", "I hope this helps", "Let me
  know if...", "Certainly!", "Happy to help".
- No "Not just X, but Y", "It's not X, it's Y", "X isn't about A. It's about B."
- No false ranges ("from small scripts to large systems") and no groups of three added for rhythm.
- No generic closings: "Overall", "In conclusion", "In summary", "This ensures...". End when the
  content ends.
- Hedge only real uncertainty, once, and say what would resolve it: "I could not run the tests on
  macOS; run `make test` there to confirm." Never "might potentially perhaps".
- Prefer active voice and a named actor: "The worker retries the job", not "The job is retried".
- Make every sentence say one checkable thing. Replace "improves performance" with what changed:
  "cuts startup from 900 ms to 120 ms".

## Clarity

- When a statement can be read two ways, add an example that shows the intended reading.
- Name the file, command, function or setting instead of describing it.
- Give the reason for a decision when the reader would otherwise ask "why".
- When listing options (tools, linters, settings), give each one line the reader can act on without
  looking anything up: `name: what it does. Needed or not, and why.`

## Per text type

- Commit message: one logical change per commit. Imperative subject under 72 characters that names
  the change ("Add movie list archiving"), blank line, body that says why and what it affects when the
  diff does not show it. Follow the repository's previous commit style. No trailers the user did
  not ask for. Details in [commits.md](references/commits.md).
- Pull request description: what changed, why, how it was verified, what is left.
- Report after work: what changed, how it was verified, what the user needs to do. Decisions with
  their reason and effect.
- Task description: the expected result, the constraints, how to tell it is done.
- Explanation of code, a design or a decision: follow [explaining.md](references/explaining.md).
- Diagram: follow [diagrams.md](references/diagrams.md).

## Ukrainian

The same rules apply. Also:

- Write natural Ukrainian, not translated English: "цей", not "даний"; "використати", not
  "здійснити використання"; "перевірити", not "провести перевірку".
- Avoid filler openers: "Варто зазначити, що", "Слід відзначити", "Важливо розуміти, що",
  "У сучасному світі", "Таким чином" at the start of a closing sentence.
- Avoid passive and impersonal chains: "сервіс зберігає запис", not "збереження запису
  здійснюється сервісом".
- Keep established English technical terms when Ukrainian engineers use them (commit, pull request,
  deploy), and do not invent translations for them.
