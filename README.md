# CineVault — Fresh Flutter Starter

A clean Flutter project scaffold for a cinematic movie / TV tracking app.

## Included screens
- Home: TMDB trending, popular movies, popular TV
- Discover: multi-search
- Details: poster/backdrop, overview, rating, save action
- My List: in-memory saved titles (persistence is a next step)
- Profile: starter settings/account menu

## Visual system
- Deep midnight background
- Metallic gold and neon purple accents
- Animated poster entrance (fade + slide)
- Press feedback (scale + glow)
- Hero panel and horizontal poster rails

## Setup on Windows
1. Install Flutter SDK and Android Studio / Android SDK.
2. Extract this ZIP.
3. Open the extracted `CineVault_Fresh_Flutter` folder in VS Code or Android Studio.
4. In a terminal inside the folder run:
   ```bash
   flutter create . --platforms=android,windows,ios
   flutter pub get
   ```
   If prompted about overwriting platform files, back up first. This command creates the platform folders; it does not replace the Dart files in `lib/`.
5. Get a TMDB API key from https://www.themoviedb.org/settings/api.
6. Run:
   ```bash
   flutter run --dart-define=TMDB_API_KEY=YOUR_TMDB_API_KEY
   ```

## GitHub
Create a new empty GitHub repository named `CineVault`, then from this project folder:
```bash
git init
git add .
git commit -m "Initial CineVault Flutter app"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/CineVault.git
git push -u origin main
```

## Important limitations of this first build
- This is a functional starter, not a finished production release.
- The My List currently lives in memory and will reset when the app restarts.
- Login, cloud sync, subscriptions, ad SDKs, admin panel, offline downloads, and full episode tracking are not implemented yet.
- TMDB key is passed with `--dart-define` for local development. For a public production app, do not treat a client-side key as secret; use a backend/proxy and follow TMDB attribution and usage terms.
- If TMDB fails to connect in your network, the UI will show the error. A backend proxy or network configuration may be needed depending on your region/provider.


## Language settings
- Added a searchable ISO-style language catalogue (184 language codes).
- Language names are shown in English and their native writing systems.
- Selected language code is persisted locally with `shared_preferences`.
- RTL script direction is previewed for Persian, Arabic, Hebrew, Urdu and related languages.

Important: the language preference selector is implemented, but full app-wide translation is not yet complete. Each screen's UI strings still need localization resources (ARB files / Flutter gen-l10n) before changing the setting translates every screen. ISO 639-1 does not represent every spoken language, regional variant or dialect.


## 10 built-in visual themes

Open **Profile → Settings → Appearance & Themes** to switch between ten palettes:
1. Midnight Gold
2. Neon Galaxy
3. Arctic Blue
4. Crimson Cinema
5. Emerald Noir
6. Rose Gold
7. Cyberpunk
8. Ocean Teal
9. Silver Screen
10. Sunset Ember

The selected theme is saved locally with SharedPreferences and restored at the next launch.


## Theme layouts (not color-only)

Each of the ten themes now changes component presentation as well as colors:
- Midnight Gold: cinematic horizontal poster rails and premium hero panel.
- Neon Galaxy: glowing poster grid and neon section styling.
- Arctic Blue: clean three-column discovery grid and compact hero.
- Crimson Cinema: dramatic oversized spotlight carousel.
- Emerald Noir: compact editorial title rows.
- Rose Gold: soft rounded editorial cards and taller feature panel.
- Cyberpunk: sharp-edged neon two-column grid and custom capsule navigation.
- Ocean Teal: wider poster cards for immersive browsing.
- Silver Screen: minimalist compact list presentation.
- Sunset Ember: ticket-inspired cards and custom navigation.

Poster corner geometry, card borders/glows, section layout, hero composition, navigation treatment,
and detail-page accents respond to the active theme. Selection remains stored locally.
