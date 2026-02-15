# Firebase Setup Guide for TBC Health Monitor

## Overview

This app implements:

- **Sign-In System**: Email/Password and Google Sign-In
- **Email OTP Verification**: 6-digit OTP sent via Gmail (5-minute expiry)
- **Firebase Authentication**: For user account management
- **Cloud Firestore**: Stores health records for 5 days
- **Auto-deletion**: Records expire after 5 days automatically

---

## Step 1: Firebase Project Setup

### 1.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter project name: `tbc_health_monitor`
4. Continue and create project

### 1.2 Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Enable these sign-in methods:
   - **Email/Password** ✓
   - **Google** ✓

### 1.3 Enable Firestore

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Select **Production mode**
4. Choose region (e.g., `us-central1`)

### 1.4 Firestore Security Rules

Copy these rules to allow authentication:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
      allow create: if request.auth.uid != null;

      match /health_records/{document=**} {
        allow read, write: if request.auth.uid == uid;
      }
    }
    match /otp_records/{email} {
      allow write: if true;
      allow read: if true;
    }
  }
}
```

---

## Step 2: Download Firebase Config Files

### 2.1 Android Setup

1. Go to Project Settings
2. Add Android app with package name: `com.example.tbc_therma_bio_checker`
3. Download `google-services.json`
4. Place it in: `flutter_tbc_app_final/android/app/`

### 2.2 iOS Setup (if needed)

1. Add iOS app with bundle ID
2. Download `GoogleService-Info.plist`
3. Place in Xcode project

---

## Step 3: Gmail OTP Configuration

### 3.1 Create Gmail App Password

1. Go to [Google Account Security](https://myaccount.google.com/security)
2. Enable **2-Step Verification** (if not already)
3. Go to **App passwords**
4. Select `Mail` and `Windows Computer`
5. Generate app password

### 3.2 Update AuthService

In `lib/services/auth_service.dart`, replace:

```dart
String username = 'your_email@gmail.com';
String password = 'your_app_password'; // App password from step 3.1
```

With your actual Gmail credentials.

---

## Step 4: Google Sign-In Setup

### 4.1 Android Configuration

1. In Firebase Console, go to Authentication > Google
2. Copy the "Web Client ID"
3. Update `android/app/build.gradle`:

```gradle
dependencies {
    // ... existing dependencies
    implementation 'com.google.android.gms:play-services-auth:20.7.0'
}
```

### 4.2 iOS Configuration (if needed)

1. Get iOS Client ID from Firebase
2. Add to `ios/Runner/Info.plist`

---

## Step 5: Database Collections Structure

### Users Collection

```
users/
├── {uid}/
│   ├── uid: string
│   ├── email: string
│   ├── name: string
│   ├── phone: string
│   ├── profileImage: string
│   ├── authMethod: "email" | "google"
│   ├── createdAt: timestamp
│   ├── lastLogin: timestamp
│   └── health_records/ (sub-collection)
│       └── {auto-generated-id}
│           ├── temperature: string
│           ├── heartRate: string
│           ├── bloodPressure: string
│           ├── recordedAt: timestamp
│           ├── expiresAt: timestamp (now + 5 days)
│           └── timestamp: number
```

### OTP Records Collection

```
otp_records/
├── {email}
│   ├── email: string
│   ├── otp: string
│   ├── createdAt: timestamp
│   ├── expiresAt: timestamp (5 minutes)
│   ├── verified: boolean
│   └── verifiedAt: timestamp
```

---

## Step 6: Install Dependencies

Run in terminal:

```bash
cd flutter_tbc_app_final
flutter pub get
```

---

## Step 7: Running the App

```bash
flutter run
```

---

## Features Implemented

### ✓ Authentication Flow

1. **Sign In Screen**: Email/Password or Google Sign-In
2. **Sign Up Screen**: Email/Password with OTP verification
3. **OTP Verification**: 6-digit code sent to email, 5-minute expiry
4. **Auto-Login**: Stays logged in using Firebase session

### ✓ Health Records Management

- **Record Storage**: Saved to Firestore with timestamp
- **5-Day Retention**: Auto-expires after 5 days
- **Auto-Cleanup**: Expired records deleted automatically
- **History View**: Shows all records from last 5 days

### ✓ User Profile

- Email verification via OTP
- Google account auto-linking
- Last login tracking

---

## Troubleshooting

### OTP Not Sending?

- Verify Gmail app password in `auth_service.dart`
- Check Gmail account 2FA is enabled
- Ensure "Less secure app access" is not blocking

### Firebase Connection Issues?

- Verify `google-services.json` is in correct location
- Check internet connection
- Ensure Firebase project is active

### Google Sign-In Not Working?

- Verify Web Client ID in Firebase Console
- Check Android app package name matches

---

## API References

### AuthService Methods

```dart
// Generate 6-digit OTP
String generateOTP()

// Send OTP via email
Future<bool> sendOTPEmail(String email, String otp)

// Save OTP record (5-min expiry)
Future<void> saveOTPRecord(String email, String otp)

// Verify entered OTP
Future<bool> verifyOTP(String email, String enteredOTP)

// Sign up with email+password (requires OTP verification)
Future<User?> signUpWithEmail(String email, String password)

// Sign in with email
Future<User?> signInWithEmail(String email, String password)

// Sign up with Google
Future<User?> signUpWithGoogle()

// Save health metric
Future<void> saveHealthRecord(String uid, String temp, String hr, String bp)

// Get last 5 days of records
Future<List<Map<String, dynamic>>> getHealthRecords(String uid)

// Auto-delete expired records
Future<void> deleteExpiredRecords(String uid)
```

---

## Next Steps

1. Test OTP flow with your Gmail account
2. Configure health data recording from Bluetooth device
3. Add advanced analytics and charts
4. Implement push notifications for alerts
