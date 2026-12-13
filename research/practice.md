# Practice: lean design QA and test practice — evidence file

Research only. No code edits, no commits. Written 2026-12-13.

Question: are a per-ticket planning gate, an independent ticket review (`/review-tickets`), an independent QA pass (`/qa`), and extra interaction rules over-engineering compared with Matt Pocock's lean agent skills — given a Flutter app whose tests passed while showing a static loader, a stale "Bluetooth ON" tap, and a wrong hit target? (The three failures are user-reported; I did not have the app or its test suite.)

Labels used below:

- **FACT** — verified sentence or code from a primary source (vendor docs, source code, issue thread, author's own repo).
- **REPORT** — a shipped team's or practitioner's stated experience, not a controlled study.
- **INFERENCE** — my synthesis from the cited facts.

Counts for this file: **18 distinct searches**, **41 full sources read** (plus 6 issue/PR threads seen only as search snippets), **7 GitHub issues/PRs read in full**, **5 code examples**. Source log at the end.

---

## 1. Bottom line

**INFERENCE, high confidence on the descriptive parts, medium on the prescription:**

1. Matt Pocock's set does **not** contain a standalone QA skill. It was deliberately deleted. The changelog says `qa` was absorbed by `/triage` and `/to-tickets`, alongside three other retired skills, "each already absorbed by a skill that does the job better." That is direct evidence against treating "independent /qa" as a required stage in a lean flow, but it is also evidence that QA work was not dropped — it was moved into triage (turning raw reports into agent-ready issues) and tickets (acceptance criteria).
2. The same set gates ceremony on scope: spec plus tickets only when the build spans more than one session; otherwise implement in the same context window. Planning is not free, and the author says so.
3. The quality engine is TDD at **pre-agreed seams** plus a two-axis review (Standards + Spec), and the review explicitly skips anything tooling already enforces. The lean move is not "no checks"; it is "one deterministic check per real risk, at the cheapest layer that can observe it."
4. The engineering literature agrees on direction: confidence rises as tests get closer to real use, but cost, maintenance and flakiness rise too. Google's default is 70/20/10 unit/integration/E2E; Kent C. Dodds argues integration is the best confidence-per-cost layer and that coverage past ~70% has diminishing returns; DHH argues the test layer should follow where the design risk lives, not a universal pyramid.
5. Motion is the clearest case where extra assertions are ceremony. Apple and WCAG ask for purposeful, optional, cancellable motion. Chromatic deliberately **pauses** animation before snapshots, and Cybozu's frontend team states flatly that frame tests are brittle, hard to maintain, and test the wrong thing. The cheap checks are: final state reached, reduced-motion path exists, no jank in a trace.
6. External states (Bluetooth, permissions, native dialogs) cannot be proven in Flutter widget tests because the host code is absent. Flutter's own docs say to wrap the plugin and fake your own API. Real flutter_blue_plus issues show the exact failure class the user hit: the adapter state stream goes stale or the cached state disagrees with the platform. The cheap check is a fake adapter plus explicit transition tests, plus one real-device smoke test — not a second full UI suite.
7. Independent verification has a real, narrow justification: correlated blind spots. If the same agent writes the implementation and the tests, "the same misreading or omission can appear in both" (Martin Fowler's harness experiment). An independent reviewer or runtime verifier catches what self-checks structurally cannot. But open-ended review has a known failure mode: a reviewer asked to find problems "will always find something," and fixing everything produces "extra abstraction layers and tests for cases that can't happen" (Claude Code docs). Independence is worth paying for only when it is scoped to a decision or a state the implementer cannot observe.
8. The cost is real and measurable. In one published experiment, a behavioral harness on a frontier model used **10.5x the tokens, ~3x the time, and ~7x the cost** with **no change in acceptance (10/10 either way)**. On a cheaper model the same harness moved 3/10 to 10/10. So ceremony should be gated on task risk and model capability, not adopted as identity.

**Recommended shape (INFERENCE):**

| Proposed rule | Verdict from the evidence | Cheapest form that keeps the value |
| --- | --- | --- |
| Per-ticket planning | Keep only when the ticket contains irreversible design or sequencing decisions. | A short plan with decisions and verification per task; skip for routine tracer bullets. |
| `/review-tickets` (independent plan review) | Justified for design-risk tickets; not for every ticket. | Read-only "attack the plan" by a different model family; findings list, not a rewrite; human approves. |
| Independent `/qa` | Replace with a **runtime verifier** aimed at states tests cannot see. | One real-device/emulator pass for adapter transitions, permissions, gestures; assert visible state, not callbacks. |
| Interaction rules | Keep as a short invariant checklist, enforced mechanically where possible. | Hit-test fatal flag, wait-for-condition helpers, fake adapter, reduced-motion check. No frame assertions. |

---

## 2. What the lean skill set actually specifies

### 2.1 The QA skill was retired, not forgotten

**FACT.** The changelog entry for the six removed skills:

> Four retired skills, each already absorbed by a skill that does the job better:
>
> - **`qa`** → **`/triage`** and **`/to-tickets`**.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/CHANGELOG.md

**FACT.** The router's own docs repeat it:

> Four skills were retired outright into the skills that absorbed them: `ubiquitous-language`, `design-an-interface`, `qa` and `request-refactor-plan`.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/docs/engineering/ask-matt.md

**INFERENCE.** A separate QA stage was not considered load-bearing. What replaced it is upstream: triage makes raw reports agent-ready; tickets carry acceptance criteria. The quality enforcement then happens in `/tdd` and `/code-review`, not in a separate QA ritual.

### 2.2 Ceremony is explicitly scope-gated

**FACT.** From the router:

> **Branch: is this a multi-session build?**
> - **Yes** → **`/to-spec`** ... then **`/to-tickets`** ...
> - **No** → **`/implement`** right here, in the same context window.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/ask-matt/SKILL.md

**FACT.** The docs page states the cost rule:

> The other is the spec-and-tickets split, which is only worth its cost when the build spans more than one session.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/docs/engineering/ask-matt.md

**FACT.** Tickets are vertical slices, sized to one context window, and deliberately avoid stale detail:

> Each slice cuts a narrow but COMPLETE path through every layer (schema, API, UI, tests): vertical, NOT a horizontal slice of one layer
>
> - Each slice is sized to fit in a single fresh context window
>
> ... avoid specific file paths or code snippets: they go stale fast.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-tickets/SKILL.md

### 2.3 TDD is seam-first, not coverage-first

**FACT.**

> **Test only at pre-agreed seams.** Before writing any test, write down the seams under test and confirm them with the user. No test is written at an unconfirmed seam. You can't test everything, so agreeing the seams up front is how testing effort lands on the critical paths and complex logic instead of every edge case.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/tdd/SKILL.md

**FACT.** The anti-pattern list includes the exact failure mode of a test that asserts the implementation's own arithmetic:

> **Tautological**: the assertion recomputes the expected value the way the code does ... so it passes by construction and can never disagree with the code.

Source: same.

### 2.4 Review is two axes, and it skips tooling

**FACT.**

> **Standards**: does the code conform to this repo's documented coding standards?
> **Spec**: does the code faithfully implement the originating issue / spec?
>
> ... Like any standard here, skip anything tooling already enforces.

Source: https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/code-review/SKILL.md

**INFERENCE.** The lean set already contains a review stage. Adding a second independent QA stage on top would need to show it catches a class the two-axis review and the tests cannot. The external-state evidence below is the strongest case for such a stage; the motion evidence is the strongest case against.

---

## 3. Minimum checks vs costly ceremony

### 3.1 The classic pyramid and its critics

**FACT — Google's default and failure modes.** Mike Wacker, Google Testing Blog:

> As a good first guess, Google often suggests a 70/20/10 split: 70% unit tests, 20% integration tests, and 10% end-to-end tests. The exact mix will be different for each team, but in general, it should retain that pyramid shape.

> **Inverted pyramid/ice cream cone**. The team relies primarily on end-to-end tests, using few integration tests and even fewer unit tests.
>
> **Hourglass**. The team starts with a lot of unit tests, then uses end-to-end tests where integration tests should be used.

> The ideal feedback loop has several properties:
> - **It's fast**...
> - **It's reliable**...
> - **It isolates failures**.

Source: https://web.archive.org/web/20150428000401/http://googletesting.blogspot.com/2015/04/just-say-no-to-more-end-to-end-tests.html

**FACT — diminishing returns.** Kent C. Dodds:

> The problem is that you get diminishing returns on your tests as the coverage increases much beyond 70% ... When you strive for 100% all the time, you find yourself spending time testing things that really don't need to be tested.

> Maintaining tests like this actually really slow you and your team down.

> Integration tests strike a great balance on the trade-offs between confidence and speed/expense.

> The more your tests resemble the way your software is used, the more confidence they can give you.

Sources: https://kentcdodds.com/blog/write-tests and https://kentcdodds.com/blog/the-testing-trophy-and-testing-classifications

**FACT — the two failure directions.** Kent defines why implementation-coupled tests are expensive:

> Tests which test implementation details:
> 1. Can break when you refactor application code. **False negatives**
> 2. May not fail when you break application code. **False positives**

> **This is called a false positive.** It means that we didn't get a test failure, but we should have!

Source: https://kentcdodds.com/blog/testing-implementation-details

**FACT — choose the layer by risk.** DHH:

> If you have a very simple model layer, but your UI is complex, then you should indeed be system-test heavy, and model-test light!

> Above all, you do not let your tests drive your design, you let your design drive your tests!

Source: https://dhh.dk/2014/test-induced-design-damage.html

**INFERENCE.** These are not arguments for fewer checks in general. They are arguments for **one check at the layer where the failure is observable**, and against duplicating the same assurance at multiple layers. For the user's Flutter bugs: the loader bug is observable in a widget test with a controllable future; the stale Bluetooth bug is only observable at the adapter seam and on a device; the hit-target bug is observable in the existing widget test once warnings are fatal. None of those needs a new QA stage.

### 3.2 The agent-era economics

**FACT — start simple.** Anthropic:

> When building applications with LLMs, we recommend finding the simplest solution possible, and only increasing complexity when needed.

> To repeat: you should consider adding complexity *only* when it demonstrably improves outcomes.

Source: https://www.anthropic.com/engineering/building-effective-agents

**FACT — measured harness cost.** Naresh Jain / Martin Fowler site, 10 runs per condition:

> For GPT-6 Sol, the harness used about 10.5 times as many tokens, took nearly 3 times as long, and cost about 7 times more, yet both conditions succeeded in all 10 runs.

> The harness increased average time and cost without changing the observed acceptance result.

> In this sample, the harness did not unlock a capability Luna lacked; it turned a 3-in-10 baseline into 10-for-10 reliability.

Source: https://martinfowler.com/articles/are-harnesses-worth-the-cost.html

**FACT — why independence matters.** Same experiment:

> If an agent interprets requirements to write both the implementation and its tests, the same misreading or omission can appear in both.

> Allowing it to change the expected results when tests fail can also obscure a defect.

Source: same.

**FACT — a check is only useful if it returns pass/fail.** Claude Code best practices:

> Claude stops when the work looks done. If it has nothing to run that tells it whether the work actually *is* done, "looks done" is all it has to go on.

> Give Claude something it can run that comes back pass or fail.

> Once Claude says it's done, you can also run `/verify` in the session, which has Claude build and run the app and look at the result. That catches the kind of problem that tests and typechecks miss.

Source: https://code.claude.com/docs/en/best-practices.md

**FACT — open-ended review inflates.** Same docs:

> Don't drop the `skip style` part of that prompt. A reviewer that's asked to find problems will always find something. If you fix every finding, you end up with extra abstraction layers and tests for cases that can't happen.

Source: same.

**REPORT — plan review can pay, at a stated cost.** A team that runs a second model family against every ticket plan:

> Here is why this artifact outranks the others: **a wrong decision is cheapest to fix before any code exists.** Bad sequencing caught in a plan costs a paragraph. The same mistake caught in review costs hours of rework...

> Not every defect is a design defect, and no plan review will catch a null check.

> This is slower per ticket than not doing it, and it is not a replacement for a human reading the diff.

> Two instances of the same model share the same blind spots, and averaging them just gives you a more confident version of the same mistake.

Source: https://davidgolverdingen.nl/en/insights/review-the-plan-not-just-the-code

**INFERENCE.** This is the strongest honest case for `/review-tickets`: design and sequencing errors are the expensive class, and a different model family attacks blind spots. But the same report concedes it is slower, does not catch ordinary defects, and needs adversarial filtering to avoid false positives. That supports a **narrow, risk-triggered** plan review, not a blanket per-ticket gate.

### 3.3 What this says about `/review-tickets` and `/qa`

**INFERENCE:**

- **`/review-tickets` is justified when the ticket's cost of being wrong is high and the error is a decision, not a line of code.** Examples: data model changes, migration sequencing, state-machine shape, a public API. It is not justified for a tracer bullet whose acceptance criterion is already executable.
- **`/qa` as a second test suite is not justified.** It duplicates `/tdd` and `/code-review` and adds the reviewer false-positive tax. `/qa` as a **runtime verifier** is justified where the test harness structurally cannot see the state: native adapter transitions, permission dialogs, real gestures, animation feel.
- **Interaction rules are worth keeping only when they name an invariant that a cheap check can enforce.** "Buttons must be reachable" → `hitTestWarningShouldBeFatal = true`. "Loading must end" → wait for condition, assert loader gone. "Bluetooth state must match the OS" → fake adapter transition test plus one device smoke. "Motion must respect reduced motion" → assert the reduced-motion path, not the frames.

---

## 4. Motion

### 4.1 Design guidance: purpose, optionality, cancellation

**FACT — Apple HIG:**

> **Add motion purposefully, supporting the experience without overshadowing it.** Don't add motion for the sake of adding motion. Gratuitous or excessive animation can distract people and may make them feel disconnected or physically uncomfortable.

> **Make motion optional.** Not everyone can or wants to experience the motion in your app or game, so it's essential to avoid using it as the only way to communicate important information.

> **In apps, generally avoid adding motion to UI interactions that occur frequently.**

> **Let people cancel motion.** As much as possible, don't make people wait for an animation to complete before they can do anything...

Source: https://developer.apple.com/design/human-interface-guidelines/motion

**FACT — WCAG 2.3.3 (AAA):**

> Motion animation triggered by interaction can be disabled, unless the animation is essential to the functionality or the information being conveyed.

Source: https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html

**FACT — Flutter exposes two different platform flags:**

> Whether the platform is requesting that animations be disabled or reduced as much as possible.
>
> This corresponds to Android's "Remove animations" accessibility setting.
>
> On iOS, reduced motion is exposed separately via `dart:ui.AccessibilityFeatures.reduceMotion` and does not set this flag.

Source: https://api.flutter.dev/flutter/widgets/MediaQueryData/disableAnimations.html

**INFERENCE.** The cheap, high-value motion checks are: does a reduced-motion path exist on both platforms, and does the UI still communicate the state when motion is off? That is a two-assertion test plus a manual check. It is not a frame test.

### 4.2 Frame-level tests are the known anti-pattern

**REPORT — Cybozu frontend (translated from Japanese):**

> Frame-by-frame animation tests are brittle, have low maintainability, and focus on the wrong aspect.

> We should trust the browser to execute CSS correctly. A developer's job is to test the application logic, not to reimplement the browser's animation engine in tests.

The article lists four reasons: `setTimeout` does not guarantee execution time; local and CI environments differ; design changes to easing force recomputation of every assertion; a 60 fps second produces 60 states to capture and compare. It recommends three replacements: assert the start and end state, use visual regression on the final state, and use a performance trace/Lighthouse for smoothness.

Source: https://zenn.dev/cybozu_frontend/articles/blog_fes_2025_animation_test

**FACT — visual-test vendors pause animation rather than assert it.** Chromatic:

> Chromatic proactively pauses CSS transitions, CSS and SVG animations, and videos to prevent false positives. Variables outside of Chromatic's control can otherwise make animation timing unstable from one test run to the next.

> If you're working with JavaScript animation libraries ... Chromatic doesn't have the same control over them as it does over CSS animations and won't disable them by default. We recommend disabling JavaScript animations when running in Chromatic to keep tests stable.

Source: https://www.chromatic.com/docs/animations/

**FACT — Flutter's own guidance prefers exact pumping, but warns about infinite animation.** `pumpAndSettle`:

> This essentially waits for all animations to have completed.
>
> If it takes longer that the given `timeout` to settle, then the test will fail... In particular, this means that if there is an infinite animation in progress (for example, if there is an indeterminate progress indicator spinning), this method will throw.
>
> In general, it is better practice to figure out exactly why each frame is needed, and then to pump exactly as many frames as necessary. This will help catch regressions where, for instance, an animation is being started one frame later than it should.

Source: https://api.flutter.dev/flutter/flutter_test/WidgetTester/pumpAndSettle.html

**FACT — golden images are environment-sensitive.** Flutter issue #36667, answered by a framework contributor:

> It is common for there to be slight rendering differences across platforms, most often around text.

Source: https://github.com/flutter/flutter/issues/36667

**FACT — browser screenshots are too.** Playwright:

> Browser rendering can vary based on the host OS, version, settings, hardware, power source (battery vs. power adapter), headless mode, and other factors. For consistent screenshots, run tests in the same environment where the baseline screenshots were generated.

Source: https://playwright.dev/docs/test-snapshots

**INFERENCE.** Motion assertions split into three tiers:

1. **Cheap and worth it:** final state after the transition; reduced-motion path; no infinite spinner blocking a test (and if there is one, `pumpAndSettle` throws, which is a signal the test is wrong).
2. **Expensive and conditional:** one visual snapshot of the settled state per variant, pinned to one platform.
3. **Ceremony:** asserting positions at 50 ms, 100 ms, 150 ms; reimplementing `cubic-bezier` in the test; testing "smoothness" by frame timing. Cybozu, Chromatic and Playwright's own environment warnings all point away from this.

---

## 5. External states: Bluetooth, permissions, native dialogs

### 5.1 The structural limit

**FACT — host code is absent in widget tests.** Flutter docs:

> Building and registering the host portion of a plugin is part of the Flutter application build process, so plugins only work when your code is running in your application, such as with `flutter run` or when running integration tests. When running Dart unit tests or widget tests, the host code isn't available.

Source: https://docs.flutter.dev/testing/plugins-in-tests

**FACT — the preferred fix is your own seam, not a mocked plugin.** Same page:

> In most cases, the best approach is to wrap plugin calls in your own API, and provide a way of mocking your own API in tests.

> You are only testing your own code, so your tests can't fail due to behavior of a plugin you're using.

Source: same.

**FACT — integration tests cannot drive native UI.** Flutter testing overview:

> However, this package can't interact with native platform UI, such as permission dialogs, notifications, or platform views.

Source: https://docs.flutter.dev/testing/overview

**INFERENCE.** Any test that taps a Bluetooth row inside a widget test is testing the app's reaction to a **fake** adapter state. That is useful, but it cannot prove the real adapter state is current. The user's "stale Bluetooth ON tap" is precisely a real-state bug, so a widget-test-only QA pass can pass while the device is wrong.

### 5.2 The failure class is documented in the wild

**FACT — iOS adapter-off does not update the connection stream.** flutter_blue_plus #585:

> On iOS if a user turns off the bluetooth service, all devices will disconnect but the `connectionState` stream on each device never changes.

Source: https://github.com/chipweinberger/flutter_blue_plus/issues/585

**FACT — cached adapter state can disagree with the platform.** A downstream app's issue #486:

> Assertion failure on android, the last known adapter state is not the same as the current adapter state in the flutter blue plus backend.

The maintainer explains:

> The issue is that adapter's only update/send their state on the connect stream on first init. Hence why FBP implemented their own internal cache for this state, as when you close the adapter fully and then re-initiate then the adapter might not send a state on the stream as that is depending on the underlying (native) library (and underlying libs could remain active even though FBP is disposed of).

Source: https://github.com/derdilla/blood-pressure-monitor-fl/issues/486

**FACT — off→on leaves native and Dart views inconsistent on Android.** flutter_blue_plus #849:

> When Bluetooth is switched from the off state to the on state on Android and when I try to run the startScan method again, I get this error: `SCAN_FAILED_ALREADY_STARTED`

The log shows Dart believes `isScanningNow: false` immediately before the native call fails. The reporter adds:

> It is worth mentioning that on iOS such a problem does not occur.

Source: https://github.com/chipweinberger/flutter_blue_plus/issues/849

**INFERENCE.** The minimum checks for this class:

- One `BluetoothAdapter`-shaped interface owned by the app, with a fake that can emit `off`, `turningOn`, `on`, `unauthorized`, and a stale-cache sequence.
- State-machine tests: after `on` from `off`, the scan button is enabled and the status text says on; after `off`, the connected-device row is disabled and the status text says off; after `unauthorized`, the permission affordance is shown.
- One integration/device smoke per platform for the off→on transition, because the bug is platform-specific and the widget test cannot see it.
- Assert the **visible state**, not that a callback fired. A callback test passes while the label still says "ON".

---

## 6. Shared UI

### 6.1 What mature design systems actually require

**FACT — Carbon (IBM).** Component checklist testing requirements:

> **Unit testing** — Component API and functionality should be thoroughly tested using jest and testing-library ... Component unit test coverage should meet and exceed 80% of functions, lines, statements, etc.
>
> **Visual regression tests (VRT)** — Component has at least one test on the default story for VRT using Percy.
>
> **Accessibility verification tests (AVT)** — Component has one test of its default state checked by the IBM Equal Access Accessibility Checker ... all additional "complex" states (open, closed, highlighted, expanded, focused, hovered, clicked, etc) checked...
>
> **Screen reader/voiceover** — Component has been manually tested to read appropriately in JAWS, VoiceOver, and NVDA.

Source: https://www.carbondesignsystem.com/getting-started/contributing/component-checklist

**INFERENCE.** A heavyweight design system tests API, one visual baseline, accessibility states, and a manual screen-reader pass. It does **not** list motion tests. The absence is meaningful: motion is treated as design review, not regression automation.

**FACT — Amsterdam design system: interaction tests are risk-based.**

> Not every component has interaction tests. If a component includes custom interactive functionality, it must have an interaction test.

> The unit tests must cover 100% of the statements, branches, functions and lines of the React package.

Source: https://github.com/Amsterdam/design-system/blob/develop/documentation/tests.md

**FACT — Citizens Advice design system layers.** Static analysis, unit tests, and Playwright covering visual regression, basic accessibility, behavioural tests for interactive components, and E2E for form-builder examples. It also provides a `check-quick` script separate from `check-all`, i.e. fast feedback is a first-class target.

Source: https://github.com/citizensadvice/design-system/blob/main/contributing/03-testing.md

### 6.2 The component seam

**FACT — Storybook play functions test behaviour and output, not internals.**

> You then use a play function to simulate user behavior like clicks, typing, and submitting a form and then assert on the end result.

> We (and Testing Library) highly encourage you to query for elements in a way that resembles the way a real person would interact with your UI.

Source: https://storybook.js.org/docs/writing-tests/interaction-testing

**INFERENCE.** Shared UI is the best case for widget/component tests: many consumers, a stable public contract, and cheap isolation. It is the worst case for app-level E2E duplication. Test the component's public states and interactions once; test the app's wiring at one app-level smoke. Do not test the same button in every screen.

---

## 7. Agent harness evidence

**FACT — checks, evidence, and a fresh reviewer.** Claude Code docs recommend a pass/fail check, asking for the command and output as evidence, and a review subagent that has not seen the authoring conversation. They also recommend scoping review to the spec and skipping style, because an unscoped reviewer over-produces.

Source: https://code.claude.com/docs/en/best-practices.md

**FACT — independence has a structural reason.** The harness experiment's key line: implementation and tests written by the same interpreter can share the same misreading, and an agent allowed to weaken expectations can hide a defect. The recommended fix is expectations from a source independent of the implementer (contracts, examples, fixtures).

Source: https://martinfowler.com/articles/are-harnesses-worth-the-cost.html

**REPORT — multi-agent independence is not free.** Cognition:

> ...running multiple agents in collaboration only results in fragile systems. The decision-making ends up being too dispersed and context isn't able to be shared thoroughly enough between the agents.

> *Principle 2* — Actions carry implicit decisions, and conflicting decisions carry bad results.

Source: https://cognition.com/blog/dont-build-multi-agents

**INFERENCE.** The right reading is not "never use an independent agent." It is:

- Use an independent **read-only verifier** with the diff, the ticket and the standards — not the authoring transcript — for a bounded question. This is what both Claude Code and the harness experiment do.
- Do not build a committee of agents that each re-decide the design. That is where context fragmentation and conflicting decisions appear.
- Make the verifier's output a findings list with evidence, not a rewrite. The plan-review report is explicit that a second model asked to improve a plan produces a competing plan; asked to attack it, it produces actionable findings.

---

## 8. Cross-check: what the three Flutter failures would have needed

These are the cheapest checks that map to the reported failures. They are illustrative, not a patch.

### 8.1 A test that passes while a static loader is on screen

The likely shape: the test pumps once, sees the loader, and asserts the loader exists — or it asserts a callback rather than the settled UI. The check should wait for the condition, then assert the loader is gone and the content is present.

```dart
// The fake completes only when the test says so.
final completer = Completer<List<Item>>();
await tester.pumpWidget(App(loadItems: () => completer.future));

expect(find.byType(CircularProgressIndicator), findsOneWidget);

completer.complete([item]);
await tester.pump();               // schedule the rebuild
await tester.pump();               // run it

expect(find.byType(CircularProgressIndicator), findsNothing);
expect(find.text('Item'), findsOneWidget);
```

Why this is the minimum: `pumpAndSettle` will throw on an indeterminate spinner (FACT, `pumpAndSettle` docs), so a suite that "passes" with a static loader is probably not waiting at all. Asserting both the disappearance and the content prevents the false positive where the loader is gone but the content never arrived.

### 8.2 A stale "Bluetooth ON" tap

Define the seam, fake it, and assert the visible state per transition.

```dart
abstract interface class BluetoothAdapter {
  Stream<AdapterState> get state;
  Stream<List<Device>> get devices;
  Future<void> startScan();
}

// Fake used by widget tests.
class FakeAdapter implements BluetoothAdapter {
  final _state = StreamController<AdapterState>.broadcast();
  @override Stream<AdapterState> get state => _state.stream;
  void emit(AdapterState s) => _state.add(s);
}

testWidgets('turning Bluetooth off disables the device row', (tester) async {
  final adapter = FakeAdapter();
  await tester.pumpWidget(App(adapter: adapter));

  adapter.emit(AdapterState.on);
  await tester.pump();
  expect(tester.widget<Switch>(find.byKey(const Key('scan'))).onChanged, isNotNull);

  adapter.emit(AdapterState.off);
  await tester.pump();
  expect(tester.widget<Switch>(find.byKey(const Key('scan'))).onChanged, isNull);
  expect(find.text('Bluetooth off'), findsOneWidget);
});
```

Then one device smoke for the real off→on sequence, because #849 shows the native scanner can disagree with the Dart getter. A widget test can never prove that.

### 8.3 A wrong hit target

This is the one with a one-line, framework-level fix. Flutter's own docs:

> In ordinary operation this warning is non-fatal since making it fatal would be a significantly breaking change for anyone who already has tests relying on the ability to target events using finders where the events wouldn't reach the widgets specified by the finders in question. However, doing this is usually unintentional.

Source: https://api.flutter.dev/flutter/flutter_test/WidgetController/hitTestWarningShouldBeFatal.html

The fix is a test config:

```dart
// test/flutter_test_config.dart
import 'dart:async';
import 'package:flutter_test/flutter_test.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  WidgetController.hitTestWarningShouldBeFatal = true;
  await testMain();
}
```

Flutter's own framework had tests that were hitting the wrong widget and still passing. The PR that introduced this says:

> ...and the tests that have had issues since then because we missed that they were hitting the wrong thing. Oops. Luckily nothing seems to have actually been missed because of that.

Source: https://github.com/flutter/flutter/pull/74798

**INFERENCE.** If the user's suite had this flag on, the wrong-hit-target test would have failed at the tap, with a message naming the finder and the hit-test result. That is a deterministic, near-zero-cost check — exactly the kind of thing `/retro` is supposed to convert a recurring mechanical mistake into.

---

## 9. What the evidence does not support, and where it is weak

**Not found:**

- **No evidence that a standalone QA skill is needed.** Matt Pocock removed his. No source found arguing that a separate QA agent stage is load-bearing for a small app.
- **No controlled study of `/review-tickets` ROI.** The strongest source is a practitioner report that explicitly says it is slower and does not catch ordinary defects.
- **No evidence that frame-level motion tests pay off.** The evidence points the other way: Cybozu calls them an anti-pattern, Chromatic pauses animations to avoid false positives, Playwright warns that rendering varies by machine.
- **No direct evidence about the user's specific `/review-tickets`, `/qa`, or interaction-rule definitions.** I did not have those documents; I evaluated the generic shape.
- **No evidence that more interaction rules, as a category, improve outcomes.** The evidence supports specific mechanical checks (hit-test fatal, wait-for-condition, fake adapter, reduced motion), not a long rulebook.

**Weaknesses:**

- The harness cost experiment is **n = 10 per condition, one task, one model pair**. It is a strong signal, not a law.
- The plan-review source is a **single team's blog**, with no defect counts or control group.
- The Cybozu article is a **company engineering blog**, not a study. Its reasoning is mechanical and checkable, but its claims are experience-based.
- Chromatic and Playwright are **vendors** describing their own tools; their incentive is to make visual testing look stable.
- Flutter issues are **anecdotes**, sometimes platform- and version-specific. The Bluetooth bugs may be fixed in later releases; the class of bug remains.
- Flutter's `pumpAndSettle` guidance is about writing deterministic widget tests, not about design QA. I am extending it by inference.
- Some search results were only snippets; I did not read every issue returned. Quotes above are only from pages I opened.
- Japanese quotes are my translation; the originals are in the source.

---

## 10. Source log

### Searches (18 distinct)

1. Matt Pocock lean agent skills over-engineering planning phase
2. mattpocock skills retired qa skill absorbed changelog
3. Flutter widget test "would not hit test on the specified widget" tap warning github issue
4. Flutter pumpAndSettle timed out infinite animation test flaky issue
5. Kent C. Dodds "Testing Trophy" static unit integration e2e
6. Guillermo Rauch "Write tests. Not too many. Mostly integration."
7. flutter_blue_plus adapterState not updating bluetooth turned on issue github
8. Google Testing Blog "Just Say No to More End-to-End Tests"
9. David Heinemeier Hansson "Test-induced design damage"
10. github flutter framework "hitTestWarningShouldBeFatal" test
11. flutter test animation_controller_test.dart pump duration expect value github
12. Material Design motion duration 200ms 300ms easing guidance
13. design system component testing "test the public API" visual regression interaction tests
14. Flutter golden tests font rendering platform differences brittle
15. OpenAI "harness engineering" coding agent tests verification
16. Chromatic visual tests animations paused disabled screenshots
17. "don't test animations" unit tests animation brittle
18. reviewing implementation plan tickets before coding effectiveness defects study

### Full sources read (41 distinct URLs)

**Matt Pocock skills**

1. https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/ask-matt/SKILL.md
2. https://raw.githubusercontent.com/mattpocock/skills/main/docs/engineering/ask-matt.md
3. https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/tdd/SKILL.md
4. https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/code-review/SKILL.md
5. https://raw.githubusercontent.com/mattpocock/skills/main/CHANGELOG.md
6. https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-tickets/SKILL.md

**Testing strategy**

7. https://web.archive.org/web/20150428000401/http://googletesting.blogspot.com/2015/04/just-say-no-to-more-end-to-end-tests.html
8. https://kentcdodds.com/blog/write-tests
9. https://kentcdodds.com/blog/the-testing-trophy-and-testing-classifications
10. https://kentcdodds.com/blog/testing-implementation-details
11. https://dhh.dk/2014/test-induced-design-damage.html

**Flutter framework and docs**

12. https://docs.flutter.dev/testing/overview
13. https://docs.flutter.dev/testing/integration-tests
14. https://docs.flutter.dev/testing/plugins-in-tests
15. https://api.flutter.dev/flutter/flutter_test/WidgetTester/pumpAndSettle.html
16. https://api.flutter.dev/flutter/flutter_test/WidgetController/tap.html
17. https://api.flutter.dev/flutter/flutter_test/WidgetController/hitTestWarningShouldBeFatal.html
18. https://api.flutter.dev/flutter/widgets/MediaQueryData/disableAnimations.html
19. https://raw.githubusercontent.com/flutter/flutter/master/packages/flutter/test/animation/animation_controller_test.dart
20. https://github.com/flutter/flutter/pull/74798
21. https://github.com/flutter/flutter/issues/151965
22. https://github.com/flutter/flutter/issues/36667
23. https://github.com/flutter/flutter/issues/180772

**Bluetooth / external state**

24. https://github.com/chipweinberger/flutter_blue_plus/issues/585
25. https://github.com/chipweinberger/flutter_blue_plus/issues/849
26. https://github.com/derdilla/blood-pressure-monitor-fl/issues/486

**Motion and visual testing**

27. https://developer.apple.com/design/human-interface-guidelines/motion
28. https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html
29. https://www.chromatic.com/docs/animations/
30. https://playwright.dev/docs/test-snapshots
31. https://playwright.dev/docs/screenshots
32. https://zenn.dev/cybozu_frontend/articles/blog_fes_2025_animation_test

**Shared UI**

33. https://www.carbondesignsystem.com/getting-started/contributing/component-checklist
34. https://github.com/Amsterdam/design-system/blob/develop/documentation/tests.md
35. https://github.com/citizensadvice/design-system/blob/main/contributing/03-testing.md
36. https://storybook.js.org/docs/writing-tests/interaction-testing

**Agent harness**

37. https://code.claude.com/docs/en/best-practices.md
38. https://martinfowler.com/articles/are-harnesses-worth-the-cost.html
39. https://www.anthropic.com/engineering/building-effective-agents
40. https://cognition.com/blog/dont-build-multi-agents
41. https://davidgolverdingen.nl/en/insights/review-the-plan-not-just-the-code

(That is 41 distinct URLs read in full.)

### GitHub issues / PRs (13 total: 7 read in full, 6 as snippets)

Read in full: flutter #151965, flutter #36667, flutter #180772, flutter PR #74798, flutter_blue_plus #585, flutter_blue_plus #849, blood-pressure-monitor-fl #486.

Seen as search snippets only: flutter #100130, #100758, #82908, #140379, #89930; flutter_blue_plus #740. These informed the "this is a recurring class" judgement but are not quoted.

### Code examples

1. `WidgetController.hitTestWarningShouldBeFatal = true` in `flutter_test_config.dart` (docs + PR #74798).
2. Fake `BluetoothAdapter` with explicit `emit` transitions (pattern from Flutter plugin docs, applied).
3. Wait-for-condition widget test with a `Completer` and two pumps (from `pumpAndSettle` guidance).
4. Storybook `play` function with `userEvent` and DOM assertions (Storybook docs).
5. Flutter `animation_controller_test.dart` frame ticks (read as the contrast case: framework-internal tests may assert ticks; app tests should not).

---

## 11. Compact answer

The evidence supports a **lean** read, with one caveat:

- Drop the idea that a standalone QA stage is mandatory. Matt's own set retired it, and the cost data shows heavy harnesses can be pure overhead.
- Keep the part of QA that is structural: a **runtime verifier** for states the test harness cannot observe (real Bluetooth transitions, permissions, gestures, reduced motion). Scope it to evidence, not a second suite.
- Keep `/review-tickets` only for **irreversible design decisions**, run by a different model family, producing findings rather than a rewrite. The honest reports say it is slower and does not catch ordinary bugs.
- Replace broad interaction rules with **mechanical invariants**: fatal hit-test warnings, wait-for-condition, fake adapter, reduced-motion path. These are one-line or one-file checks that map directly to the three reported failures.
- Do not test motion frames. Test the settled state and the reduced-motion path; review feel manually or with a trace.
