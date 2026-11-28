# Campus Companion: Connected Campus Hub

DCIT 26 — Application Development and Emerging Technologies | Finals Practical

A Flutter and Dart application planned around Laboratory Activities 5–8: built-in
navigation, structured campus resources and selected-object details, generated
community profiles from the Random User API, and Git/GitHub version control.
The design and fictional student identity are adapted from the Midterm Student Hub.

## Development status — Phase 7

- Implemented at source level: branded scrollable Home, separate My Profile
  with all six original fictional student fields, About named route, reusable
  Drawer with Home/About entries and selected states, stack-style navigation,
  and return to the original Home route. Shared Material 3 theme is preserved.
- Prepared: HTTP dependency declaration, Android main-manifest template with
  INTERNET permission, lint configuration, Git ignore rules and 29 tests
  (21 foundation/navigation/model/list tests and eight resource detail tests).
- Implemented at source level: immutable campus resource model, three sample
  resources, selectable resource cards in the existing Home scroll view,
  and a reusable resource detail screen with constructor-based object passing.
- Pending: live API features (Lab 7), remote publication and evidence (Lab 8).
- Verification: source inspection and structural checks only. Flutter and Dart
  were not available in the source-authoring environment. Dependency resolution,
  Flutter analysis, test execution, Android compilation and runtime are unverified.

## Navigation — Lab 5

One root Navigator registers `/` and `/about`. Home opens My Profile with
`Navigator.push` and `MaterialPageRoute`; Profile returns with `Navigator.pop`
or the AppBar back control. The Drawer closes before navigating. Selecting its
current entry only closes the Drawer. About is pushed onto the existing Home
route; its Home menu entry and Go Home button pop back to that route rather
than recreating it. This preserves Home's scroll position and future API state.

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
No remote push or group contribution is claimed in Phase 7.

## Group information

- Group name: Pending actual group name.
- Members and student numbers: Pending actual roster.
- Contribution map: Pending actual assignments and completed member contributions.
- GitHub repository URL: Pending actual published repository.

## Data notice

The student identity is fictional sample information from the Midterm. Campus
resource data is illustrative, and future community profiles will be
synthetic data from the Random User API, not verified real identities. Password,
salt and hash fields will not be retained in the application model or displayed.

## Final submission

The official final ZIP must contain the complete tested Flutter project, this
completed README, required assets and an `evidence/` folder with actual running
application and GitHub screenshots. Use the instructor's group-specific filename:
`DCIT26_FINALS_CAMPUS_COMPANION_<GROUPNAME>.zip`.
This Phase 7 development package is not the official submission.
