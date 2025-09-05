// auth_wrapper.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zestyfoodapp/Pages/onboard.dart';
import 'package:zestyfoodapp/Pages/login.dart';
import 'package:zestyfoodapp/Pages/home.dart';
import 'user_session.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isLoading = true;
  bool _hasCompletedOnboarding = false;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkAppState();
  }

  void _checkAppState() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      // Check onboarding status
      bool onboardingComplete = prefs.getBool('onboarding_complete') ?? false;

      // Check login status
      bool isLoggedIn = UserSession().isLoggedIn;

      setState(() {
        _hasCompletedOnboarding = onboardingComplete;
        _isLoggedIn = isLoggedIn;
        _isLoading = false;
      });
    } catch (e) {
      // In case of error, show onboarding
      setState(() {
        _hasCompletedOnboarding = false;
        _isLoggedIn = false;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.orange.shade50,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Zesty Foods",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 20),
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
              ),
            ],
          ),
        ),
      );
    }

    // Navigation logic:
    // 1. If onboarding not completed -> show Onboard
    // 2. If onboarding completed but not logged in -> show Login
    // 3. If both completed and logged in -> show Home
    if (!_hasCompletedOnboarding) {
      return const Onboard();
    } else if (!_isLoggedIn) {
      return const LogIn();
    } else {
      return const Home();
    }
  }
}
