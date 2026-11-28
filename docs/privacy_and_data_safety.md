# Privacy and Data Safety Documentation — FacePay

**Application ID:** `com.facepay.app.facepay`  
**Privacy Policy URL:** [https://facepayapplication1.vercel.app/privacy-policy](https://facepayapplication1.vercel.app/privacy-policy)  
**Account Deletion URL:** [https://facepayapplication1.vercel.app/account-deletion](https://facepayapplication1.vercel.app/account-deletion)  
**Policy Status:** Active, Publicly Reachable (HTTP 200 OK)  

---

## 1. Zero-Cloud Biometric Privacy Architecture

FacePay is built on a privacy-preserving foundation: **Biometrics never leave the device.**

```
[User Front Camera] 
        │
        ▼ (Volatile Frame Memory)
[Google ML Kit On-Device Detector]
        │
        ├── Analyzes Eye-Open Probability (Blink)
        ├── Analyzes Head Euler-Y Angle (Turn)
        ▼
[Liveness Heuristic Result: Pass/Fail] (Boolean Token)
        │
        ├── Raw image plane buffers discarded immediately
        ├── Zero facial landmarks/coordinates saved to disk
        ▼
[Payment Workflow Engine] (Token validated locally)
```

### Verified Privacy Assertions:
1. **Zero Biometric Uploads:** No camera frames, video streams, or facial geometry coordinates are transmitted to Firebase, Google Cloud, or third-party servers.
2. **Zero Biometric Persistence:** The app never saves facial pictures or video files to internal or external device storage.
3. **No Hidden Background Capture:** Camera streaming starts only when the user explicitly reaches the Face Verification screen for a transaction > ₹500, and is terminated immediately on challenge completion, timeout, cancellation, or error.

---

## 2. Google Play Console Data Safety Questionnaire Worksheet

Use this worksheet to complete the **Data safety** section in Google Play Console:

### Overview Questions
- **Does your app collect or share any of the required user data types?**  
  👉 **Yes** (Authentication info & transaction metadata).
- **Is all of the user data collected by your app encrypted in transit?**  
  👉 **Yes** (All cloud communications with Firebase use HTTPS / TLS 1.3 encryption).
- **Do you provide a way for users to request that their data be deleted?**  
  👉 **Yes** (Both in-app under Profile → Delete Account, and externally via the Account Erasure Web Portal).

---

### Data Collection & Usage by Category

| Data Type | Collected? | Shared? | Processing Purpose | Ephemeral? | Optional / Required? |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Personal Info → Name** | Yes | No | Account management & demo display | No | Optional (guest login supported) |
| **Personal Info → Email Address** | Yes | No | User authentication & account management | No | Optional (1-Click demo supported) |
| **Personal Info → User IDs** | Yes | No | Account identification | No | Optional |
| **Financial Info → Purchase History** | Yes | No | User transaction log & history display | No | Required for payment functionality |
| **Photos and Videos** | **NO** | **NO** | N/A (Camera frames processed in volatile RAM only; never collected or stored) | Yes | N/A |
| **Biometric Info** | **NO** | **NO** | N/A (Google Play defines biometrics collection as stored/transmitted data. FacePay processes heuristics locally in RAM and discards them) | Yes | N/A |
| **Device or other IDs** | Yes | No | Fraud prevention & app integrity | No | Required |
| **App Performance / Diagnostics** | Yes | No | Crash logging & app performance | No | Optional |

---

## 3. Third-Party SDK Audit

| Library / SDK | Version | Data Processed | Network Transmission | Compliance Status |
| :--- | :--- | :--- | :--- | :--- |
| **Google ML Kit Face Detection** | `0.14.0` | Camera image planes | **None** (Executes completely on-device) | ✅ Safe (Zero-cloud) |
| **Flutter Camera Plugin** | `0.12.0+2` | Device video frames | **None** (Local frame streaming only) | ✅ Stripped audio permission |
| **Mobile Scanner** | `7.5.0` | Camera image planes | **None** (Local barcode detection) | ✅ Safe (Zero-cloud) |
| **Cloud Firestore** | `7.1.0` | Transaction metadata, balance | Transmits via TLS to Firebase | ✅ Secured with `firestore.rules` |
| **SharedPreferences** | `2.5.6` | Settings, wallet balance | **None** (Local device flash storage) | ✅ Wiped on Account Deletion |

---

## 4. User Rights & Account Deletion Policy

Users can request data deletion through two pathways:
1. **In-App Immediate Erasure:** Navigating to `Profile → Delete Account` wipes all SharedPreferences keys, cached transaction history, reward streaks, and credentials instantly.
2. **Web Portal Request:** Users can visit [https://facepayapplication1.vercel.app/account-deletion](https://facepayapplication1.vercel.app/account-deletion) or email `adityaveena1@gmail.com`. Deletion requests are confirmed and executed within 7 business days.
3. **Statutory Retention Notice:** Under applicable anti-fraud and financial audit compliance regulations, confirmed payment records may be retained for lawful audit periods before permanent purging.
