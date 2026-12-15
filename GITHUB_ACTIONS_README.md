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


## اصلاحات نسخه رفع خطا
- رفع استفاده نادرست از `const` در صفحه جزئیات و کارت پوستر
- انتقال `palette` و `layout` به محدوده درست در کارت پوستر
- اصلاح نوع `CardThemeData` و `WidgetStateProperty` برای Flutter جدید
- تولید پوشه Android در workflow، اگر در مخزن موجود نباشد
- هشدارهای info و warning مانع CI نمی‌شوند؛ خطاهای واقعی همچنان build را متوقف می‌کنند.
