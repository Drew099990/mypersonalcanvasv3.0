import "package:flutter/material.dart";

import "home.dart";

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _splashDurationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    _splashDurationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..addStatusListener(_handleSplashDuration);
    _splashDurationController.forward();
  }

  void _handleSplashDuration(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute<void>(builder: (_) => const Home()));
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _splashDurationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("app-splash"),
      backgroundColor: const Color.fromARGB(221, 209, 238, 218),
      body: Center(
        child: RotationTransition(
          turns: _rotationController,
          child: ClipOval(
            child: Image.asset(
              "lib/assets/logo.jpg",
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
