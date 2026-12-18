import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends State<EmailVerificationScreen> {
  bool _isSending = false;
  bool _isChecking = false;
  bool _isVerified = false;

  User? get _user => FirebaseAuth.instance.currentUser;

  Future<void> _sendVerificationEmail() async {
    final user = _user;

    if (user == null) {
      _showMessage('No signed-in user was found.');
      return;
    }

    setState(() => _isSending = true);

    try {
      await user.sendEmailVerification();

      if (!mounted) return;
      _showMessage('Verification email sent. Please check your inbox.');
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(error.message ?? 'Could not send verification email.');
    } catch (error) {
      if (!mounted) return;
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

  Future<void> _checkVerification() async {
    final user = _user;

    if (user == null) {
      _showMessage('No signed-in user was found.');
      return;
    }

    setState(() => _isChecking = true);

    try {
      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;
      final verified = refreshedUser?.emailVerified ?? false;

      if (!mounted) return;

      setState(() => _isVerified = verified);

      if (verified) {
        _showMessage('Your email has been verified successfully.');
      } else {
        _showMessage('Your email is not verified yet. Please check your inbox.');
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(error.message ?? 'Could not check verification status.');
    } catch (error) {
      if (!mounted) return;
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isChecking = false);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Email Verification'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isVerified ? Icons.verified : Icons.mark_email_unread_outlined,
                size: 90,
                color: _isVerified ? Colors.green : Colors.blue,
              ),
              const SizedBox(height: 24),
              Text(
                _isVerified ? 'Email Verified!' : 'Verify Your Email',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                user?.email ?? 'No signed-in email account found.',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                _isVerified
                    ? 'Your email address has been successfully verified.'
                    : 'Please check your inbox and click the verification link sent to your email address.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: user == null || _isSending
                      ? null
                      : _sendVerificationEmail,
                  child: _isSending
                      ? const CircularProgressIndicator()
                      : const Text('Resend Verification Email'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: user == null || _isChecking
                      ? null
                      : _checkVerification,
                  child: _isChecking
                      ? const CircularProgressIndicator()
                      : const Text('I Have Verified My Email'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
