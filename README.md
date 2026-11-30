# OrderPulse - Android app

Your OrderPulse HTML app wrapped as a native Android app with Capacitor.
Your data stays on the phone (app storage). Use Backup > Download JSON regularly.

## Easiest way to get the APK (no Android Studio, no coding)

1. Create a free account on github.com and make a **new private repository**.
2. Upload everything in this folder to it (drag and drop in the browser works;
   make sure the hidden `.github` folder is included).
3. Open the repo > **Actions** tab > **Build OrderPulse APK** > **Run workflow**.
4. After ~5-8 minutes open the finished run and download **OrderPulse-debug-apk**
   (a zip containing `app-debug.apk`).
5. Copy `app-debug.apk` to your phone, tap it, and allow "Install unknown apps"
   when asked.

## Or build on your PC (Android Studio)

```
npm install
npx cap add android
./apply-icons.sh        # Windows: copy resources/mipmap-* into android/app/src/main/res/
npx cap sync android
npx cap open android    # then Build > Build APK(s)
```
Needs Node 20+, JDK 21 and Android Studio.

## No-build alternative: install as a web app (PWA)

Host the `www/` folder on any HTTPS site (e.g. GitHub Pages), open it in Chrome
on Android, menu > **Install app**. It works offline after the first load.

## Notes
- Live prices: inside the app, Yahoo Finance is called directly (no proxy), which is
  more reliable than the browser version.
- Backup: "Download JSON Backup" opens the Android share sheet (save to Drive, send on WhatsApp).
- The app ID is `in.orderpulse.app` (change in `capacitor.config.json` before the first build if you want).
- This is a debug-signed APK, fine for personal use. For Play Store you need a release build and signing key.
- The Print / PDF button in Reports may not work inside the Android WebView; use the
  WhatsApp copy summary instead.
