import 'package:flutter/material.dart';
import '../auth/guest_auth.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// Allows users to choose how they want to enter MobiFlex.
class WelcomeScreen extends StatefulWidget {
  /// Creates the welcome screen.
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _isLoading = false;

  Future<void> _continueAsGuest() async {
    // Prevent multiple requests if the button is pressed repeatedly.
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      await signInAsGuest();
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to continue as guest. Please try again.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // Open the selected authentication screen.
  void _openScreen(Widget screen) {
    Navigator.of(
      context,
    ).push<void>(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'MobiFlex',
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              const SizedBox(height: 32),

              FilledButton(
                onPressed: _isLoading ? null : _continueAsGuest,
                child: Text(
                  _isLoading ? 'Continuing...' : 'Continue without account',
                ),
              ),

              const SizedBox(height: 12),

              OutlinedButton(
                onPressed:
                    _isLoading
                        ? null
                        : () => _openScreen(const RegisterScreen()),
                child: const Text('Create account'),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed:
                    _isLoading ? null : () => _openScreen(const LoginScreen()),
                child: const Text('Already have an account? Log in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
