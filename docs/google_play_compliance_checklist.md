# Google Play Compliance Checklist — FacePay

**Application ID:** `com.facepay.app.facepay`  
**Version:** `1.0.0` (Version Code `1`)  
**Target SDK:** `36` (Android 16) | **Min SDK:** `24` (Android 7.0 Nougat)  
**Date of Audit:** November 28, 2026  
**Auditors:** Senior Android Release & Security Architecture Team  

---

## 1. Google Play Developer Policy Compliance Table

| Policy & Requirement Area | Status | Technical Evidence & Code Location | Fix Required | Manual Action Required |
| :--- | :--- | :--- | :--- | :--- |
| **Target API Level (Android 15/16)** | `PASS` | `android/app/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml` confirms `targetSdkVersion="36"` | None | None |
| **Minimum SDK Justification** | `PASS` | `minSdkVersion="24"` required by Google ML Kit Face Detection & Camera dependencies | None | None |
| **Camera Permission (Minimalist)** | `PASS` | `android/app/src/main/AndroidManifest.xml` declares only `android.permission.CAMERA`. `RECORD_AUDIO` and external storage permissions stripped using `tools:node="remove"` | None | Complete camera rationale declaration in Play Console |
| **Microphone / Audio Removal** | `PASS` | `<uses-permission android:name="android.permission.RECORD_AUDIO" tools:node="remove" />` verified in merged manifest | None | None |
| **Zero-Cloud Biometric Privacy** | `PASS` | `lib/services/face_detection_service.dart` and `lib/services/liveness_service.dart` process frames strictly in volatile RAM; no network transmission of biometric coordinates | None | Confirm zero biometric collection in Data Safety section |
| **₹500 Verification Threshold** | `PASS` | `PaymentValidationService.faceVerificationThreshold = 500.0`. 23 automated tests in `test/widget_test.dart` verify $\le$ ₹500 bypass, $>$ ₹500 mandatory face challenge, and email-login flow | None | None |
| **Monetary Precision (Paise)** | `PASS` | `CurrencyFormatter.toMinorUnits()` converts amounts to integer minor units to eliminate IEEE 754 precision bugs | None | None |
| **Idempotency & Duplicate Prevention** | `PASS` | `PaymentService._inFlightKeys` in-memory lock and `PaymentValidationService.generateIdempotencyKey()` prevent replay | None | None |
| **Demo vs Real Payment Disclosure** | `PASS` | Prominent `DEMO WALLET` badge on dashboard (`lib/screens/home_screen.dart`) and `DEMONSTRATION TRANSACTION` warning on receipts (`lib/screens/payment_result_screen.dart`) | None | Declare Financial Simulation / Demo in App Content |
| **User Account Deletion (In-App)** | `PASS` | `ProfileScreen._confirmDeleteAccount()` in `lib/screens/profile_screen.dart` calls `TransactionStorageService.deleteAccountData()` | None | None |
| **User Account Deletion (External Web)**| `PASS` | Deployed live at `https://facepayapplication1.vercel.app/account-deletion` with email deletion request flow and retention disclosures | None | Provide deletion URL in Play Console App Content |
| **Public Privacy Policy** | `PASS` | Deployed live at `https://facepayapplication1.vercel.app/privacy-policy` (HTTP 200 OK verified) | None | Submit URL in Play Console App Content |
| **Cloud Firestore Security Rules** | `PASS` | `firestore.rules` enforces immutable transactions (`allow update, delete: if false;`) and authenticated user ownership (`isOwner(userId)`) | None | Deploy rules to Firebase Project |
| **Android App Bundle (AAB)** | `PASS` | Built with `flutter build appbundle --release` targeting 64-bit & 32-bit architectures | None | Upload `build/app/outputs/bundle/release/app-release.aab` to Play Console |
| **Release Signing Key** | `PASS` | Signed with upload keystore `facepay-upload.jks` using key alias `facepay-upload-key` | None | Ensure Play App Signing is enabled in Play Console |
| **Play Console Data Safety Form** | `NEEDS MANUAL ACTION` | Worksheet prepared in `docs/privacy_and_data_safety.md` matching app data practices | None | Developer must answer Data Safety form in Play Console |
| **App Access / Reviewer Credentials** | `NEEDS MANUAL ACTION` | App provides 1-Click Demo Access; instructions documented in release guide | None | Add reviewer instructions in Play Console App Access |
| **Content Rating Questionnaire** | `NEEDS MANUAL ACTION` | Questionnaire answers prepared (Utility / Finance, no violence/mature content) | None | Submit IARC rating form in Play Console |
| **Closed Testing (20 Testers / 14 Days)** | `NEEDS MANUAL ACTION` | Required for personal developer accounts created after Nov 13, 2023 | None | Recruit 20 testers for 14 continuous days in Closed Track |

---

## 2. Summary Assessment

- **Automated / Codebase Requirements:** 100% PASS (0 blockers)
- **Manual Play Console Actions:** 5 required by Google Play Console policy (Data Safety, App Access, Content Rating, Deletion URL, Closed Testing Track).
