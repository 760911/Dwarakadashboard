import 'package:flutter/material.dart';
import 'forgot_form.dart';

class ForgotMobile extends StatelessWidget {
  const ForgotMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
         
            SizedBox(
              height: height * 0.30, 
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    "assets/images/group_30.png",
                    fit: BoxFit.cover,
                  ),
                  Image.asset(
                    "assets/images/group_26.png",
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

           
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const ForgotForm(),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
