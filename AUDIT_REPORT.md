# Phase 12 — Source audit and test preparation

Campus Companion: Connected Campus Hub | DCIT 26 Finals Practical

## Scope and evidence boundary

Baseline: Phase 11, commit `9383a43`, 36 files. The Phase 11 ZIP was compared byte-for-byte against its Git bundle. Audit basis: original four-page Finals Practical examination, Lab 5–7 handouts and Dart examples, Lab 8 Git/GitHub handout, Midterm Phase 12 archive, and the approved Phase 0–11 scope. The Finals handout takes precedence over standalone lab instructions. Original 14 reference files retain their recorded SHA-256 hashes.

This is a manual source and structural audit, not `flutter analyze`, Dart compilation, actual Android execution, live API verification or evidence of a passing test. Flutter and Dart are unavailable in this environment. All 78 test cases are prepared, none executed. No screenshots or group contributions are invented. The platform manifest is an overlay reference, not complete SDK scaffolding.

## Findings and corrections

| Finding | Risk | Resolution in Phase 12 |
|---|---|---|
| Image loadingBuilder receives a null chunk event before the first frame | Blank avatar before download progress | Added frameBuilder and shared loading placeholder; retained errorBuilder and cached-image handling |
| Image URL allowed cleartext HTTP; malformed ports and empty userinfo needed checking | Android cleartext failure or malformed/unwanted image requests | Require HTTPS, host, valid explicit port, no raw or parsed userinfo, whitespace/control characters; add rejection cases |
| API error envelope could be accepted if accompanied by valid results | Contradictory service response displayed as success | Reject a root error envelope, add controlled response test |
| Invalid UTF-8 had no dedicated regression test | Unverified malformed-response recovery | Add response-bytes test expecting invalid-data category |
| Fixed toolbar height could clip scaled titles | Accessibility risk | Shared adaptive pageAppBar on all five screens; at large text use additional bounded height and two-line title; add test |
| Refresh/retry taps in older tests assumed visible controls | Fragile tests after larger error panels | Reveal controls and pump before tapping |
| Large resource card can exceed short viewport | Test taps card center rather than visible content | Reveal and tap resource title in short/large-text test |
| Disposal on error and unexpected exception recovery lacked dedicated cases | Lifecycle and generic error coverage gap | Add two controlled widget tests |

No changes to student data, CampusResource model, three campus resource records, actual API endpoint, nine stored RandomUser fields, navigation callbacks, shared page body, dependencies or Android permission. Existing palette values unchanged. HTTPS-only image validation is a deliberate tightening because the service provides HTTPS images and Android should not require enabling cleartext traffic.

## Official acceptance checklist (Finals p. 3)

| # | Required acceptance item | Implementation / test evidence prepared | Status |
|---|---|---|---|
| 1 | Separate Home, Profile, About | `lib/screens/{home,profile,about}_screen.dart`; `navigation_test.dart` | Source present; runtime pending |
| 2 | Drawer opens and navigates Home/About | `lib/widgets/app_drawer.dart`, `lib/main.dart`; `navigation_test.dart` | Source present; runtime pending |
| 3 | Home pushes Profile and returns | `home_screen.dart`, `profile_screen.dart`; `navigation_test.dart` | Source present; runtime pending |
| 4 | At least three scrollable campus resources | `data/campus_resources.dart`, `home_screen.dart`, `widgets/campus_page_body.dart`; `resource_list_test.dart` | Source present; runtime pending |
| 5 | Correct selected ID/title/description/rating | `models/campus_resource.dart`, `widgets/resource_card.dart`, `screens/resource_detail_screen.dart`; `resource_navigation_test.dart` | Source present; runtime pending |
| 6 | API image and full name | `services/random_user_service.dart`, `models/random_user.dart`, `widgets/community_profile_card.dart`, `widgets/user_avatar.dart`; model/service/widget tests | Source present; live request/image pending |
| 7 | Refresh and selected profile details | `community_profile_card.dart`, `screens/community_profile_screen.dart`; `community_profile_navigation_test.dart` | Source present; live and runtime pending |
| 8 | Loading, error and retry | Service error categories, card state, avatar builders; service/widget tests | Source present; runtime pending |
| 9 | No password/salt/hash displayed or stored | Nine-field `random_user.dart`, allowlisted parser, no raw-response logging or persistent storage; fixture/model tests | Static check; transient HTTP response may contain unused login fields |
| 10 | Commit, push and verify GitHub | Genuine development history; README version control | Local source history present; actual group SDK project, remote and verification pending |
| 11 | README roster/contributions/run/URL | `README.md` | Setup and overview present; actual roster, assignments and remote URL pending |
| 12 | Each member explains contribution | Actual group responsibility and demonstration | Pending; cannot infer from generated source |

## Detailed internal traceability (Phase 0–3 IDs)

Paths below are relative to `lib/` unless otherwise stated. All NAV/RES/API rows are source-level coverage, not executed acceptance tests.

| IDs | Requirement | Implementation |
|---|---|---|
| NAV-01 | Home | `screens/home_screen.dart` |
| NAV-02 | Profile | `screens/profile_screen.dart`, `widgets/student_profile.dart` |
| NAV-03 | About | `screens/about_screen.dart` |
| NAV-04 | Drawer | `widgets/app_drawer.dart` |
| NAV-05, NAV-06 | Home and About menu callbacks | `widgets/app_drawer.dart` |
| NAV-07, NAV-08 | Profile push and pop/back | `screens/home_screen.dart`, `screens/profile_screen.dart` |
| NAV-09, NAV-10 | About and Home reachable through Drawer | `widgets/app_drawer.dart`, `main.dart` |
| NAV-11 | Built-in Flutter navigation | `main.dart`, screen callbacks |
| RES-01 | Three records | `data/campus_resources.dart` |
| RES-02 | Home collection | `screens/home_screen.dart` |
| RES-03 | Structured immutable data | `models/campus_resource.dart` |
| RES-04, RES-05, RES-06, RES-07 | ID, title, description, rating | `models/campus_resource.dart`, `data/campus_resources.dart` |
| RES-08 | Coordinated scrollable collection | `widgets/campus_page_body.dart`, `screens/home_screen.dart` |
| RES-09 | Selectable resource card | `widgets/resource_card.dart` |
| RES-10 | Resource Detail route | `screens/resource_detail_screen.dart` |
| RES-11 | Pass selected resource | `screens/home_screen.dart` |
| RES-12 | Display all four fields | `screens/resource_detail_screen.dart` |
| API-01, API-02 | Random User HTTPS endpoint and GET | `services/random_user_service.dart` |
| API-03, API-04 | async/await and JSON processing | `services/random_user_service.dart`, `models/random_user.dart`, `widgets/community_profile_card.dart` |
| API-05, API-06 | Picture and full name | `widgets/user_avatar.dart`, `models/random_user.dart`, `widgets/community_profile_card.dart` |
| API-07, API-08 | Refresh and new request | `widgets/community_profile_card.dart`, `services/random_user_service.dart` |
| API-09, API-10 | Select user and open detail | `widgets/community_profile_card.dart`, `screens/community_profile_screen.dart` |
| API-11, API-12, API-13, API-14, API-15 | Email, phone, city/country, username, UUID | `screens/community_profile_screen.dart`, `models/random_user.dart` |
| API-16 | Loading | `widgets/community_profile_card.dart`, `widgets/user_avatar.dart` |
| API-17, API-18, API-19, API-20 | HTTP, invalid, empty and network failures | `services/random_user_service.dart`, `models/random_user.dart` |
| API-21, API-22 | Readable errors and retry | `widgets/community_profile_card.dart`, service failure messages |
| API-23, API-24 | Password, salt, hash exclusion | `models/random_user.dart`, allowlisted parser and no response persistence/logging |
| GIT-01, GIT-02, GIT-03 | Init, status, stage | Actual local source repository; group project integration still pending |
| GIT-04, GIT-05, GIT-06 | Meaningful initial and feature commits | Genuine Phase 4–12 source commits; group contributions must be real |
| GIT-07, GIT-08, GIT-09, GIT-10 | GitHub repository, push, remote verification | Pending group repository and actual remote |
| GIT-11, GIT-12, GIT-13 | README, title/overview, run instructions | `README.md` present |
| GIT-14, GIT-15 | Roster/contributions and URL | README placeholders; actual data pending |
| GIT-16 | Instructor visibility | Pending |
| GIT-17 | Exclude credentials | `.gitignore`, source review; repeat staged-file review before publishing |

Lab 7's standalone handout lists extra fields (gender, street, state, postcode, timezone, birth/age, registration, cell, ID name/value, nationality). Finals p. 2 asks for useful fields such as email, phone, city/country, username and UUID. The approved nine-field model meets that narrower Finals scope; extra standalone fields are intentionally not implemented. Lab 8's seven independent projects and `dcit26-compilation` repository name are not the Finals deliverable; the Finals requires one new integrated project. Lab 6 uses a collection-for in a shared scroll view (an appropriate list presentation), not an independently scrolling nested list. Resource IDs remain data and may also serve as stable widget keys; the displayed ID comes from the model.

## Application file-by-file review

| File | Review result |
|---|---|
| `lib/main.dart` | Single entry point; MaterialApp with named `/` and `/about`, optional controlled loader/avatar injection; retain |
| `lib/data/student_data.dart` | Six original sample values confirmed against Midterm; retain |
| `lib/data/campus_resources.dart` | Three approved const objects, unique IDs, complete fields, sample-data comments; retain |
| `lib/models/campus_resource.dart` | Const constructor, four final fields, debug assertions; approved constant collection verified; retain |
| `lib/models/random_user.dart` | Nine final String fields, type checks, trim, essential identity checks; tightened image URL validation |
| `lib/services/random_user_service.dart` | Status 200, UTF-8, JSON root/results checks, 15-second timeout, client ownership, typed failures; reject error envelope |
| `lib/theme/app_style.dart` | Original seven constants plus white surfaces, Material 3, shared styles; adaptive AppBar added |
| `lib/screens/home_screen.dart` | One scroll body, profile push, all three resource objects and independent community card; shared AppBar |
| `lib/screens/profile_screen.dart` | Separate screen, all student values through reusable widget, pop; shared AppBar |
| `lib/screens/about_screen.dart` | Distinct route, Drawer, accurate description, pop to first route; shared AppBar |
| `lib/screens/resource_detail_screen.dart` | Required object constructor, all fields, shared icon mapping, return callback; shared AppBar |
| `lib/screens/community_profile_screen.dart` | Exact selected object, six detail values, image/name, missing-field fallback, soft wrap, no API refetch; shared AppBar |
| `lib/widgets/app_drawer.dart` | Captures Navigator before closing drawer; selected states and pop-to-Home; retain |
| `lib/widgets/campus_page_body.dart` | SafeArea, route-specific scroll key, 640 width and one scroll; semantic headings; retain |
| `lib/widgets/student_profile.dart` | Original six fields, reusable field layout, flexible scrolling via parent; retain |
| `lib/widgets/resource_card.dart` | Material/InkWell, selected-object callback, IDs/ratings and icon mapping; retain |
| `lib/widgets/community_profile_card.dart` | Initial fetch in initState, guard, mounted completion, retry, old-profile retention, detail snapshot; retain |
| `lib/widgets/user_avatar.dart` | Circular network image, pre-frame and chunk loading, fallback semantics; corrected |

## Test file-by-file review (78 prepared, 0 executed)

| Test file | Cases | Review |
|---|---:|---|
| `test/widget_test.dart` | 4 | Identity, palette, startup and narrow screen |
| `test/navigation_test.dart` | 9 | Drawer, route identity, system back, responsive navigation |
| `test/campus_resource_test.dart` | 3 | Four model fields, approved IDs and valid values |
| `test/resource_list_test.dart` | 5 | Card count, shared scroll, selection callbacks and responsive sizes |
| `test/resource_navigation_test.dart` | 8 | Includes three generated resource tests; exact object and fields, return paths, scroll state; short-screen tap improved |
| `test/random_user_model_test.dart` | 6 | Nine fields, invalid/missing data, URL checks and dummy credential exclusion; expanded invalid URL cases |
| `test/random_user_service_test.dart` | 10 | Controlled GET, refresh, HTTP, malformed/empty/invalid data, UTF-8, error envelope, timeout, network failure; two cases added |
| `test/community_profile_test.dart` | 11 | Initial load, refresh guard, retry, previous state, disposal, generic error, local navigation, compact layout, avatar builders; two cases added and tap handling improved |
| `test/community_profile_navigation_test.dart` | 14 | Includes five generated failure tests; object snapshot, required fields, return routes, missing values, long identifiers, failed refresh |
| `test/integrated_application_test.dart` | 3 | All five screens with real service and MockClient, offline recovery, pending response while navigating |
| `test/ui_refinement_test.dart` | 5 | Styles, semantics, error/action states, large toolbar, fallback; one case added |
| `test/support/random_user_fixture.dart` | — | Fictional JSON only, no actual credentials |
| `test/support/test_app.dart` | — | Controlled offline loader for unrelated tests |

All tests were reviewed structurally, not run. Some test cases use loops to generate individual tests; total includes those cases. Tests use controlled response injection and fake avatars except tests inspecting the production image builders. These cannot verify live HTTP, actual image rendering or Android permissions. Use Flutter test output to correct any remaining timing, finder, SDK or layout issues.

## Configuration, security and documentation review

| File/item | Result |
|---|---|
| `pubspec.yaml` | Dart >=3.2 <4, Flutter >=3.16, http ^1.2.0, flutter_test and flutter_lints ^3.0.0; YAML parsed. Actual compatible resolution and lock file pending |
| `analysis_options.yaml` | Valid YAML; flutter_lints reference declared; actual analyzer pending |
| `android/app/src/main/AndroidManifest.xml` | Valid XML; one INTERNET permission directly under manifest; merge permission into generated SDK manifest rather than overwrite |
| `.gitignore` | Generated outputs, local settings, credentials/signing keys and handoff archives ignored; review actual staged project again |
| `README.md` | Project title, overview, features, setup/run and Git workflow present; Phase 12 status updated; actual roster/contributions/URL still pending |
| `AUDIT_REPORT.md` | This development-only audit, not runtime evidence; may be excluded from the official final archive if unnecessary |
| Assets | No local asset referenced or registered; uses Material icons and returned network photos. Original Midterm sample modal PNG intentionally omitted |
| `pubspec.lock`, Android Gradle/activity/resources, `.metadata` | Not present in source overlay; generate in the actual Flutter project |

## Non-functional review and remaining acceptance work

- NFR-01–06 (usability, route consistency, visual consistency, responsive layout, accessibility and text wrapping): source inspected, shared page body and adaptive toolbar; actual visual checks remain required.
- NFR-07–12 (response reliability, non-blocking local features, timeout, concurrency, state and lifecycle): typed validation, async HTTP, mounted guard and controlled cases; no guarantee of unchanged scroll offset if content height changes. Actual execution pending.
- NFR-13–14 (credential exclusion and generated identity notice): static nine-field check and no persistent raw JSON; user data notice. Actual application inspection pending.
- NFR-15–19 (readability, beginner-friendly approach, dependencies, Android compatibility, testability): simple widgets/models, built-in navigation, one external production package; resolution, analysis and Android build pending.
- NFR-20–24 (Git, documentation, portability, archive and evidence): local source history and verified package; group project scaffolding, actual contributions, remote, runtime evidence and final archive pending.

Before official submission: create a new Flutter SDK project, merge source and INTERNET permission, resolve dependencies and retain generated lock file, run analyzer/tests on actual SDK, run on Android, test initial API success, refresh, picture and details, offline/error/retry and all navigation/scrolling. Confirm actual members and responsibilities in roster and README; publish to instructor-directed GitHub repository, verify latest commit/files and URL, capture genuine screenshots in `evidence/` without credentials. If a documented network/service interruption prevents push, preserve local commits and explain in README as required by Finals p. 3. Group representative submits one `DCIT26_FINALS_CAMPUS_COMPANION_<GROUPNAME>.zip` after completing the requirements. Discussion 20, Coding Skills 30, Scientific Understanding 30, Class Participation 20; group members must explain actual contributions. No predicted or fabricated score.
