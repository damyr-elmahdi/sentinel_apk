import 'package:flutter/material.dart';

/// Shown while `AuthController` checks for a stored token, so no
/// network-dependent screen mounts before we know if we're logged in.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
