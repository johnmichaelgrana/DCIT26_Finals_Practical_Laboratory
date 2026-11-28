# Campus Companion: Connected Campus Hub

DCIT 26 — Application Development and Emerging Technologies | Finals Practical

A Flutter and Dart application planned around Laboratory Activities 5–8: built-in
navigation, structured campus resources and selected-object details, generated
community profiles from the Random User API, and Git/GitHub version control.
The design and fictional student identity are adapted from the Midterm Student Hub.

## Development status — Phase 9

- Implemented at source level: branded scrollable Home, separate My Profile
  with all six original fictional student fields, About named route, reusable
  Drawer with Home/About entries and selected states, stack-style navigation,
  and return to the original Home route. Shared Material 3 theme is preserved.
- Prepared: HTTP dependency declaration, Android main-manifest template with
  INTERNET permission, lint configuration, Git ignore rules and 66 tests
  (52 prior tests and 14 new detail/navigation and recovery tests).
- Implemented at source level: immutable campus resource model, three sample
  resources, selectable resource cards in the existing Home scroll view,
  and a reusable resource detail screen with constructor-based object passing.
- Implemented at source level: typed Random User model, HTTP service,
  response validation, automatic initial request, generated community preview,
  network avatar, refresh, timeout, loading and readable error/retry.
- Implemented at source level: selectable community profile, exact selected-user
  detail route, all required detail fields, missing-value fallbacks and back
  navigation. Loading/error announcements use live-region semantics.
- Pending: live API verification, remote publication and evidence (Lab 8).
- Verification: source inspection and structural checks only. Flutter and Dart
  were not available in the source-authoring environment. Dependency resolution,
  Flutter analysis, test execution, Android compilation and runtime are unverified.

## Navigation — Lab 5

One root Navigator registers `/` and `/about`. Home opens My Profile with
`Navigator.push` and `MaterialPageRoute`; Profile returns with `Navigator.pop`
or the AppBar back control. The Drawer closes before navigating. Selecting its
current entry only closes the Drawer. About is pushed onto the existing Home
route; its Home menu entry and Go Home button pop back to that route rather
than recreating it. This preserves Home's scroll position and API state.

## Campus resources — Lab 6 (Phase 7)

The immutable `CampusResource` model contains an ID, title, description and
rating. The constant `campusResources` collection contains three illustrative
records. Home renders reusable `ResourceCard` widgets from this collection in
its existing scrollable column. Cards display the title, ID and rating, with
icons determined by resource ID. The description is stored in each object.
There is no nested vertical scroll view and no network request for this data.
Each card is selectable. Home uses Navigator.push and MaterialPageRoute to
pass the exact selected CampusResource to one ResourceDetailScreen constructor.
The detail screen displays the ID, title, description and rating from that object.
AppBar back, Android back and Back to Resources pop the route, retaining the
original Home and its scroll position. No new data is fetched or hard-coded
inside the detail screen. The prepared tests verify all three selections,
return paths and responsive layouts.

## Community profile — Lab 7 (Phase 9)

`RandomUserService` performs an HTTPS GET at `https://randomuser.me/api` with
one result and top-level field filtering. Its default timeout is 15 seconds.
The response status, JSON structure, results and essential name/image fields
are checked before a typed `RandomUser` is returned. Missing individual detail
fields become empty strings and appear as Not provided in details. The `login` object can
still contain unwanted nested fields in the transient response, but only username
and UUID are mapped. No raw response is stored or logged.

`CommunityProfileCard` fetches once in `initState`, not `build`. Refresh and
Retry request new data, and a loading guard prevents simultaneous requests.
Mounted checks protect disposed widgets. A failed refresh retains the previous
profile and identifies it as such. `UserAvatar` uses `Image.network`, a loading
indicator and an icon fallback. Home's student and resource sections do not
require connectivity. The image/name preview is selectable and pushes a single
`CommunityProfileScreen`, passing the exact displayed `RandomUser` object. The
screen shows the same name and picture URL, email, phone, city, country, username
and UUID, with Not provided for absent fields and wrapping for long values.
AppBar back, system back and Go Home return to the original Home route. If a
refresh finishes while details are open, the detail route retains the selected
object; Home may show the newly loaded profile on return. A failed refresh
leaves the previous profile selectable. No detail-screen fetch is performed.

Tests use `MockClient`, fixture JSON and injected loaders/avatars. Earlier
navigation and layout tests use a controlled offline result so no live HTTP
request is necessary. Avatar tests inspect the image configuration and builder
behavior; real network image loading is still unverified. All tests are prepared,
not executed here. Live API behavior and Android permissions must be verified
in the group's Flutter environment.

## Setup and run (for the group's Flutter development environment)

This is a **source-integration package**, not a complete SDK-generated Android
project. The instructor requires a fresh Flutter project. Use the installed SDK
(minimum declared Dart 3.2 and Flutter 3.16; actual compatibility is unverified).

1. Create a new project in a separate directory (not over the reference Midterm):
   `flutter create --platforms=android campus_companion_finals`
2. In the newly generated project, replace its starter `lib/`, `test/`,
   `pubspec.yaml`, `analysis_options.yaml` and `README.md` with the supplied files.
   Keep the generated Android scaffolding, `.metadata` and other SDK files.
   Merge the supplied `.gitignore` rules with the generated rules; do not discard
   platform-specific ignores. Remove obsolete starter tests if any remain.
3. In the generated `android/app/src/main/AndroidManifest.xml`, ensure this
   declaration is a direct child of `manifest`, outside `application`:
   `<uses-permission android:name="android.permission.INTERNET" />`.
   Set the application label to `Campus Companion` if desired. The supplied
   manifest is a reference overlay; merge the permission rather than overwriting
   SDK-specific activity or application attributes. Retain the generated activity,
   resources, Gradle configuration and embedding settings.
4. From the generated project root run `flutter pub get`, `flutter analyze`,
   `flutter test`, then `flutter run` with an Android emulator or device selected.
   Keep the generated `pubspec.lock` in the application repository and final ZIP.

## Version control — Lab 8

Use the newly created project as the repository root. Review `git status` and
`git remote -v`; initialize Git with `git init` only if no repository exists.
Review `.gitignore` and staged files before committing. Do not stage credentials,
private signing material, or generated build output.

Record the real initial structure and later feature changes using meaningful
commits. Suggested commands for a newly initialized project:

```sh
git status
git add .
git diff --cached --stat
git commit -m "Initialize Flutter project foundation"
git log --oneline
```

Use the actual contributor's configured Git identity. If an initial source commit
is imported from the optional handoff bundle, commit the SDK-generated platform
files and integration changes separately instead of recreating that same commit.
Create the actual GitHub repository using the instructor's visibility setting,
configure the correct remote, push and verify the latest commit and project files.
No remote push or group contribution is claimed in Phase 9.

## Group information

- Group name: Pending actual group name.
- Members and student numbers: Pending actual roster.
- Contribution map: Pending actual assignments and completed member contributions.
- GitHub repository URL: Pending actual published repository.

## Data notice

The student identity is fictional sample information from the Midterm. Campus
resource data is illustrative, and community profiles are synthetic data from
the Random User API, not verified real identities. Password, salt and hash
fields are not retained in the application model or displayed. Test fixtures
contain only dummy values for those fields to exercise the parser.

## Final submission

The official final ZIP must contain the complete tested Flutter project, this
completed README, required assets and an `evidence/` folder with actual running
application and GitHub screenshots. Use the instructor's group-specific filename:
`DCIT26_FINALS_CAMPUS_COMPANION_<GROUPNAME>.zip`.
This Phase 9 development package is not the official submission.
