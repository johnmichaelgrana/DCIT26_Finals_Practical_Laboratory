# Campus Companion: Connected Campus Hub

DCIT 26 — Application Development and Emerging Technologies | Finals Practical

A Flutter and Dart application built around Laboratory Activities 5–8: built-in
navigation, structured campus resources and selected-object details, generated
community profiles from the Random User API, and Git/GitHub version control.
The design and fictional student identity are adapted from the Midterm Student Hub.

## Development status — Phase 13 integrated source handoff

All five screens and the Lab 5–7 application requirements are represented in
source: Home, My Profile, About, Resource Detail and Community Profile Detail.
The app uses one root Navigator, shared Material 3 styling, local resource data
and a separate asynchronous community-profile component. The Phase 12 audit
and all 78 prepared automated tests are preserved in the application and test
source without changes. The separate technical audit report remains available
in the Phase 12 archive and Git history, rather than in this handoff project.

Pending: SDK-generated Android platform files, dependency resolution, Flutter
analysis, automated test execution, Android runtime and live API verification,
GitHub publication, actual group information and submission evidence.
This is a source-integration package, not a verified runnable Android project.
No Flutter or Dart SDK was available in the source-development environment.

## Navigation — Lab 5

One root Navigator registers `/` and `/about`. Home opens My Profile with
`Navigator.push` and `MaterialPageRoute`; Profile returns with `Navigator.pop`
or the AppBar back control. The Drawer closes before navigating. Selecting its
current entry only closes the Drawer. About is pushed onto the existing Home
route; its Home menu entry and Go Home button pop back to that route rather
than recreating it. This preserves Home's route and API state, with scroll offset retained when
content dimensions remain unchanged.

## Campus resources — Lab 6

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
original Home and its scroll position when content dimensions remain unchanged. No new data is fetched or hard-coded
inside the detail screen. The prepared tests verify all three selections,
return paths and responsive layouts.

## Community profile — Lab 7

`RandomUserService` performs an HTTPS GET at `https://randomuser.me/api` with
one result and top-level field filtering. Its default timeout is 15 seconds.
The response status, JSON structure, results and essential name/image fields
are checked before a typed `RandomUser` is returned. Network image URLs must
use HTTPS and may not contain embedded credentials. Missing individual detail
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
request is necessary. Integrated tests additionally exercise the service-to-widget path with MockClient,
all five screens, offline navigation, retry and a pending request across routes.
Avatar tests inspect the image configuration and builder
behavior; real network image loading is still unverified. All tests are prepared,
not executed here. Live API behavior and Android permissions must be verified
in the group's Flutter environment.

## Setup and run (for the group's Flutter development environment)

Extract `Campus_Companion_Finals_Integrated.zip`. It contains the
`campus_companion_finals/` source folder and a sibling Git history bundle.
Use a fresh Flutter project as required by the instructor. The declared minimum
SDK constraints are Dart 3.2 and Flutter 3.16; compatibility and dependency
resolution have not been tested here.

1. In a separate workspace, create a new Flutter Android project (not over
   the extracted source or the Midterm project):
   `flutter create --platforms=android campus_companion_finals`
2. Replace the generated starter `lib/`, `test/`, `pubspec.yaml`,
   `analysis_options.yaml` and `README.md` with the supplied versions.
   Replace the starter directories, rather than leaving old tests alongside
   the supplied tests. Keep the SDK-generated Android files and `.metadata`.
   Merge the supplied `.gitignore` with the generated rules.
3. In the generated `android/app/src/main/AndroidManifest.xml`, ensure the
   following permission appears exactly once as a direct child of `manifest`,
   outside `application`:
   `<uses-permission android:name="android.permission.INTERNET" />`.
   Set the application label to `Campus Companion`. The supplied manifest is
   only a reference overlay: do not overwrite the generated activity, themes,
   resources or embedding attributes. Keep the SDK-generated Gradle files.
4. From the integrated project root, run `flutter pub get`, `flutter analyze`,
   `flutter test`, and `flutter run` with an Android device or emulator selected.
   Keep the generated `pubspec.lock` in the repository and final submission.

## Version control — Lab 8

The sibling `Campus_Companion_Finals_Phase_13.bundle` contains the complete
local source-development Git history, including the Phase 13 handoff commit.
It is optional to import, but preserve genuine development history and record
actual group contributions. It contains no GitHub remote publication evidence.

To retain this history, clone the bundle from the extracted ZIP's outer folder
into a new, unused workspace path, for example:

```sh
git clone -b main Campus_Companion_Finals_Phase_13.bundle ../campus_companion_finals_working
```

In this alternative workflow, create the fresh Flutter project separately as
in step 1 above, then copy the SDK-generated Android scaffolding, `.metadata`
and other required platform configuration into the cloned working tree. Keep
its supplied `lib/`, `test/`, YAML files and README. Merge ignore rules and the
manifest permission as in steps 2–3. Do not copy the fresh project's `.git`
folder or overwrite the cloned repository's `.git` directory. Run step 4 from
the integrated clone and commit the real scaffolding and integration changes.
The clone's `origin` initially points to the local bundle, not GitHub.

For a new group-managed repository, use `git init` only if no repository
exists. In either workflow, use the actual contributor's configured Git
identity and check `git status`, `git remote -v`, and staged files before
committing. Record genuine member contributions and meaningful commits.
Do not stage signing keys, credentials, build outputs or the handoff bundle.
Create the group's actual GitHub repository with instructor-directed visibility;
add its remote or replace the bundle remote as appropriate, push, and verify
the latest commit and project files on GitHub. No remote push or individual
group contribution is claimed in this handoff.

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
This Phase 13 development handoff is not the official submission. Exclude the
handoff bundle and local Git metadata from the final submission ZIP; preserve
the actual history in Git and the required screenshots in `evidence/`. If a
documented service or network interruption prevents pushing, retain the local
commits and include local history evidence and an explanation here, then push
when connectivity returns as directed by the instructor.
