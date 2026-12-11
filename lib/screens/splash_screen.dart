import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/user_service.dart';
import 'dashboard_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import 'access_denied_screen.dart';

class SplashScreen extends StatefulWidget {
  final Widget nextScreen;

  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  final UserService _userService = UserService();

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    _timer = Timer(const Duration(seconds: 7), () {
      _navigateAfterSplash();
    });
  }

  Future<void> _navigateAfterSplash() async {
    if (!mounted) return;

    Widget destination = widget.nextScreen;

    try {
      final user = FirebaseAuth.instance.currentUser;

      // No active Firebase session: show login.
      if (user == null) {
        destination = widget.nextScreen;
      } else {
        // Retrieve role and account status from Firestore.
        final access = await _userService.getUserAccess(user.uid);

        if (!mounted) return;

        if (access == null || access['isActive'] != true) {
          destination = const AccessDeniedScreen();
        } else {
          switch (access['role']) {
            case 'parent':
              destination = const DashboardScreen();
              break;

            case 'admin':
              destination = const AdminDashboardScreen();
              break;

            case 'educator':
              // Educator dashboard is not implemented yet.
              destination = const AccessDeniedScreen();
              break;

            default:
              await FirebaseAuth.instance.signOut();
              destination = const AccessDeniedScreen();
          }
        }
      }
    } catch (e) {
      debugPrint('Splash session check failed: $e');

      try {
        await FirebaseAuth.instance.signOut();
      } catch (signOutError) {
        debugPrint('Sign out failed: $signOutError');
      }

      destination = const AccessDeniedScreen();
    }

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => destination,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 1000),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: SizedBox.expand(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Image.asset(
              'assets/images/wonderspace_splash.png',
              fit: BoxFit.contain,
              alignment: Alignment.center,
            ),
          ),
        ),
      ),
    );
  }
}
