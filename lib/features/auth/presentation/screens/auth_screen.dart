import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import 'otp_verification_screen.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _onEmailSubmit() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      _showError('Please enter a valid email.');
      return;
    }

    final authController = ref.read(authControllerProvider.notifier);
    await authController.sendOtp(email);
    
    final state = ref.read(authControllerProvider);
    if (state.hasError) {
      _showError(state.error.toString());
    } else {
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => OtpVerificationScreen(email: email)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'CareerOS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Log in to simulate your career growth.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge?.copyWith(fontSize: 16),
                ),
                const SizedBox(height: 48),

                // Email Input
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: colors.onSurface),
                  decoration: const InputDecoration(
                    hintText: 'name@example.com',
                  ),
                ),
                const SizedBox(height: 16),

                // Continue with Email
                ElevatedButton(
                  onPressed: isLoading ? null : _onEmailSubmit,
                  child: isLoading 
                      ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: colors.surface))
                      : const Text('Continue with Email', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
                
                const SizedBox(height: 32),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('OR', style: theme.textTheme.labelLarge?.copyWith(fontSize: 12)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 32),

                // Google Sign In
                OutlinedButton.icon(
                  onPressed: isLoading ? null : () => ref.read(authControllerProvider.notifier).signInWithGoogle(),
                  icon: Icon(Icons.g_mobiledata, color: colors.onSurface, size: 28),
                  label: const Text('Continue with Google', style: TextStyle(fontSize: 15)),
                ),
                const SizedBox(height: 16),

                // Apple Sign In
                OutlinedButton.icon(
                  onPressed: isLoading ? null : () => ref.read(authControllerProvider.notifier).signInWithApple(),
                  icon: Icon(Icons.apple, color: colors.onSurface, size: 24),
                  label: const Text('Continue with Apple', style: TextStyle(fontSize: 15)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
