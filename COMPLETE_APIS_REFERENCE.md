# Complete APIs & Integration Reference

## 📱 App Overview

**Project**: Thermal Bio-Checker (TBC) Health Monitoring App
**Framework**: Flutter
**Backend**: Firebase + Google Cloud Services

---

## 🔐 FIREBASE SERVICES

### Authentication Service

**File**: [flutter_tbc_app_final/lib/services/auth_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\auth_service.dart)

#### Methods:

```dart
// Email & OTP Authentication
Future<bool> sendOTPEmail(String email, String otp)
Future<void> saveOTPRecord(String email, String otp)
Future<bool> verifyOTP(String email, String enteredOTP)
Future<UserCredential> signUpWithEmail(String email, String password)
Future<UserCredential> signInWithEmail(String email, String password)

// Google Sign-In
Future<UserCredential> signInWithGoogle()

// User Management
User? getCurrentUser()
Future<void> signOut()
Future<List<HealthRecord>> getHealthRecords(String userId)
```

#### Firestore Collections:

- **users**: User profiles and data
- **otp_records**: OTP verification logs
- **health_records**: Health vitals and measurements

#### Email Configuration (SMTP):

```dart
Server: smtp.gmail.com:587
Email: 70127454@student.uol.edu.pk
App Password: zuxratsucizdumnq
```

---

## 🗺️ GOOGLE MAPS & LOCATION SERVICES

### 1. Google Places API

**File**: [flutter_tbc_app_final/lib/services/google_places_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\google_places_service.dart)

**Endpoint**: `https://maps.googleapis.com/maps/api/place/nearbysearch/json`

**Methods**:

```dart
Future<List<Marker>> getNearbyHospitalsAsMarkers({
  required double latitude,
  required double longitude,
  int radiusMeters = 15000,
})

Future<List<Map<String, dynamic>>> getNearbyHospitals({
  required double latitude,
  required double longitude,
  int radiusMeters = 15000,
})
```

**Parameters**:

- location: latitude,longitude
- radius: search radius in meters
- type: hospital
- key: YOUR_API_KEY

**Response Includes**:

- Hospital name
- Coordinates (lat/lng)
- Address
- Rating
- Opening hours
- Place ID for detailed info

---

### 2. Google Directions API

**File**: [flutter_tbc_app_final/lib/services/directions_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\directions_service.dart)

**Endpoint**: `https://maps.googleapis.com/maps/api/directions/json`

**Methods**:

```dart
Future<List<LatLng>> getRoute({
  required LatLng origin,
  required LatLng destination,
})

Future<List<LatLng>> getRouteDirectAPI({
  required LatLng origin,
  required LatLng destination,
})

Future<Map<String, String>> getRouteInfo({
  required LatLng origin,
  required LatLng destination,
})
```

**Returns**:

- Polyline points for mapping
- Distance and duration info
- Turn-by-turn directions

---

### 3. Hospital Finder Service

**File**: [flutter_tbc_app_final/lib/services/hospital_finder_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\hospital_finder_service.dart)

**Methods**:

```dart
Future<List<Hospital>> getNearbyHospitals({
  required double latitude,
  required double longitude,
  int radiusKm = 15,
})
```

**Returns Hospital Objects**:

```dart
class Hospital {
  String name
  String address
  double distance
  double latitude
  double longitude
  String phone
  double rating
  List<String> facilities
  bool isOpen
}
```

---

## 🤖 AI HEALTH ANALYSIS SERVICE

**File**: [flutter_tbc_app_final/lib/services/ai_health_service.dart](c:\Users\s\Desktop\new_app\flutter_tbc_app_final\lib\services\ai_health_service.dart)

**⭐ NOTE**: Local analysis - NO external API required!

**Methods**:

```dart
Future<HealthPrediction> analyzeVitals({
  required double temperature,
  required int heartRate,
  required int systolicBP,
  required int diastolicBP,
  String? age,
  String? gender,
})
```

**Returns**:

```dart
class HealthPrediction {
  String riskLevel        // low, moderate, high, critical
  String status          // health status description
  List<String> recommendations  // AI recommendations
  bool needsHospital     // urgency flag
}
```

**Analysis Parameters**:

- Temperature: 36.5-37.5°C normal
- Heart Rate: 60-100 bpm normal
- Blood Pressure: <120/80 mmHg normal
- Age & Gender: for risk assessment

---

## 📦 DEPENDENCIES & PACKAGES

```yaml
# Network & Maps
http: ^1.6.0 # HTTP requests
geolocator: ^11.0.0 # Location services
google_maps_flutter: ^2.5.3 # Google Maps
flutter_polyline_points: ^3.1.0 # Route polylines

# Firebase
firebase_core: ^2.27.0 # Firebase core
firebase_auth: ^4.17.8 # Authentication
cloud_firestore: ^4.15.8 # Database
google_sign_in: ^6.2.1 # Google OAuth

# Email
mailer: ^6.1.0 # SMTP email sending

# Other
shared_preferences: ^2.2.2 # Local storage
permission_handler: ^12.0.1 # Permissions
flutter_bluetooth_serial: ^0.4.0 # Bluetooth support
provider: ^6.1.1 # State management
```

---

## 🔄 DATA FLOW DIAGRAM

```
User → Flutter App
         ├── Auth Service
         │   ├── Firebase Auth (sign-up, login, Google SSO)
         │   ├── Firestore (user data, health records)
         │   └── Gmail SMTP (OTP emails)
         │
         ├── Health Analysis
         │   └── AI Health Service (local analysis)
         │
         ├── Hospital Finder
         │   ├── Google Places API (search hospitals)
         │   ├── Google Directions API (routing)
         │   └── Firestore (cache results)
         │
         └── Location
             └── Geolocator (GPS coordinates)
```

---

## 🔑 API KEYS SUMMARY

| Service           | Key                                     | Status          | Location                     |
| ----------------- | --------------------------------------- | --------------- | ---------------------------- |
| Google Places     | AIzaSyDr_oNqPrK4hjSiXFsq4npMU-XQO_9EApI | ✓ Active        | google_places_service.dart:8 |
| Google Directions | YOUR_DIRECTIONS_API_KEY                 | ⚠️ Needs Config | directions_service.dart:8    |
| Gmail SMTP        | zuxratsucizdumnq                        | ✓ Active        | auth_service.dart:105        |
| Firebase          | auto-configured                         | ✓ Active        | pubspec.yaml, main.dart      |

---

## 🧪 TESTING APIs

### Test Authentication

```powershell
gcloud auth list
gcloud auth print-access-token
```

### Test Google Places API

```bash
curl "https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=31.5204,74.3587&radius=15000&type=hospital&key=YOUR_API_KEY"
```

### Test Directions API

```bash
curl "https://maps.googleapis.com/maps/api/directions/json?origin=31.5204,74.3587&destination=31.5600,74.3000&key=YOUR_API_KEY"
```

---

## ⚙️ CONFIGURATION CHECKLIST

### Google Cloud Setup

- [ ] Google Cloud Project Created
- [ ] APIs Enabled (Places, Directions, Maps)
- [ ] API Key Generated
- [ ] API Key Restricted to Android/iOS

### Firebase Setup

- [ ] Firebase Project Created
- [ ] Firebase Initialized in Flutter
- [ ] Authentication Enabled
- [ ] Firestore Created
- [ ] Firestore Rules Configured

### App Configuration

- [ ] Google Maps API key added to google_places_service.dart
- [ ] Directions API key added to directions_service.dart
- [ ] Gmail credentials in auth_service.dart
- [ ] google-services.json added to android/app/
- [ ] GoogleService-Info.plist added to ios/Runner/
- [ ] SHA-1 fingerprint registered for Google Sign-In

### Deployment

- [ ] All secrets in environment variables
- [ ] No hardcoded credentials in version control
- [ ] Firebase security rules reviewed
- [ ] API quotas monitored

---

## 📚 REFERENCE LINKS

**Google Cloud**:

- API Dashboard: https://console.cloud.google.com/apis/
- Google Places Docs: https://developers.google.com/maps/documentation/places/web-service/overview
- Directions API Docs: https://developers.google.com/maps/documentation/directions

**Firebase**:

- Firebase Console: https://console.firebase.google.com/
- Firebase Auth Docs: https://firebase.google.com/docs/auth
- Firestore Docs: https://firebase.google.com/docs/firestore

**Flutter**:

- Google Maps Flutter: https://pub.dev/packages/google_maps_flutter
- Firebase Flutter: https://firebase.flutter.dev/

---

**Generated**: February 6, 2026
**Status**: All APIs documented and gcloud initialized ✓
