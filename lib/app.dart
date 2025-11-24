
import 'package:dwarakadashboard/pages/login_page.dart';
import 'package:flutter/material.dart';

void main() => runApp(const HQApp());

class HQApp extends StatelessWidget {
  const HQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:const LoginPage(),
    );
  }
}
