# Gemini AI Health Monitoring Integration Guide

## Overview

This guide explains how to integrate Google Gemini AI into your Flutter health monitoring app. The system analyzes sensor data (HR, O2, Temperature, BP) and provides threshold-based AI recommendations.

---

## Step 1: Get Google Gemini API Key

1. **Go to Google AI Studio**: https://aistudio.google.com/
2. **Create a new API key**:
   - Click **"Get API Key"** button
   - Select **"Create API key in new Google Cloud project"**
   - Copy the generated API key (example: `AIzaSyD...`)
3. **Enable Vertex AI API** (if needed):
   - Go to Google Cloud Console: https://console.cloud.google.com/
   - Search for **"Vertex AI API"**
   - Click **Enable**

---

## Step 2: Add API Key to Flutter App

### Option A: Runtime Configuration (Recommended for Development)

In your main.dart or app initialization:

```dart
import 'lib/services/gemini_health_service.dart';
import 'lib/screens/health_monitoring_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health Monitor',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HealthMonitoringScreen(
        geminiApiKey: 'YOUR_GOOGLE_GEMINI_API_KEY', // Replace with your key
      ),
      routes: {
        '/hospitals': (context) => const HospitalScreen(),
      },
    );
  }
}
```

### Option B: Environment Variables (Recommended for Production)

Create a `.env` file in your project root:

```
GEMINI_API_KEY=your_api_key_here
```

Install `flutter_dotenv` package:

```bash
flutter pub add flutter_dotenv
```

Use it in your app:

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await dotenv.load();
  runApp(const MyApp());
}

// Later in your code:
final geminiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
```

---

## Step 3: Update pubspec.yaml Dependencies

Already done! Your `pubspec.yaml` now includes:

- `google_generative_ai: ^0.4.0` - Gemini AI package

Run:

```bash
cd flutter_tbc_app_final
flutter pub get
```

---

## Step 4: Integrate Health Monitoring Screen

### Add Route to Your Navigation

In your app's main navigation file or home screen, add:

```dart
Navigator.of(context).pushNamed('/health-monitoring');
```

Or use direct navigation:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => HealthMonitoringScreen(
      geminiApiKey: 'YOUR_API_KEY',
    ),
  ),
);
```

### Add to Routes Map

```dart
routes: {
  '/hospitals': (context) => const HospitalScreen(),
  '/health-monitoring': (context) => HealthMonitoringScreen(
    geminiApiKey: 'YOUR_API_KEY',
  ),
},
```

---

## Step 5: How It Works - Health Status Categories

### 1. **NORMAL** ✅ (Green)

**Thresholds**: All vitals within normal range

- HR: 60-100 bpm
- O2: 95-100%
- Temp: 36.5-37.5°C
- BP: <130/85 mmHg

**Recommendation**: "Patient is stable. Continue monitoring."

### 2. **ABNORMAL** ⚠️ (Orange)

**Thresholds**: Minor deviations from normal

- HR slightly elevated/low
- O2 slightly low (90-95%)
- Temp slightly elevated (37.5-38.5°C)
- BP moderately elevated (130-180 systolic)

**Recommendation**: "Suggest rest, hydration, healthy diet. Monitor vitals closely."

- Rest and sleep
- Drink plenty of water
- Light, healthy meals
- Continue monitoring

### 3. **CRITICAL** 🚨 (Red)

**Thresholds**: Dangerous vital signs

- HR: <40 or >120 bpm
- O2: <90%
- Temp: <35°C or >39°C
- BP: >180/120 mmHg

**Recommendation**: "Alert user to visit hospital immediately!"

- Shows red CRITICAL status
- Pops up hospital recommendation dialog
- "Find Hospitals" button navigates to hospital search

---

## Step 6: Send Data from ESP32

### Example ESP32 Code (Arduino/MicroPython)

**Arduino C++ Example**:

```cpp
#include <WiFi.h>
#include <HTTPClient.h>

const char* ssid = "YOUR_WIFI_SSID";
const char* password = "YOUR_WIFI_PASSWORD";
const char* serverUrl = "http://192.168.1.100:8080/health"; // Your server URL

void sendHealthData(float hr, float o2, float temp, float sys, float dia) {
  if (WiFi.status() == WL_CONNECTED) {
    HTTPClient http;

    String jsonData = "{";
    jsonData += "\"heartRate\": " + String(hr) + ",";
    jsonData += "\"oxygenLevel\": " + String(o2) + ",";
    jsonData += "\"temperature\": " + String(temp) + ",";
    jsonData += "\"bloodPressureSystolic\": " + String(sys) + ",";
    jsonData += "\"bloodPressureDiastolic\": " + String(dia);
    jsonData += "}";

    http.begin(serverUrl);
    http.addHeader("Content-Type", "application/json");

    int httpResponse = http.POST(jsonData);
    if (httpResponse == 200) {
      Serial.println("✅ Health data sent!");
    } else {
      Serial.println("❌ Error: " + String(httpResponse));
    }

    http.end();
  }
}
```

**MicroPython Example** (for MicroPython boards):

```python
import urequests
import ujson

def send_health_data(hr, o2, temp, sys, dia):
    data = {
        "heartRate": hr,
        "oxygenLevel": o2,
        "temperature": temp,
        "bloodPressureSystolic": sys,
        "bloodPressureDiastolic": dia
    }

    headers = {"Content-Type": "application/json"}
    try:
        response = urequests.post(
            "http://YOUR_SERVER_IP:8080/health",
            data=ujson.dumps(data),
            headers=headers
        )
        print("✅ Data sent:", response.status_code)
    except Exception as e:
        print("❌ Error:", e)
```

### Flask Server to Receive ESP32 Data

```python
from flask import Flask, request, jsonify
from datetime import datetime

app = Flask(__name__)

@app.route('/health', methods=['POST'])
def receive_health_data():
    try:
        data = request.json

        # Validate data
        required_fields = ['heartRate', 'oxygenLevel', 'temperature',
                         'bloodPressureSystolic', 'bloodPressureDiastolic']

        if not all(field in data for field in required_fields):
            return jsonify({"error": "Missing required fields"}), 400

        print(f"📊 Health Data Received at {datetime.now()}:")
        print(f"   HR: {data['heartRate']} bpm")
        print(f"   O2: {data['oxygenLevel']}%")
        print(f"   Temp: {data['temperature']}°C")
        print(f"   BP: {data['bloodPressureSystolic']}/{data['bloodPressureDiastolic']}")

        # TODO: Store in database, send to Flutter via WebSocket, etc.

        return jsonify({"status": "success"}), 200

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
```

---

## Step 7: AI Analysis Process

### How Gemini Analyzes Health Data

1. **Input**: User enters vitals (or receives from ESP32)
2. **Check Thresholds**: Quick threshold-based categorization
3. **Send to Gemini**:
   - Health values with normal ranges
   - System prompt asking for JSON response
4. **Gemini Response** (JSON):
   ```json
   {
     "status": "ABNORMAL",
     "recommendation": "Suggest rest, hydration, light diet",
     "aiAnalysis": "Oxygen level slightly low. Monitor closely.",
     "alerts": ["Oxygen: 92%"],
     "needsHospital": false
   }
   ```
5. **Display Result**: Show status card with recommendation & alerts
6. **Take Action**: If critical, show hospital recommendation dialog

### Fallback Logic

If Gemini API is unavailable, the app automatically uses **threshold-based assessment**:

- Normal ranges pre-defined
- Quick local calculation
- No API call required
- Ensures app works without internet

---

## Step 8: Run the App

```bash
# Navigate to project
cd flutter_tbc_app_final

# Get dependencies
flutter pub get

# Run on device
flutter run

# Or run with specific device
flutter devices  # List available devices
flutter run -d <device_id>
```

---

## Step 9: Testing Health Monitoring

### Test Scenario 1: Normal Vitals

- HR: 75 bpm
- O2: 98%
- Temp: 37°C
- BP: 120/80 mmHg

**Expected**: ✅ NORMAL status, "Patient is stable"

### Test Scenario 2: Abnormal Vitals

- HR: 105 bpm (slightly elevated)
- O2: 92% (slightly low)
- Temp: 38°C (slightly elevated)
- BP: 150/90 mmHg

**Expected**: ⚠️ ABNORMAL status, "Suggest rest, hydration..."

### Test Scenario 3: Critical Vitals

- HR: 130 bpm (dangerously high)
- O2: 85% (critically low)
- Temp: 39.5°C (fever)
- BP: 180/110 mmHg

**Expected**: 🚨 CRITICAL status, Hospital recommendation popup

---

## Step 10: Integration with Hospital Screen

When user clicks "Find Hospitals" from critical alert:

1. Hospital screen opens with current location
2. Searches for nearest hospitals within 5 km
3. Uses Places API to get real hospital data
4. Shows hospital list with Call & Navigation buttons

---

## Troubleshooting

### "REQUEST_DENIED" Error

**Problem**: Gemini API key not valid or billing not enabled
**Solution**:

- Verify API key is correct
- Check Google AI Studio: https://aistudio.google.com/
- Enable Vertex AI API in Google Cloud Console

### "Empty response from Gemini"

**Problem**: API timeout or network issue
**Solution**:

- App automatically falls back to threshold logic
- Check internet connection
- Verify API rate limits not exceeded

### Health monitoring screen not showing

**Problem**: Screen not added to navigation
**Solution**:

- Add route to your `MaterialApp`
- Import `health_monitoring_screen.dart`
- Pass Gemini API key to constructor

---

## Security Best Practices

### ❌ DON'T

```dart
// ❌ Hard-coded key in source code
const String apiKey = 'AIzaSyD...';
```

### ✅ DO

```dart
// ✅ Use environment variables
import 'package:flutter_dotenv/flutter_dotenv.dart';
final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

// ✅ Or pass at runtime
HealthMonitoringScreen(geminiApiKey: apiKey)

// ✅ Restrict API key in Google Cloud Console:
//    - Only allow your app package + SHA-1
//    - Enable only required APIs
//    - Set usage quotas
```

---

## Files Created/Modified

1. **`lib/services/gemini_health_service.dart`** ✅ NEW
   - `HealthSensorData` class: Receives ESP32 vitals
   - `HealthAssessment` class: AI recommendation result
   - `GeminiHealthService` class: Main AI analysis logic

2. **`lib/screens/health_monitoring_screen.dart`** ✅ NEW
   - UI for manual vital input with sliders
   - Displays vital sliders for HR, O2, Temp, BP
   - Shows AI assessment cards
   - Hospital recommendation button

3. **`pubspec.yaml`** ✅ MODIFIED
   - Added `google_generative_ai: ^0.4.0`

---

## Next Steps

1. **Get Gemini API Key**: Visit https://aistudio.google.com/
2. **Add Key to App**: Replace `YOUR_GOOGLE_GEMINI_API_KEY` in code
3. **Run `flutter pub get`**: Install dependencies
4. **Test Health Monitoring**: Use test scenarios above
5. **Connect ESP32** (Optional): Send real sensor data via server
6. **Deploy**: Restrict API key to your app + SHA-1 in GCP Console

---

## Resources

- **Google Generative AI Docs**: https://ai.google.dev/
- **Flutter Gemini Package**: https://pub.dev/packages/google_generative_ai
- **Google AI Studio**: https://aistudio.google.com/
- **Google Cloud Console**: https://console.cloud.google.com/

---

**Need Help?**  
If the Gemini API key isn't working or you need to configure it differently, let me know!
