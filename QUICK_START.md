# Quick Start Guide - TBC Health Monitor Authentication

## 🚀 5-Minute Setup

### Prerequisites

- Flutter installed
- Firebase account (free tier)
- Gmail account with 2FA enabled

---

## Step 1: Firebase Project (2 min)

1. Go to [firebase.google.com](https://firebase.google.com)
2. Click "Go to Console"
3. Create new project: `tbc_health_monitor`
4. Enable these services:
   - ✅ Authentication (Email/Password + Google)
   - ✅ Firestore Database (Production mode)

---

## Step 2: Download Config File (1 min)

1. In Firebase Console, click "Project Settings"
2. Add Android app: `com.example.tbc_therma_bio_checker`
3. Download `google-services.json`
4. Place in: `flutter_tbc_app_final/android/app/`

---

## Step 3: Gmail App Password (1 min)

1. Go to [myaccount.google.com/security](https://myaccount.google.com/security)
2. Enable 2-Step Verification (if needed)
3. Go to "App passwords"
4. Select Mail → Windows Computer
5. Copy 16-character password

---

## Step 4: Update Auth Service (30 sec)

**File:** `lib/services/auth_service.dart`

Find line ~23:

```dart
String username = 'your_email@gmail.com';
String password = 'your_app_password';
```

Replace with your Gmail credentials:

```dart
String username = 'myemail@gmail.com';
String password = 'abcd efgh ijkl mnop'; // 16-char app password
```

---

## Step 5: Update Firestore Rules (30 sec)

1. Go to Firebase Console → Firestore → Rules
2. Replace all with:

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

3. Click "Publish"

---

## Step 6: Run the App (1 min)

```bash
cd flutter_tbc_app_final
flutter pub get
flutter run
```

---

## ✅ Test the Features

### Test Sign In

1. Launch app → Click "Sign In"
2. Try demo credentials (won't work yet - create first)

### Test Sign Up

1. Launch app → Click "Don't have account? Sign Up"
2. Enter:
   - Email: `test@example.com`
   - Password: `Test1234!`
   - Confirm: `Test1234!`
3. Click "Continue with Email"
4. Check inbox for OTP email
5. Enter 6-digit OTP
6. Account created ✅

### Test Google Sign In

1. Click "Sign in with Google"
2. Select your Google account
3. Automatically logged in ✅

### Test Health Records

1. Go to "History" tab
2. No records yet (click "Record Health Data" to add - coming soon)
3. Records will auto-expire after 5 days

---

## 🎯 What's Implemented

| Feature                | Status | Notes                       |
| ---------------------- | ------ | --------------------------- |
| Email/Password Sign In | ✅     | Works immediately           |
| Email/Password Sign Up | ✅     | With OTP verification       |
| Gmail OTP              | ✅     | Requires Gmail app password |
| Google Sign-In         | ✅     | Requires internet           |
| Health Records         | ✅     | Auto-deletes after 5 days   |
| Firestore Storage      | ✅     | Records per user            |
| User Profile           | ✅     | Shows email & login info    |
| Logout                 | ✅     | From profile tab            |

---

## 📱 Testing Accounts

### Create Test Accounts

```
Email: test1@example.com
Password: Test1234!

Email: test2@example.com
Password: Test1234!
```

### Test Google Accounts

Use your personal Google account with sign-in button.

---

## 🐛 Troubleshooting

### OTP Not Sending?

```
✓ Check Gmail app password is correct
✓ Ensure 2FA is enabled on Gmail
✓ Check internet connection
✓ Wait 10 seconds (email delay)
```

### Firebase Connection Error?

```
✓ Verify google-services.json location
  Should be: flutter_tbc_app_final/android/app/google-services.json
✓ Check internet connection
✓ Check Firebase Console - project is active
```

### Google Sign In Fails?

```
✓ Check internet connection
✓ Verify Firebase project has Google auth enabled
✓ Check Android package name matches
```

---

## 📊 Database Structure

After sign up, your Firestore will have:

```
firestore/
├── users/
│   └── {uid}/
│       ├── email: "test@example.com"
│       ├── name: "User Name"
│       ├── authMethod: "email" or "google"
│       ├── createdAt: 2024-01-21 14:23:45.123456
│       └── health_records/
│           └── {recordId}
│               ├── temperature: "36.5"
│               ├── heartRate: "72"
│               ├── bloodPressure: "120/80"
│               └── expiresAt: 2024-01-26 (auto-delete)
```

---

## 🔒 Security Notes

- Passwords: min 6 characters (update in validation)
- OTP: 6-digit code, 5-minute expiry
- Records: Auto-deleted after 5 days
- Users: Can only access their own data
- Google: No password needed, directly linked

---

## 📖 Next Steps

After basic setup works:

1. Read [IMPLEMENTATION_SUMMARY.md](./IMPLEMENTATION_SUMMARY.md) for details
2. Check [CODE_EXAMPLES.md](./CODE_EXAMPLES.md) for usage patterns
3. Read [FIREBASE_SETUP.md](./FIREBASE_SETUP.md) for advanced config

---

## 🎓 Key Files

| File                                       | Purpose                   |
| ------------------------------------------ | ------------------------- |
| `lib/services/auth_service.dart`           | Authentication logic      |
| `lib/screens/auth_screen.dart`             | Sign In/Sign Up UI        |
| `lib/screens/otp_verification_screen.dart` | OTP verification UI       |
| `lib/screens/main_app_screen.dart`         | Home/History/Profile UI   |
| `lib/main.dart`                            | App entry & Firebase init |

---

## 💡 Pro Tips

1. **Test OTP**: Get real OTP from your email inbox
2. **Multiple Accounts**: Create several test accounts
3. **Auto-Cleanup**: Records automatically delete after 5 days
4. **Firebase Console**: Monitor real-time data in Firebase Console
5. **Emulator**: Use Android emulator for testing

---

## 📞 Support

Check documentation files if stuck:

- FIREBASE_SETUP.md - Detailed Firebase guide
- IMPLEMENTATION_SUMMARY.md - Feature details
- CODE_EXAMPLES.md - Code patterns

---

**Happy Coding! 🚀**
