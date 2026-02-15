# Code Examples - TBC Health Monitor Auth System

## Quick Reference Guide

---

## 1. Authentication Service Usage

### Initialize AuthService

```dart
import 'package:tbc_therma_bio_checker/services/auth_service.dart';

final authService = AuthService();
```

### Sign In with Email

```dart
final user = await authService.signInWithEmail(
  'user@example.com',
  'password123'
);

if (user != null) {
  print('Logged in: ${user.email}');
  // Navigate to home screen
}
```

### Sign Up with Email & OTP

```dart
// Step 1: Generate OTP
final otp = authService.generateOTP(); // Returns "123456"

// Step 2: Send OTP to email
final sent = await authService.sendOTPEmail('user@example.com', otp);

// Step 3: Save OTP record (with 5-min expiry)
await authService.saveOTPRecord('user@example.com', otp);

// Step 4: User receives email and enters OTP

// Step 5: Verify OTP
final verified = await authService.verifyOTP('user@example.com', '123456');

if (verified) {
  // Step 6: Create account
  final user = await authService.signUpWithEmail(
    'user@example.com',
    'password123'
  );
  print('Account created: ${user?.email}');
}
```

### Sign In with Google

```dart
final user = await authService.signUpWithGoogle();

if (user != null) {
  print('Google Sign-In successful: ${user.email}');
  // User document automatically created in Firestore
}
```

### Get Current User

```dart
final currentUser = authService.getCurrentUser();

if (currentUser != null) {
  print('Current user: ${currentUser.email}');
  print('UID: ${currentUser.uid}');
}
```

### Listen to Auth State Changes

```dart
authService.authStateChanges().listen((user) {
  if (user == null) {
    print('User signed out');
  } else {
    print('User signed in: ${user.email}');
  }
});
```

### Sign Out

```dart
await authService.signOut();
print('Signed out successfully');
```

---

## 2. Health Records Management

### Save Health Record (Auto-expires in 5 days)

```dart
final user = authService.getCurrentUser();

if (user != null) {
  await authService.saveHealthRecord(
    user.uid,
    '36.5',          // Temperature (°C)
    '72',            // Heart Rate (BPM)
    '120/80'         // Blood Pressure (mmHg)
  );
  print('Health record saved');
}
```

### Retrieve Last 5 Days of Records

```dart
final user = authService.getCurrentUser();

if (user != null) {
  final records = await authService.getHealthRecords(user.uid);

  for (var record in records) {
    print('Temperature: ${record['temperature']}°C');
    print('Heart Rate: ${record['heartRate']} BPM');
    print('Blood Pressure: ${record['bloodPressure']}');
    print('Recorded at: ${record['recordedAt']}');
  }
}
```

### Auto-Delete Expired Records

```dart
final user = authService.getCurrentUser();

if (user != null) {
  await authService.deleteExpiredRecords(user.uid);
  print('Expired records deleted');
}
```

---

## 3. UI Integration Examples

### In StatefulWidget

```dart
class HealthDashboard extends StatefulWidget {
  @override
  State<HealthDashboard> createState() => _HealthDashboardState();
}

class _HealthDashboardState extends State<HealthDashboard> {
  final AuthService _authService = AuthService();
  List<Map<String, dynamic>> _records = [];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  void _loadRecords() async {
    final user = _authService.getCurrentUser();
    if (user != null) {
      final records = await _authService.getHealthRecords(user.uid);
      setState(() => _records = records);
    }
  }

  void _saveRecord(String temp, String hr, String bp) async {
    final user = _authService.getCurrentUser();
    if (user != null) {
      await _authService.saveHealthRecord(user.uid, temp, hr, bp);
      _loadRecords(); // Refresh list
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _records.length,
      itemBuilder: (context, index) {
        final record = _records[index];
        return ListTile(
          title: Text('Record ${index + 1}'),
          subtitle: Text(
            'Temp: ${record['temperature']}°C | '
            'HR: ${record['heartRate']} BPM | '
            'BP: ${record['bloodPressure']}'
          ),
        );
      },
    );
  }
}
```

### StreamBuilder for Auth State

```dart
StreamBuilder<User?>(
  stream: authService.authStateChanges(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const CircularProgressIndicator();
    }

    if (snapshot.hasData && snapshot.data != null) {
      return MainAppScreen(); // User logged in
    }

    return AuthScreen(); // User not logged in
  },
)
```

---

## 4. Error Handling

### Complete Sign-In with Error Handling

```dart
void handleSignIn() async {
  try {
    setState(() => isLoading = true);

    final user = await authService.signInWithEmail(email, password);

    if (user != null) {
      // Success - navigate to home
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => MainAppScreen()),
      );
    } else {
      // Firebase returned null (shouldn't happen with proper auth)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign in failed')),
      );
    }
  } on FirebaseAuthException catch (e) {
    // Firebase-specific errors
    String message = 'Sign in failed';

    if (e.code == 'user-not-found') {
      message = 'User not found';
    } else if (e.code == 'wrong-password') {
      message = 'Wrong password';
    } else if (e.code == 'invalid-email') {
      message = 'Invalid email address';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  } catch (e) {
    // Generic error
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  } finally {
    setState(() => isLoading = false);
  }
}
```

### OTP Verification with Retries

```dart
void handleVerifyOTP() async {
  final enteredOTP = otpController.text.trim();

  if (enteredOTP.length != 6) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP must be 6 digits')),
    );
    return;
  }

  setState(() => isLoading = true);

  try {
    final isValid = await authService.verifyOTP(email, enteredOTP);

    if (isValid) {
      // OTP verified - create account
      final user = await authService.signUpWithEmail(email, password);

      if (user != null) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => MainAppScreen()),
        );
      }
    } else {
      // OTP invalid or expired
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid or expired OTP')),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  } finally {
    setState(() => isLoading = false);
  }
}
```

---

## 5. Firestore Data Queries

### Custom Query - Get Records from Last 24 Hours

```dart
Future<List<Map<String, dynamic>>> getRecordsLast24Hours(String uid) async {
  final now = DateTime.now();
  final yesterday = now.subtract(Duration(hours: 24));

  final snapshot = await FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .collection('health_records')
      .where('recordedAt', isGreaterThan: yesterday)
      .orderBy('recordedAt', descending: true)
      .get();

  return snapshot.docs.map((doc) => doc.data()).toList();
}
```

### Custom Query - Get Records by Date Range

```dart
Future<List<Map<String, dynamic>>> getRecordsByDateRange(
  String uid,
  DateTime startDate,
  DateTime endDate,
) async {
  final snapshot = await FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .collection('health_records')
      .where('recordedAt', isGreaterThanOrEqualTo: startDate)
      .where('recordedAt', isLessThanOrEqualTo: endDate)
      .orderBy('recordedAt', descending: true)
      .get();

  return snapshot.docs.map((doc) => doc.data()).toList();
}
```

### Get User Profile

```dart
Future<Map<String, dynamic>?> getUserProfile(String uid) async {
  final doc = await FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .get();

  return doc.data();
}
```

---

## 6. Validation Helpers

### Email Validation

```dart
bool isValidEmail(String email) {
  final regex = RegExp(
    r'^[^@]+@[^@]+\.[^@]+$',
  );
  return regex.hasMatch(email);
}

// Usage
if (!isValidEmail(emailInput)) {
  print('Invalid email');
}
```

### Password Validation

```dart
bool isValidPassword(String password) {
  return password.length >= 6;
}

// Usage
if (!isValidPassword(passwordInput)) {
  print('Password too short (minimum 6 characters)');
}
```

### OTP Validation

```dart
bool isValidOTP(String otp) {
  final regex = RegExp(r'^[0-9]{6}$');
  return regex.hasMatch(otp);
}

// Usage
if (!isValidOTP(otpInput)) {
  print('OTP must be 6 digits');
}
```

---

## 7. Complete Authentication Flow Example

```dart
class CompleteAuthFlow extends StatefulWidget {
  @override
  State<CompleteAuthFlow> createState() => _CompleteAuthFlowState();
}

class _CompleteAuthFlowState extends State<CompleteAuthFlow> {
  final AuthService _authService = AuthService();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isSignUp = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void handleAuthentication() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (!_isValidInputs(email, password)) return;

    if (isSignUp) {
      // Sign Up Flow
      final otp = _authService.generateOTP();
      final sent = await _authService.sendOTPEmail(email, otp);

      if (sent) {
        await _authService.saveOTPRecord(email, otp);
        // Navigate to OTP screen
      }
    } else {
      // Sign In Flow
      final user = await _authService.signInWithEmail(email, password);
      if (user != null) {
        // Navigate to home
      }
    }
  }

  bool _isValidInputs(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      _showError('Please fill all fields');
      return false;
    }
    if (!email.contains('@')) {
      _showError('Invalid email');
      return false;
    }
    if (password.length < 6) {
      _showError('Password too short');
      return false;
    }
    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: emailController, hint: 'Email'),
        TextField(controller: passwordController, hint: 'Password'),
        ElevatedButton(
          onPressed: handleAuthentication,
          child: Text(isSignUp ? 'Sign Up' : 'Sign In'),
        ),
        TextButton(
          onPressed: () => setState(() => isSignUp = !isSignUp),
          child: Text(isSignUp
              ? 'Have account? Sign In'
              : 'No account? Sign Up'),
        ),
      ],
    );
  }
}
```

---

## 8. Debugging Tips

### Check Auth State

```dart
print('Current user: ${FirebaseAuth.instance.currentUser?.email}');
```

### Check Firestore Data

```dart
// In Firebase Console: Firestore > Data Tab
// Navigate to: users > {uid} > health_records
```

### Print User Document

```dart
final doc = await FirebaseFirestore.instance
    .collection('users')
    .doc(uid)
    .get();

print(doc.data()); // See all fields
```

### Monitor OTP Expiry

```dart
final otpDoc = await FirebaseFirestore.instance
    .collection('otp_records')
    .doc(email)
    .get();

final expiresAt = otpDoc['expiresAt'].toDate();
print('OTP expires at: $expiresAt');
```

---

## Notes

- All timestamps use Firestore server timestamps (recommended)
- Records automatically expire after 5 days
- OTP valid for only 5 minutes
- Email/Password minimum 6 characters
- OTP is 6 digits
- Use `.trim()` on user inputs to remove whitespace
