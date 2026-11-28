# Google Play Release Checklist — FacePay

This guide outlines the exact, step-by-step instructions for submitting **FacePay** (`com.facepay.app.facepay`) to the Google Play Console.

---

## Pre-Requisites Checklist

- [x] Flutter SDK 3.24+ / Dart 3.5+ installed
- [x] Signed Android App Bundle (AAB) generated at `build/app/outputs/bundle/release/app-release.aab`
- [x] Upload Keystore secured at `android/app/facepay-upload.jks` (alias: `facepay-upload-key`)
- [x] Target SDK set to 36 (Android 16) satisfying Google Play requirements
- [x] Live Privacy Policy URL: `https://facepayapplication1.vercel.app/privacy-policy`
- [x] Live Account Deletion URL: `https://facepayapplication1.vercel.app/account-deletion`
- [x] Store Listing Assets (512x512 icon, 1024x500 feature graphic, 4 screenshots in `play_store_assets/`)
- [x] Automated tests passing: 23/23 passed (`flutter test`)
- [x] Static analysis clean: 0 issues (`flutter analyze`)

---

## Step 1: Create Application in Google Play Console

1. Log in to [Google Play Console](https://play.google.com/console).
2. Click **Create app**.
3. Enter Details:
   - **App name:** `FacePay`
   - **Default language:** `English (United States)` or `English (India)`
   - **App or game:** `App`
   - **Free or paid:** `Free`
4. Accept Developer Program Policies and US export laws, then click **Create app**.

---

## Step 2: Set Up App Content Declarations

Navigate to **Policy & Programs → App content**:

### 1. Privacy Policy
- Paste URL: `https://facepayapplication1.vercel.app/privacy-policy`
- Click **Save**.

### 2. App Access (Reviewer Instructions)
- Select: **All or some functionality is restricted**.
- Click **Add instructions**:
  - Name: `Demo & Reviewer Access`
  - Username / Phone: `reviewer@facepay.test` (or use **One-Click Demo Sign-In**)
  - Password: `N/A - Tap 'One-Click Demo Sign-In' on the initial Sign In screen`
  - Notes: `FacePay launches directly on the Email Sign-In screen. Reviewers can enter any valid email + password (display name is derived from the email) or tap 'One-Click Demo Sign-In' to enter the dashboard with a mock wallet pre-funded with ₹25,000. In-app facial verification challenges can be tested with real camera blinks or simulated using the 'Pass'/'Fail'/'Timeout' evaluator controls.`
- Click **Save**.

### 3. Ads
- Select: **No, my app does not contain ads**.
- Click **Save**.

### 4. Content Rating (IARC)
- Enter email: `adityaveena1@gmail.com`
- Category: **Utility, Productivity, Communication, or Other**
- Violence / Sexual content / Controlled substances: Select **No** to all questions.
- Financial transactions: Select **Yes** (utility/simulation wallet).
- Save questionnaire and calculate rating (will receive PEGI 3 / Everyone rating).

### 5. Target Audience and Content
- Target age: **18 and over** (financial / payment verification app).
- Appeals to children: **No**.
- Click **Save**.

### 6. Data Safety Questionnaire
Refer to the complete worksheet in `docs/privacy_and_data_safety.md`.
- Data collected: **Personal Info (Name, Email - Optional for authentication)**.
- Financial info: **Financial logs (Transaction amounts, IDs - Optional for audit trail)**.
- Biometric data: **NO (All face processing is 100% on-device in volatile RAM; zero biometric storage or transmission)**.
- Data shared with third parties: **No**.
- Security practices: **Data encrypted in transit (HTTPS/TLS)**, **Account deletion request mechanism provided**.

### 7. Account Deletion URL
- Select: **Yes, users can create accounts and request deletion**.
- In-app deletion: Select **Yes, users can delete their account within the app (Profile → Delete Account)**.
- External web deletion URL: `https://facepayapplication1.vercel.app/account-deletion`
- Click **Save**.

### 8. Financial Features Declaration
- Select **Personal finance / digital wallet demonstration**.
- Specify that simulated demo balances are clearly badged (`DEMO WALLET`) and do not process real bank transfers without authorized bank integration.

---

## Step 3: Set Up Store Listing

Navigate to **Grow → Store presence → Main store listing**:
- **App name:** `FacePay`
- **Short description (80 chars):** `Secure biometric payment verification app with on-device facial liveness.`
- **Full description:** Copy text from `play_store_assets/PLAY_STORE_SUBMISSION_GUIDE.md`.
- **App icon:** Upload `play_store_assets/icon_512.png` (512×512 PNG, 32-bit color).
- **Feature graphic:** Upload `play_store_assets/feature_graphic_1024x500.png` (1024×500 PNG).
- **Phone screenshots:** Upload the 4 preview images from `play_store_assets/`.

---

## Step 4: Upload Android App Bundle (Release Track)

1. Navigate to **Release → Testing → Closed testing** (or **Internal testing**).
2. Click **Create new release**.
3. Upload `build/app/outputs/bundle/release/app-release.aab`.
4. Play App Signing: Click **Use Google-generated key** (or let Play manage upload key).
5. Enter Release notes:
   ```
   Initial release of FacePay (v1.0.0).
   - High-value biometric security threshold (> ₹500)
   - On-device facial liveness challenge (Google ML Kit)
   - Zero-cloud biometric privacy guarantee
   - Demonstration wallet and transaction history
   ```
6. Click **Next** and review release warnings (ensure 0 errors).
7. Click **Save** and **Start rollout to Closed testing**.
