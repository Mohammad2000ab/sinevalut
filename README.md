# CineVault — Premium Reference UI Build

This version redesigns the mobile app around the supplied visual reference:

- Bright pearl-white Home, Library and Profile screens with thin gold accents.
- Cinematic dark Search and media-detail experiences.
- A five-item bottom dock: Home, Library, Search, Download and Profile, with a raised central Search control.
- Home hero banner uses TMDB backdrop art, followed by Trending, Popular Movies, Popular Series and Continue Watching sections.
- Library displays items saved from the Details screen; poster cards open the media detail page.
- Profile links to the existing Settings center, including Appearance, Language and TMDB API setup.
- Existing ten theme choices and TMDB API key storage/testing are retained.
- CineVault launcher icon asset is used in the app header and configured for Android, iOS, Web and Windows icon generation.

## TMDB setup

Open **Profile → Settings → API Setup**, enter your TMDB API key and run **Test Connection**. The app stores the key locally on the device. For a public production release, move API access behind a backend/proxy rather than shipping a private key inside the client.

You can also provide a key during build:

```bash
flutter build apk --release --dart-define=TMDB_API_KEY=YOUR_TMDB_KEY
```

## Build locally

```bash
flutter pub get
dart run flutter_launcher_icons
flutter run
```

For Android:

```bash
flutter build apk --release
```

## GitHub Actions

The included `.github/workflows/flutter-ci.yml` analyzes the project and builds Android and Windows artifacts. Add a repository secret named `TMDB_API_KEY` if you want the key injected at build time. The app can also be configured from its Settings screen at runtime.

> The Flutter SDK is not available in the authoring environment used to prepare this ZIP. Run GitHub Actions to perform the actual Flutter analyzer and release build; do not treat the ZIP creation itself as a successful Flutter build test.
