# Gmail Setup Guide for OTP Emails

## Error Fixed

The error "Authentication Failed (code: 535) - Username and Password not accepted" was caused by placeholder Gmail credentials in the app.

## How to Setup Gmail for OTP Emails

### Step 1: Enable 2-Step Verification

1. Go to [myaccount.google.com](https://myaccount.google.com)
2. Click "Security" in the left sidebar
3. Scroll down to "2-Step Verification"
4. Click "Get Started" and follow the prompts
5. Verify with your phone

### Step 2: Generate an App Password

1. Go to [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords)
2. You should see a dropdown with "Select the app and device you're using"
3. Select:
   - **App**: Mail
   - **Device**: Windows Computer
4. Click "Generate"
5. Google will display a 16-character password. **Copy it** (without spaces)

### Step 3: Update Your App

1. Open: `flutter_tbc_app_final/lib/services/auth_service.dart`
2. Find the `sendOTPEmail()` method (around line 82)
3. Replace these lines:
   ```dart
   const String username = 'YOUR_EMAIL@gmail.com';
   const String password = 'YOUR_APP_PASSWORD';
   ```
   With your actual credentials:
   ```dart
   const String username = 'your.email@gmail.com';
   const String password = 'xxxx xxxx xxxx xxxx';  // The 16-char password from Step 2
   ```

### Step 4: Test the App

1. Run the app again: `flutter run -d F66TQGG6C6AMYXBU`
2. Try to sign up with an email
3. Check if you receive the OTP email

## Security Notes

⚠️ **Important**: Keep your App Password secure!

- Do NOT commit it to GitHub
- Do NOT share it with others
- For production, use environment variables or a secure config service

### For Production (Recommended)

1. Store credentials in a `.env` file (not committed to git)
2. Use a package like `flutter_dotenv` to load them
3. Or use Firebase Cloud Functions to send emails on the backend

## Troubleshooting

### Still not receiving emails?

1. Check spam/trash folder
2. Verify the email address is correct
3. Check if Gmail blocked the login attempt:
   - Go to [myaccount.google.com/security-checkup](https://myaccount.google.com/security-checkup)
   - Allow the app access if prompted

### Password not working?

1. Make sure you generated an **App Password** (not your regular password)
2. The App Password must be exactly 16 characters (with spaces removed)
3. Regenerate a new App Password if needed

### Still getting errors?

- Check the app logs: `flutter logs`
- Verify 2-Step Verification is enabled
- Try from a different device/network
