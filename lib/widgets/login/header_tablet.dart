import 'package:flutter/material.dart';

class HeaderTablet extends StatelessWidget {
  const HeaderTablet({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // IMAGE SIDE (fixed proportion, prevents overflow)
          SizedBox(
            width: size.width * 0.33, // 33% of tablet width
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),

              // Keep image ratio safe
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  "assets/images/group_26.png",
                  fit: BoxFit.cover,     // Shows FULL IMAGE
                ),
              ),
            ),
          ),

          const SizedBox(width: 30),

          // Right side is EMPTY (LoginPage provides form)
          Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}
