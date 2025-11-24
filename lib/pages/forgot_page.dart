import 'package:flutter/material.dart';
import '../responsive/responsive_layout.dart';
import '../widgets/forgot_password/forgot_mobile.dart';
import '../widgets/forgot_password/forgot_tablet.dart';
import '../widgets/forgot_password/forgot_desktop.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveLayout(
        mobile: const ForgotMobile(),
        tablet: const ForgotTablet(),
        desktop: const ForgotDesktop(),
      ),
    );
  }
}
