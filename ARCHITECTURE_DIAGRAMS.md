# Architecture & Flow Diagrams - TBC Health Monitor

## 📊 Complete Authentication Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                    APP STARTUP                                  │
│                      main.dart                                  │
│            Firebase.initializeApp()                             │
│                      ↓                                          │
│                 AuthWrapper()                                   │
│                      ↓                                          │
│          Is User Logged In?                                     │
│            /                    \                               │
│          YES                    NO                              │
│           ↓                      ↓                              │
│    MainAppScreen()         AuthScreen()                         │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                   SIGN IN FLOW                                  │
│                                                                 │
│  SignInScreen                                                   │
│     ↓                                                           │
│  User enters email & password                                   │
│     ↓                                                           │
│  Click "Sign In"                                                │
│     ↓                                                           │
│  authService.signInWithEmail()                                  │
│     ├─→ Firebase Auth.signInWithEmailAndPassword()              │
│     └─→ Update lastLogin in Firestore                           │
│     ↓                                                           │
│  Success?                                                       │
│   /    \                                                        │
│ YES    NO                                                       │
│  ↓      ↓                                                       │
│ Home  Error Message                                             │
│       & Stay on Screen                                          │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                   SIGN UP FLOW                                  │
│                                                                 │
│  SignInScreen → "Sign Up"                                       │
│     ↓                                                           │
│  SignUpScreen                                                   │
│     ↓                                                           │
│  User enters email, password, confirm                           │
│     ↓                                                           │
│  Click "Continue with Email"                                    │
│     ↓                                                           │
│  Validate Inputs                                                │
│  - Email not empty                                              │
│  - Passwords match                                              │
│  - Password ≥ 6 chars                                           │
│     ↓                                                           │
│  authService.generateOTP()                                      │
│  → Random 6-digit code                                          │
│     ↓                                                           │
│  authService.sendOTPEmail()                                     │
│  → Send via Gmail SMTP                                          │
│     ↓                                                           │
│  authService.saveOTPRecord()                                    │
│  → Save to Firestore with 5-min expiry                          │
│     ↓                                                           │
│  Navigate to OTPVerificationScreen                              │
│     ↓                                                           │
│  User checks email inbox                                        │
│     ↓                                                           │
│  User enters 6-digit OTP                                        │
│     ↓                                                           │
│  Click "Verify OTP"                                             │
│     ↓                                                           │
│  authService.verifyOTP()                                        │
│  - Get OTP from Firestore                                       │
│  - Check expiry time                                            │
│  - Compare with entered OTP                                     │
│     ↓                                                           │
│  OTP Valid?                                                     │
│   /        \                                                    │
│ YES        NO                                                   │
│  ↓          ↓                                                   │
│  │      Error & Retry                                           │
│  │      or Resend OTP                                           │
│  │                                                              │
│  → authService.signUpWithEmail()                                │
│     ├─→ Firebase Auth.createUserWithEmailAndPassword()          │
│     └─→ Create user doc in Firestore                            │
│           ├─ uid, email, name, phone                            │
│           ├─ authMethod: "email"                                │
│           └─ timestamps                                         │
│     ↓                                                           │
│  Account Created ✅                                              │
│     ↓                                                           │
│  Navigate to MainAppScreen                                      │
│     ↓                                                           │
│  Auto Login                                                     │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│              GOOGLE SIGN IN/UP FLOW                              │
│                                                                 │
│  SignInScreen/SignUpScreen                                      │
│     ↓                                                           │
│  Click "Sign in/up with Google"                                 │
│     ↓                                                           │
│  authService.signUpWithGoogle()                                 │
│     ├─→ GoogleSignIn.signIn()                                   │
│     │   - Opens Google account selection                        │
│     │   - User selects account                                  │
│     │   - User approves permissions                             │
│     │                                                           │
│     └─→ Firebase Auth.signInWithCredential()                    │
│         - Uses Google tokens                                    │
│         - Auto-creates Firebase account                         │
│     ↓                                                           │
│  Create/Update User in Firestore                                │
│  - uid, email, name, displayName                                │
│  - profileImage (avatar URL)                                    │
│  - authMethod: "google"                                         │
│     ↓                                                           │
│  Success ✅                                                      │
│     ↓                                                           │
│  Navigate to MainAppScreen                                      │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│              HEALTH RECORDS MANAGEMENT                           │
│                                                                 │
│  Connected Bluetooth Device                                     │
│     ↓                                                           │
│  Sends: "36.5,72,120"                                            │
│  (Temperature, Heart Rate, BP)                                  │
│     ↓                                                           │
│  BluetoothModel receives data                                    │
│     ↓                                                           │
│  authService.saveHealthRecord(uid, temp, hr, bp)                │
│     ├─→ Create document in:                                     │
│     │   /users/{uid}/health_records/                            │
│     │                                                           │
│     └─→ Fields:                                                 │
│         ├─ temperature: "36.5"                                  │
│         ├─ heartRate: "72"                                      │
│         ├─ bloodPressure: "120/80"                              │
│         ├─ recordedAt: server timestamp (now)                   │
│         ├─ expiresAt: server timestamp (now + 5 days)           │
│         └─ timestamp: milliseconds                              │
│     ↓                                                           │
│  Document created in Firestore ✅                                │
│     ↓                                                           │
│  Firestore Auto-Deletes after 5 days (TTL)                      │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│          RETRIEVING HEALTH RECORDS                               │
│                                                                 │
│  MainAppScreen → History Tab                                    │
│     ↓                                                           │
│  authService.getHealthRecords(uid)                              │
│     ├─→ Query Firestore:                                        │
│     │   /users/{uid}/health_records/                            │
│     │   WHERE recordedAt >= (now - 5 days)                      │
│     │   ORDER BY recordedAt DESC                                │
│     │                                                           │
│     └─→ Returns: List<Map<String, dynamic>>                     │
│         └─ Array of record objects                              │
│     ↓                                                           │
│  Display in ListView                                            │
│  - Record 1: Temp 36.5°C, HR 72 BPM, BP 120/80                  │
│  - Record 2: Temp 36.3°C, HR 68 BPM, BP 118/79                  │
│  - Record 3: Temp 36.7°C, HR 75 BPM, BP 122/81                  │
│     ↓                                                           │
│  Records shown ✅                                                │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Application Architecture

```
┌────────────────────────────────────────────────────────────────┐
│                         FLUTTER APP                             │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │                      UI LAYER                             │ │
│  ├──────────────────────────────────────────────────────────┤ │
│  │                                                          │ │
│  │  auth_screen.dart          (Sign In / Sign Up UI)        │ │
│  │  ├─ SignInScreen()         (Email + Google)             │ │
│  │  └─ SignUpScreen()         (Email + OTP)                │ │
│  │                                                          │ │
│  │  otp_verification_screen.dart (OTP Entry UI)            │ │
│  │  └─ OTPVerificationScreen()                              │ │
│  │                                                          │ │
│  │  main_app_screen.dart      (Home / History / Profile)    │ │
│  │  ├─ HomeTab()              (Dashboard)                   │ │
│  │  ├─ HistoryTab()           (5-Day Records)              │ │
│  │  └─ ProfileTab()           (User Info + Logout)         │ │
│  │                                                          │ │
│  │  main.dart                 (App Entry + AuthWrapper)     │ │
│  │  └─ AuthWrapper()          (Route to Auth or Home)      │ │
│  │                                                          │ │
│  └──────────────────────────────────────────────────────────┘ │
│                            ↓                                   │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │                    SERVICE LAYER                          │ │
│  ├──────────────────────────────────────────────────────────┤ │
│  │                                                          │ │
│  │  auth_service.dart         (Auth Logic)                 │ │
│  │  ├─ generateOTP()          (6-digit generator)          │ │
│  │  ├─ sendOTPEmail()         (Gmail SMTP)                 │ │
│  │  ├─ saveOTPRecord()        (Firestore OTP)             │ │
│  │  ├─ verifyOTP()            (OTP validation)            │ │
│  │  ├─ signUpWithEmail()      (Email registration)        │ │
│  │  ├─ signInWithEmail()      (Email login)               │ │
│  │  ├─ signUpWithGoogle()     (Google auth)               │ │
│  │  ├─ saveHealthRecord()     (Store metrics)             │ │
│  │  ├─ getHealthRecords()     (Retrieve last 5 days)      │ │
│  │  ├─ deleteExpiredRecords() (Cleanup)                   │ │
│  │  └─ signOut()              (Logout)                    │ │
│  │                                                          │ │
│  └──────────────────────────────────────────────────────────┘ │
│                            ↓                                   │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │                   FIREBASE LAYER                          │ │
│  ├──────────────────────────────────────────────────────────┤ │
│  │                                                          │ │
│  │  Firebase Auth              (User Authentication)       │ │
│  │  ├─ Email/Password Auth                                │ │
│  │  ├─ Google Sign-In Auth                                │ │
│  │  └─ Session Management                                 │ │
│  │                                                          │ │
│  │  Cloud Firestore           (Data Storage)              │ │
│  │  ├─ users/                 (User documents)            │ │
│  │  ├─ otp_records/           (OTP temporary data)        │ │
│  │  └─ health_records/        (Auto-expire in 5 days)    │ │
│  │                                                          │ │
│  │  Gmail SMTP                (OTP Email Sending)         │ │
│  │  └─ Mailer package for OTP                            │ │
│  │                                                          │ │
│  └──────────────────────────────────────────────────────────┘ │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

---

## 🗄️ Firestore Database Schema

```
firestore/
│
├── users/                                (Users Collection)
│   │
│   └── {uid}/                           (User Document)
│       │
│       ├── uid                    : string
│       ├── email                  : string
│       ├── name                   : string
│       ├── phone                  : string
│       ├── profileImage           : string
│       ├── authMethod             : "email" | "google"
│       ├── createdAt              : timestamp
│       ├── lastLogin              : timestamp
│       │
│       └── health_records/                (Sub-collection)
│           │
│           └── {recordId}/                (Auto-generated ID)
│               │
│               ├── temperature        : string (e.g., "36.5")
│               ├── heartRate          : string (e.g., "72")
│               ├── bloodPressure      : string (e.g., "120/80")
│               ├── recordedAt         : timestamp
│               ├── expiresAt          : timestamp (5 days later)
│               └── timestamp          : number (ms since epoch)
│
└── otp_records/                         (OTP Temporary Data)
    │
    └── {email}/                         (OTP Document)
        │
        ├── email                   : string
        ├── otp                     : string (6 digits)
        ├── createdAt               : timestamp
        ├── expiresAt               : timestamp (5 minutes)
        ├── verified                : boolean
        └── verifiedAt              : timestamp (optional)
```

---

## 🔄 OTP Flow Sequence

```
User Request
     ↓
Generate OTP "123456"
     ↓
Send Email via Gmail SMTP
     ├─→ To: user@example.com
     ├─→ Subject: "Your OTP for TBC Health Monitor Sign Up"
     └─→ Body: "Your OTP is: 123456\n\nValid for 5 minutes."
     ↓
Save OTP Record in Firestore
     ├─→ Collection: otp_records
     ├─→ Document: user@example.com
     └─→ Fields:
         ├─ otp: "123456"
         ├─ createdAt: now
         ├─ expiresAt: now + 5 minutes
         ├─ verified: false
         └─ email: "user@example.com"
     ↓
Wait for User to Enter OTP
     ↓
User checks email
     ↓
User enters "123456" in app
     ↓
App calls verifyOTP()
     ├─→ Fetch OTP record from Firestore
     ├─→ Check if current time < expiresAt
     ├─→ Compare entered OTP with saved OTP
     └─→ Update verified: true
     ↓
OTP Verified ✅
     ↓
Create Firebase Account
     └─→ auth.createUserWithEmailAndPassword()
     ↓
Create Firestore User Document
     └─→ Save user info
     ↓
Auto-Login & Navigate to Home Screen
```

---

## 📱 UI Navigation Flow

```
                    ┌─────────────────┐
                    │   App Startup   │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │  Is Logged In?  │
                    └────┬────────┬───┘
                        YES      NO
                         ↓       ↓
                         │    ┌──────────┐
                         │    │ Sign In  │
                         │    └─┬────┬──┘
                         │      │    │
                         │   Email Google
                         │      │    │
                         │      │    └→ [Google Sign-In]
                         │      │       └→ [Home] ✅
                         │      │
                         │    ↓ [Create Account]
                         │    ┌──────────┐
                         │    │  Sign Up │
                         │    └─┬─┬──┬───┘
                         │      │ │  │
                         │    Email Google
                         │      │ │  │
                         │      │ │  └→ [Create Google Account]
                         │      │ │     └→ [Home] ✅
                         │      │ │
                         │      │ └→ [Continue with Email]
                         │      │    └→ [Send OTP]
                         │      │
                         │    ↓ [OTP Verification]
                         │    ┌──────────────────┐
                         │    │ Enter OTP Code   │
                         │    └──┬──────────┬───┘
                         │       │          │
                         │   Valid?      Invalid?
                         │       │          │
                         │       ✅         ↓
                         │       │     [Retry or Resend]
                         │       │
                         │       ↓
                         │    [Create Account]
                         │       │
                    ┌────┴───────┘
                    │
                    ↓
              ┌──────────┐
              │   HOME   │
              └────┬─────┘
                   │
        ┌──────────┼──────────┐
        ↓          ↓          ↓
    [Home]   [History]  [Profile]

    Home Tab:
    - Welcome message
    - Health metrics
    - Record button

    History Tab:
    - Last 5 days records
    - Empty state if no data

    Profile Tab:
    - User info
    - Account settings
    - Logout button
```

---

## 🔐 Security & Data Flow

```
┌─────────────────────────────────────────────────────────────┐
│                   SECURITY LAYERS                            │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. AUTHENTICATION LAYER                                   │
│     ├─ Firebase Auth handles passwords (hashed & salted)   │
│     ├─ Google OAuth 2.0 for Google Sign-In                 │
│     ├─ Session tokens (Firebase manages)                   │
│     └─ Token refresh (automatic)                           │
│                                                             │
│  2. FIRESTORE SECURITY RULES                               │
│     ├─ Rule: Only logged-in users can create               │
│     ├─ Rule: Users can only read/write their own data      │
│     ├─ Rule: OTP records accessible during signup          │
│     └─ Rules verified on server-side                       │
│                                                             │
│  3. DATA ENCRYPTION                                         │
│     ├─ Firebase: Encryption in transit (HTTPS/TLS)         │
│     ├─ Firebase: Encryption at rest                        │
│     └─ Google: Compliant with industry standards           │
│                                                             │
│  4. GMAIL OTP SECURITY                                      │
│     ├─ App Password (not account password)                 │
│     ├─ Limited scope (Mail only)                           │
│     ├─ Can be revoked anytime                              │
│     └─ OTP expires in 5 minutes                            │
│                                                             │
│  5. AUTO-DELETION                                           │
│     ├─ Health records: Auto-delete after 5 days            │
│     ├─ OTP records: Manual deletion after verification     │
│     └─ Firestore TTL policy                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📊 Data Lifecycle

```
HEALTH RECORDS:
│
├─ Created: authService.saveHealthRecord()
│   ├─ Timestamp: recordedAt = now
│   ├─ Expiry: expiresAt = now + 5 days
│   └─ Status: Active
│
├─ Days 0-5: Visible in History Tab
│   ├─ Retrieved: authService.getHealthRecords()
│   ├─ Displayed: ListView in HistoryTab
│   └─ Status: Active
│
├─ After 5 Days: Auto-deleted by Firestore
│   ├─ Condition: expiresAt < now
│   ├─ Method: Firestore TTL or deleteExpiredRecords()
│   └─ Status: Deleted

OTP RECORDS:
│
├─ Created: authService.saveOTPRecord()
│   ├─ Timestamp: createdAt = now
│   ├─ Expiry: expiresAt = now + 5 minutes
│   └─ Status: Pending Verification
│
├─ Minutes 0-5: Can be Verified
│   ├─ Check: expiresAt > now
│   ├─ Compare: entered OTP vs saved OTP
│   └─ Status: Verifiable
│
├─ After 5 Minutes: Expired
│   ├─ Check: expiresAt < now
│   ├─ Result: Verification fails
│   └─ Status: Expired
│
├─ After Verification Success: Update verified=true
│   └─ Status: Used (can be deleted)
│
└─ Option: Resend OTP creates new record
    └─ Previous record ignored
```

---

These diagrams show the complete system architecture and data flows!
