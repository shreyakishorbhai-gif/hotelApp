import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'homescreen.dart';
import 'package:travelhotelapp/Api/api_service.dart';
import '../google_auth/google_auth.dart';

final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;

  Future<void> _handleGoogleSignIn() async {
    setState(() => isLoading = true);

    try {
      bool result = await FirebaseServices().signInWithGoogle();
      if (!result) throw Exception("Google Sign-In failed");

      // Call API
      final visitorToken = await ApiService.registerDevice();
      final hotels = await ApiService.fetchPopularStays(visitorToken);

      // Save token for future launches
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('visitorToken', visitorToken);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                HomeScreen(visitorToken: visitorToken, properties: hotels),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Login Page")),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton.icon(
                onPressed: _handleGoogleSignIn,
                icon: const Icon(Icons.login),
                label: const Text("Continue with Google"),
              ),
      ),
    );
  }
}
