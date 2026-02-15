# Gmail SMTP Configuration Guide - App Password Setup

## 1. WHERE TO ADD YOUR CREDENTIALS

**File**: `flutter_tbc_app_final/lib/services/auth_service.dart`
**Lines**: 96-97

```dart
const String username = 'YOUR_EMAIL@gmail.com';    // ← Replace with your Gmail
const String password = 'YOUR_APP_PASSWORD';        // ← Replace with App Password
```

## 2. HOW TO GENERATE A GMAIL APP PASSWORD (Safe Method)

### Why App Password?

- ✅ Your regular Gmail password remains secure
- ✅ App Password only works for email sending via SMTP
- ✅ Can be revoked anytime without changing your main password
- ✅ Different app password per application

### Step-by-Step Instructions:

#### Step 1: Enable 2-Step Verification (Required)

1. Go to [myaccount.google.com](https://myaccount.google.com)
2. Click **Security** in the left sidebar
3. Under "How you sign in to Google", find **2-Step Verification**
4. Click **Get Started** and follow the prompts:
   - Verify your identity with your phone
   - Confirm your phone number
   - Save backup codes (keep them safe!)
5. Once enabled, you should see a checkmark next to "2-Step Verification"

#### Step 2: Generate App Password

1. Go to [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords)
   - **Note**: You must be signed in and have 2-Step Verification enabled
2. You'll see: "Select the app and device you're using"
3. In the first dropdown, select: **Mail**
4. In the second dropdown, select: **Windows Computer**
5. Click **Generate**
6. Google will display a 16-character password like:
   ```
   xxxx xxxx xxxx xxxx
   ```
7. **Copy this password** (without spaces)

#### Step 3: Update Your App

In `auth_service.dart` (lines 96-97), replace:

```dart
// ❌ BEFORE
const String username = 'YOUR_EMAIL@gmail.com';
const String password = 'YOUR_APP_PASSWORD';

// ✅ AFTER
const String username = 'your.email@gmail.com';        // Your actual Gmail
const String password = 'xxxxxxxxxxxxxxxx';           // 16-char App Password (no spaces)
```

**Example** (with fake credentials):

```dart
const String username = 'john.doe@gmail.com';
const String password = 'abcd1234efgh5678';
```

## 3. VERIFY SMTP SERVER CONFIGURATION

✅ **Current Configuration is CORRECT**

The line in `auth_service.dart`:

```dart
final smtpServer = gmail(username, password);
```

This automatically uses: `smtp.gmail.com` on port 587 with TLS encryption. ✅ All correct!

## 4. SECURITY BEST PRACTICES

⚠️ **IMPORTANT - Never commit credentials to GitHub!**

### Option A: Environment Variables (Recommended for Production)

```dart
// Use a .env file (not committed)
const String username = String.fromEnvironment('GMAIL_EMAIL');
const String password = String.fromEnvironment('GMAIL_PASSWORD');
```

### Option B: Local Constants File

1. Create `lib/config/secrets.dart` (add to `.gitignore`)
2. Store credentials there
3. Import into `auth_service.dart`

### Option C: Firebase Cloud Functions (Best Practice)

Move email sending to backend to never expose credentials in app.

## 5. TROUBLESHOOTING

### Error: "Authentication Failed (code: 535)"

- ✅ Verify the 16-character App Password is correct
- ✅ Make sure you're using App Password, not regular password
- ✅ Check that 2-Step Verification is enabled
- ✅ Verify email is exactly correct (case-sensitive not required, but exact)

### Error: "Credentials not configured"

- ❌ You're still using `YOUR_EMAIL@gmail.com` or `YOUR_APP_PASSWORD`
- ✅ Replace with actual Gmail and App Password

### Not receiving emails?

1. Check spam/trash folder
2. Verify recipient email address is correct
3. Check app logs: `flutter logs`
4. Try sending a test email from Gmail directly first

### Need to revoke an App Password?

1. Go to [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords)
2. Select the app/device
3. Click **Delete**
4. Generate a new one

## 6. COMPLETE WORKING EXAMPLE

After generating your App Password, your code should look like:

```dart
// Send OTP via email using Gmail
Future<bool> sendOTPEmail(String email, String otp) async {
  try {
    // Your actual Gmail credentials
    const String username = 'yourname@gmail.com';           // ← Your Gmail
    const String password = 'xyza bcde fghi jklm';         // ← Your 16-char App Password

    // Check if credentials are configured
    if (username == 'YOUR_EMAIL@gmail.com' ||
        password == 'YOUR_APP_PASSWORD') {
      debugPrint('⚠️ Gmail credentials not configured. Please update auth_service.dart');
      return false;
    }

    final smtpServer = gmail(username, password);  // Uses smtp.gmail.com ✅

    final message = Message()
      ..from = Address(username, 'TBC Health Monitor')
      ..recipients.add(email)
      ..subject = 'Your OTP for TBC Health Monitor Sign Up'
      ..text = 'Your OTP is: $otp\n\n'
          'This OTP is valid for 5 minutes.\n\n'
          'If you did not request this OTP, please ignore this email.\n\n'
          'Best regards,\n'
          'TBC Health Monitor Team';

    await send(message, smtpServer);
    debugPrint('✅ OTP sent successfully to $email');
    return true;
  } catch (e) {
    debugPrint('Error sending OTP: $e');
    return false;
  }
}
```

## 7. NEXT STEPS

1. ✅ Enable 2-Step Verification on your Google Account
2. ✅ Generate App Password
3. ✅ Update lines 96-97 in `auth_service.dart`
4. ✅ Save the file
5. ✅ Run the app: `flutter run -d F66TQGG6C6AMYXBU`
6. ✅ Try signing up - you should receive the OTP email!

---

**Questions?** Check your app logs: `flutter logs` to see detailed error messages.
