# TBC Health Monitor - Authentication System Implementation

## Summary of Changes

### 📋 Overview

Created a complete authentication system with:

- ✅ Sign-In (Email/Password, Google)
- ✅ Sign-Up (Email/Password with OTP verification)
- ✅ Email OTP Verification (via Gmail)
- ✅ Firebase Authentication
- ✅ Firestore Data Storage (5-day retention)
- ✅ Auto-deletion of expired records

---

## 📁 New Files Created

### 1. **lib/services/auth_service.dart**

**Complete Firebase authentication service with:**

- OTP generation (6-digit random)
- Email OTP sending (using Mailer)
- OTP verification with expiry (5 minutes)
- User registration with email/password
- User login
- Google Sign-In integration
- Health record saving with 5-day expiry
- Health record retrieval
- Automatic cleanup of expired records

**Key Methods:**

```dart
generateOTP()              // Generate 6-digit OTP
sendOTPEmail()            // Send OTP via Gmail
verifyOTP()               // Verify entered OTP
signUpWithEmail()         // Register new user
signInWithEmail()         // Login existing user
signUpWithGoogle()        // Google authentication
saveHealthRecord()        // Store health data (5-day expiry)
getHealthRecords()        // Retrieve last 5 days of data
deleteExpiredRecords()    // Auto-cleanup
```

### 2. **lib/screens/auth_screen.dart** (UPDATED)

**Complete redesign with two flows:**

**SignInScreen Component:**

- Email input field
- Password input field (with visibility toggle)
- Sign In button
- Google Sign-In button
- Link to Sign Up screen
- Beautiful gradient background
- Loading state handling

**SignUpScreen Component:**

- Email input field
- Password input field (with visibility toggle)
- Confirm password field (with visibility toggle)
- Password matching validation
- Minimum 6 character requirement
- OTP sending on sign up
- Google Sign-Up button
- Link back to Sign In
- Beautiful gradient background

### 3. **lib/screens/otp_verification_screen.dart** (NEW)

**Email OTP Verification UI:**

- 6-digit OTP input field
- Verify OTP button
- Resend OTP button with 30-second countdown
- OTP expiry information
- Verification status feedback
- Back to Sign In link
- Beautiful gradient design matching auth screens

### 4. **lib/screens/main_app_screen.dart** (NEW)

**Main app home page with:**

**Home Tab:**

- Welcome message with user email
- Health metrics cards (Temperature, Heart Rate, BP, Status)
- Record health data button
- Beautiful card layouts

**History Tab:**

- 5-day health records display
- Record details (temperature, heart rate, BP)
- Empty state when no records
- Scrollable list

**Profile Tab:**

- User avatar with initials
- Email display
- Account information
- Last login time
- Phone field (placeholder)
- Logout button

**Bottom Navigation:**

- Home, History, Profile tabs
- Logout menu option

---

## 📦 Dependencies Added to pubspec.yaml

```yaml
firebase_core: ^2.24.0 # Firebase initialization
firebase_auth: ^4.14.0 # Authentication
cloud_firestore: ^4.13.0 # Database
google_sign_in: ^6.1.0 # Google login
mailer: ^6.1.0 # Email OTP sending
```

---

## 🔄 Authentication Flow

### Sign-In Flow:

```
SignInScreen
  ↓
Enter Email & Password
  ↓
Click "Sign In"
  ↓
Firebase Auth Verification
  ↓
MainAppScreen (Home)
```

### Sign-Up Flow:

```
SignInScreen → "Sign Up"
  ↓
SignUpScreen
  ↓
Enter Email, Password, Confirm Password
  ↓
Click "Continue with Email"
  ↓
Generate 6-digit OTP
  ↓
Send OTP to Gmail
  ↓
OTPVerificationScreen
  ↓
Enter 6-digit OTP (5-min expiry)
  ↓
Verify OTP
  ↓
Create Firebase Account
  ↓
MainAppScreen (Home)
```

### Google Sign-In/Up Flow:

```
SignInScreen/SignUpScreen
  ↓
Click "Sign in/up with Google"
  ↓
Google Account Selection
  ↓
Create/Update Firestore User Document
  ↓
MainAppScreen (Home)
```

---

## 🗄️ Firestore Database Structure

### Collections:

#### **users** Collection

```
users/{uid}
├── uid: string
├── email: string
├── name: string
├── phone: string
├── profileImage: string
├── authMethod: "email" | "google"
├── createdAt: timestamp
├── lastLogin: timestamp
└── health_records/ (sub-collection)
    └── {recordId}
        ├── temperature: string
        ├── heartRate: string
        ├── bloodPressure: string
        ├── recordedAt: timestamp
        ├── expiresAt: timestamp (auto-delete after 5 days)
        └── timestamp: number
```

#### **otp_records** Collection

```
otp_records/{email}
├── email: string
├── otp: string
├── createdAt: timestamp
├── expiresAt: timestamp (5 minutes)
├── verified: boolean
└── verifiedAt: timestamp
```

---

## 🔐 Firebase Security Rules

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // User data - only accessible by owner
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
      allow create: if request.auth.uid != null;

      // Health records - only accessible by owner
      match /health_records/{document=**} {
        allow read, write: if request.auth.uid == uid;
      }
    }

    // OTP records - public write (for signup), read during verification
    match /otp_records/{email} {
      allow write: if true;
      allow read: if true;
    }
  }
}
```

---

## 📧 Gmail OTP Configuration

### Required Steps:

1. Enable 2-Step Verification on Gmail account
2. Generate App Password (not regular password)
3. Update `auth_service.dart` with credentials:

```dart
String username = 'your_email@gmail.com';
String password = 'your_app_password';
```

### App Password Generation:

- Go to: https://myaccount.google.com/security
- Click "App passwords"
- Select Mail & Windows Computer
- Copy generated 16-character password

---

## 🎨 UI/UX Features

### Authentication Screens:

- ✅ Gradient blue background
- ✅ Health icon (Icon(Icons.health_and_safety))
- ✅ Professional typography
- ✅ Rounded input fields
- ✅ Password visibility toggle
- ✅ Responsive layout
- ✅ Loading indicators (circular spinner)
- ✅ Error messages (SnackBars)

### Main App Screens:

- ✅ Multi-tab navigation (Home, History, Profile)
- ✅ Metric cards with icons
- ✅ User profile information
- ✅ Health records history
- ✅ Logout functionality

---

## ⏱️ Data Retention

### Health Records:

- **Storage Duration**: 5 days from recording
- **Auto-Deletion**: Firestore automatically deletes records where `expiresAt < now`
- **Manual Cleanup**: `deleteExpiredRecords(uid)` available for force cleanup

### OTP Records:

- **Validity**: 5 minutes from creation
- **Auto-Expiry**: Records marked as expired after 5 minutes
- **Manual Cleanup**: Can be deleted after verification

---

## 🚀 How to Get Started

### 1. Firebase Setup:

```bash
# Create Firebase project and download google-services.json
# Place in: flutter_tbc_app_final/android/app/
```

### 2. Add Gmail Credentials:

```dart
// In lib/services/auth_service.dart
String username = 'your_email@gmail.com';
String password = 'your_app_password';
```

### 3. Run the app:

```bash
cd flutter_tbc_app_final
flutter pub get
flutter run
```

---

## 🔧 API Usage Examples

### Save Health Record:

```dart
await authService.saveHealthRecord(
  uid,
  '37.2',      // temperature
  '75',        // heart rate
  '120/80'     // blood pressure
);
```

### Get 5-Day Records:

```dart
List<Map<String, dynamic>> records =
  await authService.getHealthRecords(uid);
```

### Auto-Cleanup Expired Records:

```dart
await authService.deleteExpiredRecords(uid);
```

---

## ✅ Testing Checklist

- [ ] Sign in with email/password
- [ ] Sign up with email (OTP verification)
- [ ] Sign in with Google account
- [ ] OTP sent to email
- [ ] OTP verification (5-minute expiry)
- [ ] User logout
- [ ] Health records saved
- [ ] Records retrieved from Firestore
- [ ] Records expire after 5 days
- [ ] Automatic record cleanup

---

## 📝 Notes

- Email OTP uses Gmail SMTP (requires app password, not regular password)
- Firebase handles session persistence automatically
- All timestamps use server-side Firestore timestamps
- Security rules ensure users can only access their own data
- Health records auto-expire after 5 days (Firestore TTL)

---

## 📚 Documentation

See [FIREBASE_SETUP.md](./FIREBASE_SETUP.md) for complete Firebase setup guide.
