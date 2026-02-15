# Quick Configuration Guide

## ⚡ 2-Minute Setup

### 1. Gmail Credentials (For OTP Emails)

**File**: `lib/services/auth_service.dart` (Line 35-36)

```dart
// ❌ BEFORE
String username = 'your_email@gmail.com';
String password = 'your_app_password';

// ✅ AFTER
String username = 'your_real_email@gmail.com';
String password = 'jmks bnvx qwer tyui';  // 16-char app password
```

**How to get Gmail App Password:**

1. Go to https://myaccount.google.com/security
2. Enable "2-Step Verification" (if not done)
3. Find "App passwords" → Select "Mail" → "Windows Computer"
4. Google generates 16-character password
5. Copy & paste into auth_service.dart

---

### 2. Google Sign-In Web Client ID

**File**: `lib/services/auth_service.dart` (Line 24)

```dart
// ❌ BEFORE
clientId: 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com',

// ✅ AFTER
clientId: '123456789-abcdefghijklmnopqrstu.apps.googleusercontent.com',
```

**How to get Web Client ID:**

1. Go to https://firebase.google.com → Console
2. Select your project
3. ⚙️ Settings → Service Accounts tab
4. Under "Firebase Admin SDK" → Scroll down
5. Copy the "clientId" value from the JSON (look for `*.apps.googleusercontent.com`)
6. Or go to https://console.cloud.google.com → Credentials → OAuth 2.0 Client IDs

---

## 🧪 Testing the Auth Flow

### **Test 1: Email Sign-Up (NEW USER)**

```
1. Open app
2. Click "Sign Up"
3. Enter: test@example.com, password123, password123
4. Click "Sign Up" button
5. ✅ Should see "Check email for OTP code"
6. Check email for 6-digit code (e.g., 123456)
7. Enter code in app
8. ✅ Should go to Dashboard (account created)
```

### **Test 2: Email Sign-In (EXISTING USER)**

```
1. Go back to Sign In screen
2. Enter: test@example.com, password123
3. Click "Sign In" button
4. ✅ Should see "OTP sent to email"
5. Check email for new OTP code
6. Enter code in app
7. ✅ Should go to Dashboard (logged in)
```

### **Test 3: Google Sign-In (AFTER CONFIG)**

```
1. Click "Sign in with Google"
2. Select your Google account
3. ✅ Should grant permission
4. ✅ Should go to Dashboard (logged in)
```

### **Test 4: OTP Expiry**

```
1. Start sign-in process
2. Wait 5+ minutes without entering OTP
3. Try to enter OTP
4. ✅ Should see "Invalid or expired OTP"
5. Click "Resend OTP"
6. ✅ New code arrives
```

---

## 🐛 Troubleshooting

| Problem                       | Solution                                                |
| ----------------------------- | ------------------------------------------------------- |
| **OTP not arriving**          | Check Gmail credentials in auth_service.dart line 35-36 |
| **Gmail Error 535**           | Use 16-char App Password, not regular Gmail password    |
| **Google Error 10**           | Add Web Client ID to auth_service.dart line 24          |
| **Firebase Error**            | Download google-services.json from Firebase Console     |
| **OTP code wrong**            | Make sure spaces/dots are correctly typed               |
| **App crashes on Google tap** | Missing clientId in GoogleSignIn initialization         |

---

## 📝 Code Changes Summary

### **auth_service.dart**

- ✅ Line 24: Added `clientId` to GoogleSignIn
- ✅ Line 25: Added `forceCodeForRefreshToken: true`
- ✅ New method: `sendVerificationOTP()` → Sends OTP for sign-in
- ✅ Updated: `signInWithEmail()` → Now accepts OTP verification

### **auth_screen.dart**

- ✅ `_handleSignIn()` → Now sends OTP before sign-in
- ✅ Navigates to OTPVerificationScreen with `isSignIn: true`

### **otp_verification_screen.dart**

- ✅ New parameter: `isSignIn` (default: false)
- ✅ Updated: `_handleVerifyOTP()` → Handles both sign-in and sign-up

---

## 🔐 Security Features

✅ **OTP Expiry**: 5 minutes  
✅ **One-Time Use**: OTP can't be reused  
✅ **6-Digit Code**: Random generation  
✅ **Email Verification**: Required for both sign-in and sign-up  
✅ **Firebase Auth**: Secure password hashing  
✅ **Google OAuth**: Industry-standard authentication

---

## 📊 Data Stored in Firebase

### Firestore Collections:

**users** → After successful sign-up

```json
{
  "uid": "auto_generated_id",
  "email": "user@example.com",
  "name": "",
  "phone": "",
  "authMethod": "email",
  "createdAt": "2026-01-21T10:30:00Z",
  "lastLogin": "2026-01-21T10:30:00Z"
}
```

**otp_records** → During verification

```json
{
  "email": "user@example.com",
  "otp": "123456",
  "createdAt": "2026-01-21T10:30:00Z",
  "expiresAt": "2026-01-21T10:35:00Z",
  "verified": false,
  "verifiedAt": null
}
```

---

## ✅ Deployment Checklist

- [ ] Update Gmail credentials (lines 35-36)
- [ ] Update Google Web Client ID (line 24)
- [ ] Test Sign-Up flow
- [ ] Test Sign-In flow
- [ ] Test OTP expiry
- [ ] Test Google Sign-In
- [ ] Test on real device
- [ ] Check email delivery
- [ ] Verify Firebase data storage

---

Generated: January 21, 2026
