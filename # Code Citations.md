# Code Citations

## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK
```


## License: unknown
https://github.com/Frolle/Schmaps/blob/1ed2d44f99d55d7a24920d3e95252bcb098e73f6/AndroidManifest.xml~

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```
```


## License: unknown
https://github.com/cph-cachet/flutter-plugins/blob/1a09f176126db5fdbcced77b9539768c8e602bf5/packages/carp_background_location/README.md

```
Perfect! I've created a complete, production-ready **LiveNearbyHospitals** widget. Here's what's included:

## ✅ **Complete Implementation**

**File Created:** [lib/screens/live_nearby_hospitals.dart](lib/screens/live_nearby_hospitals.dart)

### **Features:**

1. **✅ Location Permissions & GPS**
   - Automatically requests location permissions
   - Gets real-time position via `Geolocator.getCurrentPosition()`
   - Falls back to last known position if timeout
   - Shows loading indicator while acquiring location

2. **✅ Google Places API v1 Integration**
   - Endpoint: `https://places.googleapis.com/v1/places:searchNearby`
   - POST request with proper headers (`X-Goog-Api-Key`, `X-Goog-FieldMask`)
   - **Request parameters:**
     - `includedTypes: ["hospital"]`
     - `maxResultCount: 5` (top 5 only)
     - `rankPreference: "DISTANCE"` (nearest first)
     - `locationRestriction: circle` (25 km radius around user)
   - Optimized field mask to reduce API costs

3. **✅ Map UI with Markers**
   - **Blue marker** = User's location with 25 km search radius circle
   - **Red markers** = 5 nearby hospitals
   - Info windows showing hospital name & address
   - Click markers to animate map to that location
   - Tap hospital in list to show on map

4. **✅ Hospital List Display**
   - Shows all 5 hospitals below map
   - Ranked by distance
   - Tap directions button to navigate map to hospital

5. **✅ Error Handling**
   - Location permission denial
   - API errors with retry button
   - Timeout fallback to last known position

### **Permissions Already in AndroidManifest.xml:**
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```
```

