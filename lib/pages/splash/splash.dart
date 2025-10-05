import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/authentication/loginpage/login/loginScreen.dart';
  
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate after 3 seconds ..
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const loginpage());  
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFB2DFDB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // App Logo and Name ..
              Image(
                image: AssetImage('assets/logo/LogoAndName.png'),  
               ),
            ],
          ),
        ),
      ),
    );
  }
}
