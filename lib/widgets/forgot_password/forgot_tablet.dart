import 'package:flutter/material.dart';
import 'forgot_form.dart';

class ForgotTablet extends StatelessWidget {
  const ForgotTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset("assets/images/group_30.png", fit: BoxFit.cover),
                  Image.asset("assets/images/group_26.png", fit: BoxFit.contain),

                  
                  
                ],
              ),
            ),
          ),

          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                child: ForgotForm(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
