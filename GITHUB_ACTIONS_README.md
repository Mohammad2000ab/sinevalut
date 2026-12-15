# CineVault


## GitHub Actions workflows

The repository includes `.github/workflows/flutter-ci.yml`.
GitHub Actions runs Flutter dependency installation and static analysis on pushes and pull requests,
then builds an Android release APK and a Windows release when the checks pass.

To enable TMDB requests in CI builds, add a repository Actions secret named `TMDB_API_KEY`
under **Settings → Secrets and variables → Actions**. The app can still compile without it,
but TMDB-backed content will not load until a valid API key is configured.

To retrieve build outputs, open the repository's **Actions** tab, select the completed workflow run,
and download the `cinevault-android-apk` or `cinevault-windows-build` artifact.


The workflow also generates CineVault launcher icons from `assets/icon/cinevault_icon.png` before Android and Windows release builds.
