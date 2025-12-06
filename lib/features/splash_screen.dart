import 'package:flutter/material.dart';

import 'counter/presentation/pages/counter_page.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      // context.pushNamedAndRemoveUntil(Routes.loginScreen,predicate: (route)=>false);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const CounterPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/splash1.png',
              fit: BoxFit.contain,
              width: 300,
              height: 300,
            ),
          ),
        ],
      ),
    );
  }
}
