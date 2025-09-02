import 'package:book_list/features/book_list/view/screens/book_list_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
   SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  AnimationController ? controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    navigateToHome();
  }
  navigateToHome() {
    Future.delayed(const Duration(seconds: 3), () {
      if (kDebugMode) {
        print("Navigating to Home Screen");
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BookListScreen()),
      );
    });
  }


 @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: Tween(begin: 0.8, end: 1.2).animate(
            CurvedAnimation(
              parent: controller!,
              curve: Curves.easeInOut,
            ),
          ),
          child: Text(
             "Book List",
            style: TextStyle(fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,)
          ),
        )
      ),
    );
  }
}