# gym101 — Remediation Prompt (self-directed work plan)

> **What this is:** a self-contained brief written for a future Claude Code session.
> It assumes zero memory of the audit that produced it. Read the whole file before
> touching code. Line numbers are from the audit snapshot (2026-08-11) and will
> drift as you edit — always re-locate the target by *content*, not by line number.

---

## 0. Environment & orientation

- **Project root:** `D:\gym101` (a Flutter app). Note the shell's default cwd may be
  `D:\zawiya-full` — an unrelated project. **Always use absolute paths under `D:\gym101`**,
  or `cd` explicitly. A bare `lib/...` path will silently resolve to the wrong repo.
- **Flutter SDK:** `D:\flutter` — **not on PATH.** Prefix every command:
  ```
  $env:PATH = "D:\flutter\bin;$env:PATH"; flutter analyze
  ```
- **Shell gotcha (Windows PowerShell 5.1):** `flutter` writes progress to stderr, so the
  PowerShell tool reports `exit 1` + `NativeCommandError` **even on success**. Judge results
  by reading the output text ("No issues found", "All tests passed"), not the exit code.
  Do not add `2>&1` to native commands here — it makes this worse.
- **Git:** branch `master`, one commit (`be2bf5b Initial commit`). At audit time the entire
  app was untracked. Verify current state with `git status` before assuming.

**Stack:** Flutter + Dart 3.12, Firebase (Auth + Firestore), Riverpod 2, google_fonts,
fl_chart. 34 Dart files, ~8,400 lines. Structure: `lib/{app,models,providers,screens,services,utils,widgets}`.

---

## Ground rules for this work

1. **Do not deploy anything to Firebase** (`firebase deploy`, rules, indexes) without
   explicit approval. Write the config files; let the user deploy.
2. **Do not commit or push without asking**, except where Phase 0 says to ask first.
3. Run the verification loop after **every** phase — do not batch phases and verify once.
4. Phases 0–2 are mechanical. Phase 3 is the keystone: several later phases assume it
   landed. Do not reorder past it.
5. If a phase turns out to be bigger than described, finish the rest of that phase's
   independent parts and report what was left, rather than silently narrowing scope.

**Verification loop (after each phase):**
```
$env:PATH = "D:\flutter\bin;$env:PATH"; flutter analyze
```
```
$env:PATH = "D:\flutter\bin;$env:PATH"; flutter test
```
Target: analyze reports 0 errors (info-level lint is acceptable, note it), tests pass.

---

## Phase 0 — Get the source into git

**Why first:** the app is ~8,400 lines of untracked work. A stray clean loses all of it.
This is the cheapest step with the largest downside if skipped.

**Steps**
1. `git status` in `D:\gym101` to confirm what is actually untracked now.
2. Confirm `.gitignore` covers `build/`, `.dart_tool/`, `.flutter-plugins-dependencies`,
   `*.iml`, `.idea/`. It did at audit time — verify, don't assume.
3. Stage `lib/ android/ ios/ web/ windows/ linux/ macos/ test/ pubspec.yaml pubspec.lock
   analysis_options.yaml .metadata .gitignore` plus the modified `README.md`.
4. Sanity-check the staged list for junk: `git diff --cached --name-only`. No `build/`,
   no `.dart_tool/`, no `*.iml`.
5. **Ask the user before committing.** Suggested message: `Add Flutter app source for gym101`.

**On the API key:** `lib/firebase_options.dart` contains a real *web* Firebase API key.
Firebase web API keys are public identifiers, not secrets — they are meant to ship in
client bundles, and the actual protection is Firestore security rules plus the authorized-domains
list. Committing it is fine. **Mention this to the user rather than silently "fixing" it**,
and note that it makes Phase 6 (rules) the thing that actually secures the project.

**Acceptance:** `git status` clean apart from intentionally ignored paths.

---

## Phase 1 — Make the test suite runnable

**Problem:** `test/widget_test.dart` is the untouched Flutter counter template. It calls
`const MyApp()`, which does not exist (the app class is `Gym101App` in `lib/app/app.dart`).
This is the *only* error in `flutter analyze` and it makes `flutter test` fail to compile.

**Do NOT** just rename `MyApp` → `Gym101App`. `Gym101App` watches `authStateProvider`,
which touches `FirebaseAuth.instance`; pumping it in a bare test throws because
`Firebase.initializeApp()` never ran. You would trade a compile error for a runtime failure.

**Steps**
1. Delete `test/widget_test.dart`.
2. Add pure unit tests with no Firebase dependency:
   - `test/gamification_service_test.dart` — `calculateLevel` at threshold boundaries
     (0→1, 249→1, 250→2, 21000→20, above-max), `calculateStreak` (null last workout → 1,
     same day → unchanged, yesterday → +1, 2+ days → reset to 1), `calculateWorkoutXP`
     (each bonus flag adds its constant from `AppConstants.xpRewards`).
   - `test/one_rm_calculator_test.dart` — `epley`/`brzycki`/`landsberg` at reps == 1 return
     the input weight; `estimateMax` returns 0 for reps <= 0 or weight <= 0.
   - `test/models_test.dart` — `toMap`/`fromMap` round-trips for `Workout`, `UserProfile`,
     `SetRecord`, `PersonalRecord`, including null-field cases.
3. Expect the round-trip tests to surface Phase 3's date-parsing fragility. That's the point —
   write the test to the *correct* behaviour and let Phase 3 make it pass, or mark it
   `skip:` with a pointer to Phase 3. Do not weaken the assertion to make it green.

**Acceptance:** `flutter test` passes; `flutter analyze` has 0 errors.

---

## Phase 2 — Fix the reorder bug (and its deprecation)

**File:** `lib/screens/workout/create_routine_screen.dart`, the `ReorderableListView.builder`
(was ~line 261).

Two distinct problems in the same widget:

**2a. Off-by-one on downward drags — a live bug, not just a lint.**
The current callback is:
```dart
onReorder: (oldIndex, newIndex) {
  setState(() {
    final item = _exercises.removeAt(oldIndex);
    _exercises.insert(newIndex, item);
  });
},
```
`onReorder`'s contract requires `if (newIndex > oldIndex) newIndex -= 1;` before the insert,
because `newIndex` is computed *before* the item is removed. It's missing, so dragging an
exercise downward lands it one slot too far.

Migrate to `onReorderItem` (the replacement that deprecated `onReorder` after v3.41.0-0.0.pre).
It performs that adjustment for you, so the body above becomes correct as written — do **not**
add the `-= 1` line on top of `onReorderItem` or you reintroduce the bug in the other direction.

**2b. Index-based keys break reorder identity.**
`key: ValueKey('${ex.exerciseId}_$index')` embeds the list index, so a row's key changes when
it moves. Flutter uses keys to track identity across reorders; this causes wrong-item animations
and stale state. Use a stable per-row identity. `exerciseId` alone is not safe (the same exercise
can legitimately appear twice in a routine) — add a `uid` field to the routine-exercise row model
generated once on insert, or key on `ObjectKey(ex)` if the element instances are stable.

**Acceptance:** analyze reports 0 deprecation warnings; manually verify a downward drag in the
routine editor lands where dropped.

---

## Phase 3 — Create the user profile document ⭐ KEYSTONE

**This is the root cause of the app appearing to "work" while persisting nothing.**

`FirestoreService.createProfile()` (`lib/services/firestore_service.dart:16`) **has no callers
anywhere in the codebase.** No `users/{uid}` document is ever written. Cascading effects:

- `userProfileProvider` (`lib/providers/user_profile_provider.dart`) always emits `null`.
- The dashboard renders `profile?.level ?? 1`, `profile?.xp ?? 0` — so it shows **Lv.1 / 0 XP /
  0 streak permanently**, for every user, forever.
- `_finishWorkout` wraps its entire XP/level/streak/totals write in `if (profile != null)`
  (`active_workout_screen.dart:192`). That branch **never executes.** The workout document is
  saved; every scrap of gamification progress is discarded.

**Steps**
1. Add an idempotent `ensureProfile(User user)` to `FirestoreService`:
   - Read `users/{uid}`. If it exists, return the parsed profile unchanged.
   - If not, build a `UserProfile` from the Firebase `User` (`uid`, `displayName ?? ''`,
     `email ?? ''`, `photoURL`, `createdAt: DateTime.now()`, all counters at defaults),
     write it, and return it.
   - Must be safe to call on every launch — never overwrite an existing document.
2. Call it from **all four** entry paths (missing any one leaves that cohort broken):
   - `register_screen.dart` `_signUp` — after `signUpWithEmail` **and after**
     `updateDisplayName`, so the profile captures the name. Order matters.
   - `login_screen.dart` `_signInWithGoogle`.
   - `login_screen.dart` `_signInAnonymously`.
   - Email sign-in, plus a repair path at app start for accounts created *before* this fix.
3. For the app-start repair, do **not** call Firestore from a `build()` method. Use a dedicated
   provider (e.g. a `FutureProvider` keyed on the auth user that runs `ensureProfile` and is
   awaited by the dashboard) or a one-shot in `DashboardScreen.initState`. Never write during build.
4. **Harden the date parsing while you're here.** `UserProfile.fromMap` does
   `DateTime.parse(map['createdAt'])` with no null guard (`user_profile.dart:91`) — it throws on
   any document missing that field. `PersonalRecord.fromMap` has the same issue on `date`
   (`personal_record.dart:43`). Add a shared helper that accepts `String`, Firestore `Timestamp`,
   and `null` (returning a sensible fallback). This matters because the codebase writes ISO
   strings but anything touching the console or a future `FieldValue.serverTimestamp()` yields
   `Timestamp`, and the current code would crash on it.

**Acceptance:**
- Register a fresh user → `users/{uid}` exists in Firestore with correct name and email.
- Dashboard greets by name and no longer hardcodes Lv.1 for a user with XP.
- Sign out / sign back in → profile is read, not duplicated or reset.

---

## Phase 4 — Persist workout progress correctly

**File:** `lib/screens/workout/active_workout_screen.dart`, `_finishWorkout`.

**4a. Remove the dead guard.** With Phase 3 landed, `ensureProfile` guarantees a profile;
drop `if (profile != null)` and write unconditionally.

**4b. Replace read-modify-write with atomic increments.** The current code reads the profile,
adds to it in Dart, and writes back (`totalWorkouts: profile.totalWorkouts + 1`, etc.). Two
devices — or one flaky retry — lose updates. Use `FieldValue.increment()` for the counters
(`xp`, `totalWorkouts`, `totalVolume`, `totalSets`, `totalReps`), or wrap the whole thing in a
transaction. `level` is derived from total XP, so it must be recomputed inside the transaction
rather than from a stale read.

**4c. The catch block lies to the user — fix this.** Currently:
```dart
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Workout saved offline! +100 XP 🎉'),
             backgroundColor: Color(0xFF4CAF50)),   // green = success
  );
```
**There is no offline queue.** Any failure — permission denied, missing composite index
(see Phase 6), network down — shows a green success message with a hardcoded "+100 XP" that
was never awarded, then pops the screen and discards the workout. The user's session is gone
and they were told it saved.

Replace with an honest error: red snackbar, actual failure reason, and **do not pop** — keep
the workout on screen so the data isn't lost and the user can retry. If genuine offline support
is wanted later, that's a separate feature (Firestore's local persistence is a candidate);
don't fake it in a catch block.

**4d. The set-completion checkbox is decorative.** `_SetData` (bottom of the file) has only
`weight` and `reps` — no `completed` field. The checkmark lives in `_SetRow`'s local widget
state (`bool _completed = false;` ~line 556) and is never propagated up. At save time every set
is hardcoded `completed: true` (~line 108).

Meanwhile the model layer computes `totalVolume`, `totalSets`, and `totalReps` from
`sets.where((s) => s.completed)` (`lib/models/workout.dart:14-20`) — so it's carefully filtering
on a flag that is always true. Sets the user skipped still count toward volume, XP, and PRs.

Fix: add `bool completed` to `_SetData`, lift the state out of `_SetRow` via a callback, and
pass the real value through to `SetRecord`. Then decide and state explicitly whether an
all-skipped workout should still be saved.

**4e. Double-pop on the signed-out path.** In the `userId == null` branch, `Navigator.pop` is
called at the top of the handler and again inside the branch — popping the workout screen too.
Trace the navigation and fix.

**Acceptance:** finishing a workout increments XP/level/streak/totals in Firestore; a forced
failure (temporarily break the collection name) shows a red error and keeps the screen;
unchecked sets are excluded from volume.

---

## Phase 5 — Actually record personal records

`FirestoreService.checkAndUpdatePR()` (`firestore_service.dart:84`) has **no callers**, and
`_finishWorkout` hardcodes `newPR: false` into the XP calculation. The `personalRecords`
collection is never written, so `personalRecordsStream` and `getExerciseRecords` (also both
unused) would return empty even if something called them.

**Steps**
1. On workout completion, for each exercise compute candidate records — at minimum `max_weight`
   (heaviest completed set) and `est_1rm` via `OneRMCalculator.estimateMax` (Epley). Match the
   `type` strings to whatever the UI expects.
2. **Fix the latent bug in `checkAndUpdatePR` before wiring it up.** On the create path it writes
   to `doc(pr.id)`; on the update path it writes to the *queried* document's id. If a caller
   passes an empty `pr.id`, `doc('')` throws. Generate the id up front (the service already has
   a `Uuid` instance) and use one consistent id source on both paths.
3. Feed the "was any record beaten?" result back into `calculateWorkoutXP(newPR: ...)` so the
   50 XP bonus in `AppConstants.xpRewards['new_pr']` becomes reachable.
4. Surface records in the UI — `getExerciseRecords` exists and is unused; the exercise detail
   screen is the natural home. Confirm intent with the user before designing new UI.

**Acceptance:** completing a heavier set than before creates/updates a `personalRecords`
document and awards the PR bonus exactly once.

---

## Phase 6 — Firestore rules and indexes

There is **no** `firestore.rules`, `firebase.json`, or `firestore.indexes.json` in the repo.
Whatever rules exist live only in the Firebase console — unversioned and unreviewable.

**6a. Required composite index.** Both `getWorkouts` and `workoutsStream` run
`where('userId', isEqualTo: …).orderBy('startedAt', descending: true)`. Firestore requires a
composite index for that combination; without it the query fails with `FAILED_PRECONDITION`.
Given Phase 4c, that failure currently surfaces as "Workout saved offline! 🎉" — which is likely
why it hasn't been noticed. Write `firestore.indexes.json` with
`workouts: (userId ASC, startedAt DESC)`.

**6b. Rules.** Write `firestore.rules` enforcing: a user reads/writes only `users/{uid}` where
`uid == request.auth.uid`; `workouts` and `personalRecords` documents are readable/writable only
when `resource.data.userId == request.auth.uid`, with the same check on `request.resource.data`
for creates. Deny everything else by default.

**6c.** Add `firebase.json` pointing at both files.

**Do not deploy.** Write the files, then tell the user the exact command to run themselves:
```bash
firebase deploy --only firestore:rules,firestore:indexes
```

---

## Phase 7 — Mobile platform configuration (⚠️ needs the user)

`lib/firebase_options.dart` still has literal `YOUR_ANDROID_API_KEY` / `YOUR_IOS_API_KEY`
placeholders. Only the web config is real, and there is no `google-services.json` or
`GoogleService-Info.plist`. On Android/iOS, Firebase initializes and then every call fails on an
invalid key; Google Sign-In can't work at all without the OAuth client config.

**This cannot be completed autonomously** — it needs the user's Firebase account. Ask them to run:
```bash
flutterfire configure
```
That regenerates `firebase_options.dart` and drops the platform config files in place.
Google Sign-In on Android additionally needs the debug + release **SHA-1 fingerprints**
registered in the Firebase console.

**What you can do without them:**
- Add `<uses-permission android:name="android.permission.INTERNET"/>` to
  `android/app/src/main/AndroidManifest.xml`. It is currently declared **only** in the `debug`
  manifest, so a release APK has no network access and every Firebase call fails silently.
- If `google-services.json` lands, add the `com.google.gms.google-services` plugin to
  `android/settings.gradle.kts` and apply it in `android/app/build.gradle.kts`. Neither is
  present today.
- Note the release build still signs with debug keys (`build.gradle.kts`, flagged by a TODO) —
  fine for development, blocking for any real distribution.

---

## Phase 8 — Routine persistence (⚠️ needs a decision)

`RoutineNotifier` (`lib/providers/routine_provider.dart`) holds routines in memory and reloads
`DefaultRoutines.all` on every launch. Every custom routine a user builds is **lost on app
restart** — including the ones created through the whole `create_routine_screen` flow.

`hive` and `hive_flutter` are in `pubspec.yaml`, clearly intended for this, and imported by
**zero** files.

**Ask the user which way to go before writing code:**
- **Firestore** — consistent with the rest of the data model, syncs across devices, gets Phase 6's
  rules for free. Then remove Hive from `pubspec.yaml`.
- **Hive** — works offline, no rules needed, but routines stay device-local.

Do not pick unilaterally; this is a product decision with a real trade-off.

---

## Phase 9 — Dependency cleanup

Declared in `pubspec.yaml` and imported by zero files:
`firebase_storage`, `firebase_messaging`, `percent_indicator`, `flutter_animate`,
plus `hive` / `hive_flutter` (pending Phase 8).

Each unused Firebase plugin still pulls native SDKs into the build — real APK size and build time
for nothing. Remove them, run `flutter pub get`, then re-run the full verification loop.

Also unused in `FirestoreService` after the earlier phases — re-check before deleting, since
Phases 3–5 are meant to give several of them callers: `getUserStats`, `workoutsStream`,
`personalRecordsStream`, `getExerciseRecords`. Delete only what is *still* dead at that point.

---

## Phase 10 — README

`README.md` is the stock Flutter placeholder. Replace with: what the app is, prerequisites
(Flutter SDK, a Firebase project), the `flutterfire configure` setup step from Phase 7, how to
run for web vs mobile, and how to deploy rules/indexes. Keep it short.

---

## Decisions to bring to the user

Batch these rather than interrupting mid-phase:

1. **Phase 0** — approve the initial commit of app source?
2. **Phase 7** — they must run `flutterfire configure` themselves; is mobile even a target
   right now, or is this web-only for the moment?
3. **Phase 8** — Firestore or Hive for routine persistence?
4. **Phase 5** — should personal records get UI, or is recording them enough for now?
5. **Phase 6** — they run the `firebase deploy` themselves; confirm they have the CLI set up.

---

## Suggested sequencing

Phases 0 → 1 → 2 are independent and mechanical; land them first for a clean baseline.
Phase 3 is the keystone — 4 and 5 build directly on it. Phase 6 should land before anyone
tests 4 and 5 against real Firestore, or the missing index will masquerade as a code bug.
Phases 7–10 are cleanup and can follow in any order.

**One commit per phase**, with the phase name in the message, so any single change is easy to
revert independently.
