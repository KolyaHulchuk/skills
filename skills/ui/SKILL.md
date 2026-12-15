---
name: ui
description: Design, build and verify user interfaces that a new user understands without effort, from the user's task to the finished screen, with any framework. Use when adding or changing anything users see, including screens, components, forms, dialogs, copy, motion, and loading, empty and error states.
---

# UI

A screen is done when a new user finishes the task on it without thinking about the interface.
Passing tests and matching the design is not enough: prove it by using the screen yourself.

## Start from the user's task

- Before building, write the journey in 3-6 steps: who arrives, what they want, what they do most
  often and what they see after each step. Design for that journey, not for the data model.
- The most frequent action is the most visible control and takes one step. Rare actions (rename,
  archive, delete) go one level deeper, in a menu or a dialog.
- Each screen has one primary action. When two things compete for attention, one of them is wrong.
- Remove a control, field or line of text unless the user needs it for the task.

## Structure and look

- Group by meaning: things that belong together sit together and look related. Separate groups
  with space before lines or boxes. Align to a grid so the eye follows one edge.
- Show hierarchy with size, weight and color: one heading level per section, values larger than
  their labels, secondary text muted.
- Take colors, type, radii, spacing and shadows from the project's design tokens and shared
  components. A one-off value is a defect even when it looks right on your screen.
- Every interactive element looks interactive and reacts to hover, press and keyboard focus.
- Motion explains a change (something opens, moves or appears), eases out over 150-250 ms and
  stops under `prefers-reduced-motion`.
- A change that restyles the whole screen (theme, density, language) lands for every element in
  the same frame, or as one crossfade of the whole screen.
- The layout holds from 320 px to 1920 px, in every theme: no horizontal scroll, no truncated
  values, no stretched lines of text.

## Behavior

- One action has one way in, and it works the same for every item.
- Change a value where it is shown: a value on a card is edited from that card.
- Prevent errors before reporting them: offer a list when the answers are known, bound every
  number, drop characters a field can never accept, pick defaults that suit most users.
- Show the rule before the error: the hint under the field says what is accepted. Validate a field
  when the user leaves it and on submit, then on each change until it is valid. Show the error
  under the field, linked to it, and move focus to the first invalid field.
- Show the state of every change: pending, failed (what was not saved, and a way to retry), done.
  Keep the user's input on failure. Show no status when nothing is happening.
- A control shows the user's choice at once. Prevent duplicate requests in the data layer, and
  disable a control only for a reason that lasts, such as an empty required field.
- Show a pending state only once a wait is noticeable (about 300 ms), then keep it long enough to
  read (about 500 ms). A fast save shows only its result.
- Data the user has already seen shows again at once, without a spinner or layout shift. A first
  load shows a skeleton of the real layout only when the wait is noticeable.
- Every empty state says what will appear there and offers the action that fills it.

## Words

- Write copy by the `writing` skill. Name the object and the result: "Add Dune to watchlist", not
  "Submit" or "+".
- One thing keeps one name everywhere: menu, dialog title, button and docs.
- A placeholder shows one example of the expected value, never the label or a list of options.

## Accessibility

Meet WCAG 2.2 AA:

- Use the element that matches the role (`button`, `a`, `label` with its field). A custom control
  follows its full ARIA Authoring Practices pattern (combobox, dialog, tabs).
- Every control has an accessible name that says what it does and to what, icon-only buttons too.
- Everything works with the keyboard alone, in visual order, with a visible focus indicator that
  nothing covers.
- Fields carry `autocomplete` for personal data, so browsers and password managers fill them.
- Targets are at least 24 by 24 px, and 44 px for the main controls on touch screens. Text has
  4.5:1 contrast (3:1 for large text and control borders) in every theme.

## Building it

- Keep components thin: rules, limits and labels live in the domain code with unit tests.
  Components wire them to the screen.
- Keep every limit in one place and use it for the hint, the input filter, the validation and the
  error, so they never disagree.
- Test what the user sees: find elements by role and accessible name, and assert visible results.
- When the project has a design, read the screen you change before writing code. Depart from it
  only when using the screen shows friction the design causes, and report the departure.

## Verify

Follow [verification.md](references/verification.md) before handing off.
[examples.md](references/examples.md) shows common defects next to their fixes.
