# UI checks

A screenshot or still design proves one frame. Users also meet where things sit, what changes over time, how controls answer the finger or keyboard, and what happens between screens. First list every state in scope: each design frame, each state the screen's store or controller can hold, and each transition between them. Then ask four questions of each state.

| Dimension | Question | How to check |
| --- | --- | --- |
| Space | Do positions and sizes match the design's measurements, and does the layout survive the smallest supported screen and 200% text? | Read measurements from the design export or inspector. Compare rendered bounds of the matching elements at the design's frame size (±1 px). Shapes meant to be concentric, centred or aligned must share that axis within 1 px, in the build and in the design itself: a design that misses its own alignment is a design defect to report, not a reference to match. Shrink width, enlarge text; clipping, overlap or overflow fails. |
| Time | What should visibly change while the user waits or after an action, and does it? | Sample the busy state over about a second. Something must keep moving or updating; an indicator that stays still is a failure, whatever its shape. It stops on success, failure and cancel. A still frame cannot show motion: infer it from the element (spinner, ripple, progress) and the copy ("Saving…"). Check reduced-motion settings still show progress. |
| Touch | Does each control respond across its whole visible area, and does each field edit like the platform's own field? | Run the platform's accessibility audit for target size, labels and contrast in light and dark. Tap or click the corners of each drawn control. For each field: type, paste, move the caret mid-text, insert and delete, use the keyboard only; check text, caret and selection after each. Long values wrap or scroll as designed. Each value uses the control the platform expects for its kind (date, time, choice, number). |
| State | Can the user go back, leave and return, interrupt, survive outside changes and recover from wrong results? | Use system and on-screen Back on every step; input kept. Interrupt each multi-step action midway (Escape, Back, cancel, a second tap, switching away) and check nothing lingers or half-applies. Restart the app over the same storage at every step: it resumes where the user left, nothing is marked complete early. While on each screen change every outside source it reads (network, permission, radio, account, another tab or device) and come back from background, also during an action. Results: empty, one, many, and present-but-wrong with a way to refresh or change the choice. |

## Tools by stack

Prefer the project's existing test harness; add a maintained tool only when none covers the check.

| Stack | Space and Touch | Time | State |
| --- | --- | --- | --- |
| Flutter | `tester.getRect`, `tester.view.physicalSize`, `TextScaler.linear(2)`; `meetsGuideline(androidTapTargetGuideline)`, `iOSTapTargetGuideline`, `labeledTapTargetGuideline`, `textContrastGuideline`; `tester.tapAt`; `tester.testTextInput.updateEditingValue` | pump in 100 ms steps; `tester.hasRunningAnimations`; `AnimationSheetBuilder` | `tester.binding.handlePopRoute()`; rebuild over the same storage; `AppLifecycleState` through the test double; on a device, [Patrol](https://pub.dev/packages/patrol) `$.platform.mobile` toggles Wi-Fi, Bluetooth, permissions, home and reopen |
| Web | Playwright `locator.boundingBox()`, viewport and zoom; [axe-core](https://github.com/dequelabs/axe-core) incl. `target-size`; keyboard-only runs | Playwright `page.clock`, screenshots over time, `reducedMotion` emulation | reload, back/forward, `context.setOffline()`, second page in the same context |
| Android native | Espresso with `AccessibilityChecks.enable()` | Espresso idling and screenshots over time | `ActivityScenario.recreate()`; `adb shell svc wifi disable` |
| iOS native | XCUITest `performAccessibilityAudit()` | screenshots over time | terminate and relaunch the app; Settings changes on a device |

Cover the grid before going deep on any one finding. Report it as one row per state and one column per dimension; each cell holds PASS, FAIL or N/A with the probe name, the measured value or the reason. An empty cell is untested, never a pass. A pixel-difference percentage is not a Space check: it hides a shape drawn a few pixels off; measure positions. Each failure names the probe test that reproduces it. A harness proves the app's own logic. OS toggles, permission dialogs, real radios, haptics and frame rate need a device: the owner, or a device tool on an approved test device.

Fix a confirmed failure in the shared component or service that owns it, with one test there, not in every screen.
