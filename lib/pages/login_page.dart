import 'package:flutter/material.dart';
import '../responsive/responsive_layout.dart';
import '../widgets/login/header_desktop.dart';
import '../widgets/login/header_mobile.dart';
import '../widgets/login/header_tablet.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobile(context),
      tablet: _buildTablet(context),
      desktop: _buildDesktop(context),
    );
  }


  Widget _buildDesktop(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          Expanded(
            flex: 3, 
            child: HeaderDesktop(), 
          ),
          Expanded(
            flex: 6,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 420,
                  ),
                  child: _loginForm(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

 
  Widget _buildTablet(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              Flexible(
                flex: 4,
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: const HeaderTablet(),
                ),
              ),
              Flexible(
                flex: 5,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 380,
                      ),
                      child: _loginForm(),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }


  Widget _buildMobile(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const HeaderMobile(),
          const SizedBox(height: 20),
          _loginForm(),
        ],
      ),
    );
  }


  Widget _loginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Welcome Back, Admin",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text("Sign in to continue manage your project"),

        const SizedBox(height: 25),

        const Text("Email Address"),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            hintText: "Email Address",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),

        const SizedBox(height: 15),

        const Text("Password"),
        const SizedBox(height: 6),
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            hintText: "Password",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),

        const SizedBox(height: 15),

        const Text("Project"),
        const SizedBox(height: 6),
        DropdownButtonFormField(
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          items: const [
            DropdownMenuItem(
                value: "Dwaraka Pride", child: Text("Dwaraka Pride")),
            DropdownMenuItem(
                value: "HQ Spaces", child: Text("HQ Spaces")),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Row(
              children: [
                Checkbox(value: false, onChanged: null),
                Text("Remember me"),
              ],
            ),
            Text("Forgot Password?"),
          ],
        ),

        const SizedBox(height: 15),

        SizedBox(
          width: double.infinity,
          height: 45,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
            onPressed: () {},
            child:
                const Text("Login", style: TextStyle(color: Colors.white)),
          ),
        ),

        const SizedBox(height: 15),

        SizedBox(
          width: double.infinity,
          height: 45,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.black),
            ),
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/google.png",
                    width: 22, height: 22),
                const SizedBox(width: 10),
                const Text("Continue with Google",
                    style: TextStyle(color: Colors.black)),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),
        const Center(child: Text("© 2024 The Headquarters Space")),
      ],
    );
  }
}
