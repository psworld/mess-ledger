# Release & Play Store Preparation — Mess Ledger

## 1. Application Identity & SDK Configuration

- **App Name**: `Mess Ledger`
- **Application ID**: `com.messledger.app`
- **Version**: `1.0.0+1` (`versionCode: 1`, `versionName: "1.0.0"`)
- **Min SDK**: `24` (Android 7.0)
- **Compile SDK**: `37` (required by `flutter_local_notifications` and `androidx.core:core:1.19.0`)
- **Target SDK**: `36` (Android 16 — compliant with Google Play's current target API level policy for new apps)
- **Permissions**:
  - `CAMERA` (`android.hardware.camera` `required="false"`) — QR menu scanning only
  - `POST_NOTIFICATIONS` — optional local budget threshold alerts
  - `USE_BIOMETRIC` — optional local app lock
  - `INTERNET` — **explicitly removed** in `android/app/src/release/AndroidManifest.xml` via `tools:node="remove"`
  - `android:allowBackup="false"` and `android:fullBackupContent="false"` in `AndroidManifest.xml`

## 2. Release Signing Setup

Signing secrets are excluded from Git (`*.jks`, `*.keystore`, `android/key.properties` in `.gitignore`).
1. Copy `android/key.properties.example` to `android/key.properties`.
2. Set `storePassword`, `keyPassword`, `keyAlias`, and `storeFile` pointing to your upload keystore (`android/app/upload-keystore.jks`).
3. Build signed release artifacts:
   ```powershell
   flutter build apk --release
   flutter build appbundle --release
   ```

## 3. Google Play Data Safety Declaration Summary

- **Does the app collect or share any required user data types?**: **No** (strictly offline; no developer servers, no analytics, no ads).
- **Is all user data encrypted in transit?**: Not applicable (zero network transmission).
- **Account creation required?**: **No**.
- **Privacy Policy**: Provide hosted URL or text matching `PRIVACY_POLICY.md`.

## 4. Play Store Pre-Launch Checklist

- [x] Adaptive launcher icon (`mipmap-anydpi-v26/ic_launcher.xml`)
- [x] Target SDK 36 & Min SDK 24 configured
- [x] `INTERNET` permission absent from merged release manifest
- [x] Release signing configured with R8 shrinking/minification (`isMinifyEnabled = true`, `isShrinkResources = true`)
- [x] Verified signed release APK (`build/app/outputs/flutter-apk/app-release.apk`) and signed release AAB (`build/app/outputs/bundle/release/app-release.aab`) via `apksigner verify` and `aapt2 dump permissions`
- [x] Verified on-device integration test (`integration_test/app_workflow_test.dart`) and live release APK install/launch on physical Android device (`SM G781B`, `RZCRC01XY7E`)
- [x] Privacy Policy & Data Safety documentation prepared
- [x] Capture phone store listing screenshots (`store_assets/screenshots/`), `512×512` icon (`store_assets/icon_512x512.png`), `1024×500` feature graphic (`store_assets/feature_graphic_1024x500.png`), HTML Privacy Policy (`docs/privacy.html`), and Play Console submission guide (`store_assets/PLAY_STORE_LISTING.md`)
- [ ] Host `docs/privacy.html` at a public HTTPS URL and complete manual Play Console account submission / closed testing track upload (`build/app/outputs/bundle/release/app-release.aab`)

## 5. Free (\$0) Distribution via GitHub Releases, Obtainium, and F-Droid / IzzyOnDroid

1. **Create an empty GitHub repository** (for example `https://github.com/<your-username>/mess-ledger`) with MIT [LICENSE](LICENSE) and [fastlane/metadata/android/en-US/](fastlane/metadata/android/en-US/) already included.
2. **Push commits and tag `v1.0.0`**:
   ```powershell
   git remote add origin https://github.com/<your-username>/mess-ledger.git
   git push -u origin main
   git push origin v1.0.0
   ```
3. **Create a GitHub Release for tag `v1.0.0`** and attach the files in `release_artifacts/v1.0.0/`:
   - `mess-ledger-v1.0.0-arm64-v8a.apk` (recommended smaller download for modern phones)
   - `mess-ledger-v1.0.0-armeabi-v7a.apk` (32-bit Android phones)
   - `mess-ledger-v1.0.0-universal.apk` (works on any Android ABI)
   - `mess-ledger-v1.0.0-x86_64.apk` (emulators / x86_64 devices)
   - `SHA256SUMS.txt` (SHA-256 checksums for verification)
4. **Enable GitHub Pages (optional, \$0):** In repository **Settings → Pages**, deploy from `main` branch `/docs` folder to host [docs/privacy.html](docs/privacy.html) at an HTTPS URL.
5. **Updates & Store Discovery (\$0):**
   - Users can add your GitHub repository URL to **Obtainium** to receive automatic updates from GitHub Releases.
   - Because [LICENSE](LICENSE) and [fastlane/metadata/android/en-US/](fastlane/metadata/android/en-US/) are ready, you can also submit your repository URL to **IzzyOnDroid** or **F-Droid** for free open-source store distribution.
