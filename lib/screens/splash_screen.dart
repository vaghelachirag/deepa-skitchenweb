import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../providers/splash_provider.dart';
import 'home_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(splashProvider.notifier).state = false;

    // Wait 3 seconds before navigating to HomeScreen
    Future.delayed(const Duration(seconds: 3), () {
      ref.read(splashProvider.notifier).state = false;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final showSplash = ref.watch(splashProvider);

    return Scaffold(
      body: showSplash
          ? Stack(
              fit: StackFit.expand,
              children: [
                // 🖼️ Background Image
                Image.asset(
                  "assets/images/backgroundimage.jpg", // ← your splash image
                  fit: BoxFit.cover,
                ),

                // 🖤 Dark overlay (optional for readability)
                Container(color: Colors.black.withOpacity(0.4)),

                // 🌟 Center Content
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo circle or text
                      Container(
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Text(
                          "PT", // short logo
                          style: TextStyle(
                            fontSize: 42,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // App Name
                      const Text(
                        "Deepa's Kitchen",
                        style: TextStyle(
                          fontSize: 26,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // Progress indicator (optional)
                      const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    ],
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}
