import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/about_page.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/onboarding_page.dart';
import 'package:spendingbee_web_user/onboarding/pricing_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';
 
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SPENDINGBEE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const OnboardingPage(),
    );
  }
}

 