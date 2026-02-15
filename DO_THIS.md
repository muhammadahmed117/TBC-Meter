# ⚡ QUICK REFERENCE - DO THIS NOW

## 🎯 3-STEP SETUP (20 MINUTES)

### STEP 1: FIREBASE (5 min)

```
1. Go → firebase.google.com
2. Create project → Name: flutter_tbc_app
3. Add Android app → Package: com.example.flutter_tbc_app_final
4. Download google-services.json
5. Copy to → flutter_tbc_app_final/android/app/
6. Enable: Authentication (Email/Password + Google)
7. Create: Firestore Database (Test mode)
8. Update: Security Rules (see SETUP_GUIDE.md Step 1.5)
```

### STEP 2: GMAIL (5 min)

```
1. Go → myaccount.google.com/security
2. Enable 2-Step Verification
3. Generate App Password (16 chars, example: abcd efgh ijkl mnop)
4. Open → flutter_tbc_app_final/lib/services/auth_service.dart
5. Find line ~26: gmailEmail = 'your_email@gmail.com'
6. Replace with your actual Gmail address
7. Find line ~27: gmailPassword = 'your_app_password'
8. Replace with your 16-character app password (no spaces)
```

### STEP 3: BUILD & RUN (5 min)

```bash
cd c:\Users\s\Desktop\new_app\flutter_tbc_app_final
flutter clean
flutter pub get
flutter run
```

**That's it! App launches to Sign-In screen in 5 minutes.**

---

## ✅ TEST THE APP (5 min)

### Test 1: Sign Up

1. Tap "Don't have account? Sign Up"
2. Email: test@example.com
3. Password: Test@123456
4. Tap "Continue with Email"
5. Check Gmail inbox for OTP
6. Paste 6-digit code
7. ✓ Signed up!

### Test 2: Sign In

1. Email: test@example.com
2. Password: Test@123456
3. ✓ Dashboard appears!

### Test 3: Google Sign-In

1. Tap "Sign in with Google"
2. Select Google account
3. Grant permissions
4. ✓ Signed in!

---

## 🔍 VERIFY IN FIREBASE

After testing, check Firebase Console:

1. **Authentication** → See your test user
2. **Firestore** → Collection `users/` with your data
3. **Firestore** → Collection `otp_records/` with OTP logs

---

## 📚 DOCS (READ IN THIS ORDER)

| #   | File               | Time  | Purpose                    |
| --- | ------------------ | ----- | -------------------------- |
| 1   | FINAL_READINESS.md | 2 min | This checklist             |
| 2   | SETUP_GUIDE.md     | 5 min | Detailed steps             |
| 3   | CODE_EXAMPLES.md   | 5 min | If you need code reference |

---

## 🆘 PROBLEMS?

| Problem           | Solution                                      |
| ----------------- | --------------------------------------------- |
| App won't compile | `flutter clean && flutter pub get`            |
| OTP not received  | Check Gmail spam folder + verify app password |
| Firebase error    | Verify google-services.json in android/app/   |
| Google auth fails | Verify Google enabled in Firebase Console     |

---

## ✨ YOU NOW HAVE

✅ Complete Flutter app  
✅ Email + OTP authentication  
✅ Google Sign-In  
✅ Firestore backend  
✅ Beautiful UI  
✅ 5-day health records  
✅ All documentation

**Just add Firebase credentials and you're live!**

---

**READY? Start with STEP 1 above (Firebase setup) →**
