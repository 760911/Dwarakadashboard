import 'package:flutter/material.dart';
import 'forgot_form.dart';

class ForgotDesktop extends StatelessWidget {
  const ForgotDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Center(
            child: SizedBox(
              width: 450,
              height: 550,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  
                  Image.asset(
                    "assets/images/group_30.png",
                    fit: BoxFit.cover,
                  ),

                  
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 480, 
                      child: Image.asset(
                        "assets/images/group_26.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Expanded(
          flex: 6,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: SizedBox(
                width: 420,
                child: ForgotForm(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
