# Google Cloud & APIs Setup Guide - TBC Health Monitoring App

## ✅ COMPLETED STEPS

1. **Google Cloud SDK Installation** - ✓ DONE
   - gcloud CLI is now available in your system PATH
   - Ready to use for authentication and configuration

2. **Initial gcloud Setup** - ✓ INITIALIZED
   - gcloud has been initialized
   - Ready for authentication

---

## 📋 NEXT STEPS - API CONFIGURATION

### STEP 1: Complete Google Cloud Authentication

Run these commands in PowerShell:

```powershell
# Log in to your Google account
gcloud auth login

# Set default project
gcloud config set project YOUR_PROJECT_ID

# Verify authentication
gcloud auth list
```

### STEP 2: Get API Keys for Your App

**Google Places API:**

1. Go to Google Cloud Console: https://console.cloud.google.com/
2. Create new project or select existing one
3. Enable APIs:
   - Open APIs & Services > Library
   - Search for "Places API" and Enable
   - Search for "Directions API" and Enable
   - Search for "Maps JavaScript API" and Enable

4. Get your API Key:
   - Go to Credentials
   - Click "Create Credentials" > "API Key"
   - Copy your API key

5. Update your Flutter app [google_places_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\google_places_service.dart):

   ```dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   ```

6. Update [directions_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\directions_service.dart):
   ```dart
   static const String _googleDirectionsApiKey = 'YOUR_API_KEY_HERE';
   ```

### STEP 3: Configure Firebase

Your Firebase is already integrated. To complete setup:

```powershell
# Login to Firebase CLI
npm install -g firebase-tools
firebase login

# Navigate to your project
cd flutter_tbc_app_final

# Deploy Firestore rules
firebase deploy
```

### STEP 4: Gmail Configuration

Your app sends OTPs via Gmail. The credentials are configured in [auth_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\auth_service.dart):

```dart
const String username = '70127454@student.uol.edu.pk';
const String password = 'zuxratsucizdumnq';
```

⚠️ **Security Note**: Never commit these credentials. For production:

1. Use Firebase Cloud Functions to send emails
2. Or use a backend API
3. Store secrets in environment variables

---

## 🔑 YOUR CURRENT API KEYS & CREDENTIALS

### Google Places API

- **Status**: Needs configuration
- **Current Key**: `AIzaSyDr_oNqPrK4hjSiXFsq4npMU-XQO_9EApI`
- **File**: [google_places_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\google_places_service.dart#L8)

### Google Directions API

- **Status**: Needs configuration
- **Current Key**: `YOUR_DIRECTIONS_API_KEY` (placeholder)
- **File**: [directions_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\directions_service.dart#L8)

### Gmail SMTP

- **Server**: smtp.gmail.com:587
- **Email**: 70127454@student.uol.edu.pk
- **App Password**: zuxratsucizdumnq
- **File**: [auth_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services/auth_service.dart#L105-L110)

### Firebase

- **Status**: Already integrated
- **Services**:
  - Authentication
  - Firestore Database
  - Cloud Storage
- **Files**:
  - [auth_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\auth_service.dart)

---

## 🚀 QUICK COMMANDS REFERENCE

```powershell
# View current gcloud config
gcloud config list

# List authenticated accounts
gcloud auth list

# Set active project
gcloud config set project PROJECT_ID

# Enable an API
gcloud services enable APINAME_API

# List enabled APIs
gcloud services list --enabled

# View service account keys
gcloud iam service-accounts keys list --iam-account=ACCOUNT@PROJECT.iam.gserviceaccount.com

# Create access token
gcloud auth print-access-token
```

---

## ✨ SERVICES CONNECTED

### Backend Services

- ✅ Firebase Authentication
- ✅ Firestore Database
- ✅ Google Sign-In
- ✅ Google Places API (needs key update)
- ✅ Google Directions API (needs key update)
- ✅ Gmail SMTP
- ✅ Local AI Health Analysis (no external API)

### Dependencies

- http: ^1.6.0
- firebase_core: ^2.27.0
- firebase_auth: ^4.17.8
- cloud_firestore: ^4.15.8
- google_sign_in: ^6.2.1
- geolocator: ^11.0.0
- mailer: ^6.1.0

---

## 📝 CONFIGURATION CHECKLIST

- [ ] Run `gcloud auth login`
- [ ] Get Google Maps API Key
- [ ] Update google_places_service.dart with API key
- [ ] Update directions_service.dart with API key
- [ ] Enable APIs in Google Cloud Console
- [ ] Test authentication with `gcloud auth list`
- [ ] Test app with Flutter run

---

## 🔗 USEFUL LINKS

- **Google Cloud Console**: https://console.cloud.google.com/
- **Firebase Console**: https://console.firebase.google.com/
- **Google Maps Platform**: https://console.cloud.google.com/google/maps-apis/
- **gcloud Documentation**: https://cloud.google.com/sdk/docs/
- **Firebase CLI**: https://firebase.google.com/docs/cli/

---

**Last Updated**: February 6, 2026
**Status**: Google Cloud SDK installed and initialized ✓
