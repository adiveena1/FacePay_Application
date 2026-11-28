# Android Release Build Report — FacePay

**Generated Artifact:** Signed Android App Bundle (AAB)  
**Artifact Path:** `build/app/outputs/bundle/release/app-release.aab`  
**Secondary Artifact:** Signed Release APK (`build/app/outputs/flutter-apk/app-release.apk`)  
**Date of Build:** November 29, 2026  
**Signing Configuration:** Valid Release Upload Keystore Verified  

---

## 1. Technical Build Specifications

| Parameter | Value | Verification Source |
| :--- | :--- | :--- |
| **Application ID / Package** | `com.facepay.app.facepay` | `android/app/build.gradle.kts` |
| **Version Name** | `1.0.0` | `pubspec.yaml` & `local.properties` |
| **Version Code** | `1` | `pubspec.yaml` & `local.properties` |
| **Target SDK Version** | `36` (Android 16) | `build/app/intermediates/merged_manifest/...` |
| **Compile SDK Version** | `36` (Android 16) | Flutter Gradle Plugin |
| **Minimum SDK Version** | `24` (Android 7.0 Nougat) | Required by Google ML Kit |
| **Java Compatibility** | Java 17 | `compileOptions` & `kotlinOptions` in `build.gradle.kts` |
| **Kotlin Version** | `2.2.20` | `android/settings.gradle.kts` |
| **Android Gradle Plugin** | `8.11.1` | `android/settings.gradle.kts` |

---

## 2. Release Signing Inspection

- **Keystore File:** `android/app/facepay-upload.jks`
- **Key Alias:** `facepay-upload-key`
- **Key Store Type:** Java Keystore (JKS)
- **Signing Property Reference:** `android/key.properties` (secured; not committed to VCS)
- **Play App Signing Readiness:** Confirmed. Ready to be uploaded to Google Play Console with Google-managed app signing.

---

## 3. Merged Android Manifest Permissions Audit

```xml
<!-- Retained Essential Permissions -->
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

<!-- Stripped Unnecessary Transitive Permissions (tools:node="remove") -->
<uses-permission android:name="android.permission.RECORD_AUDIO" tools:node="remove" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" tools:node="remove" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" tools:node="remove" />
```

- **Sensitive Permissions Requested:** Only `CAMERA` (justified for QR scanning and face verification).
- **Microphone / Audio Access:** 100% removed.
- **External Storage Access:** 100% removed.

---

## 4. Verification Check Commands & Outcomes

1. **Static Analysis:**
   ```bash
   flutter analyze
   ```
   *Result:* **No issues found!** (0 errors, 0 warnings, 0 hints).

2. **Automated Unit & Widget Testing:**
   ```bash
   flutter test
   ```
   *Result:* **23/23 tests passed cleanly** (covers ₹500 boundary, paise conversion, VPA regex, idempotency, timeout, email-derived authentication display name, and account deletion).

3. **Code Formatting:**
   ```bash
   dart format lib test
   ```
   *Result:* All Dart files conform strictly to formatting standards.
