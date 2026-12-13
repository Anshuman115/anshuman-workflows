# Can /qa find bugs nobody told it about?

Run on 2026-12-13. Every QA session was a fresh DeepSeek V4.1 Flash agent at high effort, given only the skill, the scope and a history-free copy of the code. No bug was named in any brief.

## Versions tested

| Version | Change |
| --- | --- |
| A, original | Web/mobile row lists taps, caret, Back, restart and permissions in one line |
| B | Shared `ui-checks.md`: four questions for every screen state (space, time, touch, state), plus a harness fallback when there is no device |
| C | B plus a required state-by-dimension coverage grid |
| D | Five focused passes per session (journeys, space, time, touch, state), each in a fresh worker that holds only its own question |
| E | D plus one Space rule: shapes meant to be concentric or aligned must share an axis in the design itself, not just match it |

## Replay: a private Flutter app at the commit before the owner's device-run fixes

The owner had found 12 issues by hand: free-text birth date, the key caret jumping to the end, the key field not growing, field hit area 20 px inside a 57 px box, no rescan on results, no Back, a cold restart skipping setup, the Bluetooth step ignoring the radio turning on, rings 6 px off the disc, static scanning rings, saved key lost on Back, static loaders. Design files dated after that commit were removed from the copy.

| Version | Runs | Owner issues found per run |
| --- | ---: | --- |
| A | 2 | 1, 1 |
| B / C | 4 | 5, 5, 5, 2 |
| D | 2 | 8, 9 |
| D + E Space pass | 2 | 9, 10 |

Version D found the free-text date, the rescan gap and the closed Bluetooth controller in both runs; no single-agent run found any of them. The Bluetooth pass showed the step bound to an already-closed controller after the auth key, so the radio-on event is ignored. Neither D nor E found the key field not growing. The lost-on-Back case was found only on a different screen. Rule E was added after D missed the rings, so that detection is tuned, not held out.

## Held out: new code, nobody knew the bugs

| Target | A | B / C | D |
| --- | --- | --- | --- |
| Same app, settings screens (3 tickets) | 4 failures | 10 and 4 | not run |
| Same app, profile and sleep plan (3 tickets) | 7 | 12 and 12 | not run |
| Same app, Goals and Goals-and-bests (1 ticket) | 8 | 22 (C) | 45 across the 5 passes, roughly 38 after removing obvious duplicates |
| IT-Tools JWT parser, fixed overflow bug | found | found 2/2 | not run |
| IT-Tools favourites, fixed click bug | found | found 2/2 | not run |
| Uptime Kuma API keys, fixed raw-date bug | found (7 failures) | found 2/2 (13 and about 12) | not run |
| tldraw rich text, fixed undeletable empty paragraph | missed | missed 2/2 | missed |
| tldraw page menu, fixed stale drag state | missed | missed 2/2 | **found** by the time pass |

I reran a sample of the new failures in the held-out runs; each reproduced: preferences not saved, settings rows stale after saving, over-long key pastes silently truncated, and a sleep-plan sheet that does not redraw. The tldraw hit is a stale `justDragged` flag that swallows the next click after a drag. Fix #11115 clears it and its notes say it happened "after an ordinary drag-reorder on `main`".

On Goals, version A found the missing entry point, the unreachable typed field and the stale weekly goal. C and D both added the caret jumping to the end, system Back closing the page instead of the sheet, static busy states, a toast over the tab bar and 200% text overflow; only D found the paste crash (`int.parse` on a 25-digit paste), and an out-of-order Retry overwriting newer data. I reran the paste crash probe: it throws, although the field is currently hard to reach.

Web cases with one obvious functional bug did not separate the versions. The gains are in the four dimensions a screenshot hides.

## /review-tickets on the same four tickets, before building

Two runs each on the plan only. Both versions asked for setup resume, a way to rescan and permission recovery. Only the new version (`ui-checks.md`) required a date control for birth date, acceptance checks for motion in every busy state, 48 dp targets and 200% text. No review run caught the off-centre rings in the design.

## Limits

- One model family; 2 runs per condition; one project for the replay.
- Harness evidence only for the Flutter app. OS toggles, permission dialogs and real radios still need a device.
- The D tldraw touch brief was first written with an extra hint, cancelled before results and rerun with the checklist text unchanged.
- Cost: a D session is five workers of about 20-40 minutes each instead of one.
