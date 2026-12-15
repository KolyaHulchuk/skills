# Examples

Each pair shows a defect and its fix. Apply the same idea elsewhere.

## Known answers get a list, not free text

Bad: a "Country" text field with the placeholder "USA, UK, Ukraine". Users type "USA", "U.S." and
"United States" for the same thing.

Good: a searchable list of countries, so every movie stores the same value for one country.

## Every number has bounds the user sees first

Bad: a rating field that accepts `999` and says "From 1 to 10" only after submit.

Good: the hint says "From 1 to 10" before typing, the field drops letters as they are typed, and
validation rejects 11 with "Use a score from 1 to 10.". All three read the same limit.

## Validate when the user leaves the field

Bad: errors appear all at once after submit, or on the first keystroke of a field the user has not
finished.

Good: a field is checked when the user leaves it; once it shows an error, the error clears as soon
as the value is valid. Submit focuses the first invalid field.

## A failed save keeps the input

Bad: the sign-up request fails and the form resets, so the user types everything again.

Good: the form keeps the values, shows "Could not create the account. Check your connection and
try again." above the button, and the button sends the same values again.

## Whole-screen changes land at once

Bad: switching to the dark theme turns the page dark while buttons fade at their own hover speed.
For a moment the screen mixes both themes.

Good: element transitions pause for the swap and the whole screen crossfades over 200 ms, or
switches at once under reduced motion.

## Typed input is read the way it is typed

Bad: an amount field turns "10," into "10." on the comma key, so "10,000" saves as 10.

Good: the field keeps the text as typed and parses it when the value is checked. Tests type key by
key, as the user does.

## One way in for one action

Bad: today's entry opens from a link above the grid, other days from the grid. The user learns 2
paths and wonders whether they differ.

Good: every day, today included, opens from its grid cell.

## Change a value where it is shown

Bad: the target progress sits on the card, but changing the target lives in a menu in the page
header.

Good: the target on the card has its own edit button next to it.

## Status speaks only when something happens

Bad: "All changes saved" permanently in the header.

Good: the header says "Saving..." while a save runs and "Offline" without a network, and is empty
otherwise. A failure shows next to the change it belongs to.

## A fast save changes the screen once

Bad: choosing an option greys out the group and shows "Saving..." for the 15 ms the request takes.
The user sees a flicker on every click.

Good: the option is checked at once and nothing else changes. "Saving..." appears only if the
request still runs after 300 ms.

## Icon buttons say what they do

Bad: a "+" button with no accessible name that opens a menu of lists.

Good: a plus icon with the accessible name "Add Dune to a list".

## Seen data shows without a flash

Bad: switching between two tabs shows a skeleton each time.

Good: both lists are cached, so switching back is instant and refreshes in the background.
