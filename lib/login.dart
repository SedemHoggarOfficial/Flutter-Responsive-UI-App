import 'package:flutter/material.dart';
import 'package:flutter_reponsive_ui_app/constants.dart';
import 'package:flutter_reponsive_ui_app/convertor.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

enum BackButtonShape { ROUND, RECTANGULAR }

class LoginPageOne extends StatefulWidget {
  const LoginPageOne({super.key});

  @override
  State<LoginPageOne> createState() => _LoginPageOneState();
}

class _LoginPageOneState extends State<LoginPageOne>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    // Simple infinite left-right animation
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _offsetAnimation = Tween<double>(begin: -5, end: 5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background + main content
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color(0xFF4B39EF),
                  Color(0xFFEE8B60),
                ],
              ),
            ),
            child: ResponsiveScaledBox(
              width: ResponsiveValue<double>(
                context,
                defaultValue: 450,
                conditionalValues: [
                  Condition.equals(name: MOBILE, value: 450),
                  Condition.equals(name: TABLET, value: 801),
                  Condition.equals(name: 'LARGE-TABLET', value: 1001),
                  Condition.equals(name: DESKTOP, value: 1920),
                ],
              ).value,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: ResponsiveValue<double>(
                        context,
                        defaultValue: 450,
                        conditionalValues: [
                          Condition.equals(name: MOBILE, value: 450),
                          Condition.largerThan(name: MOBILE, value: 570),
                        ],
                      ).value,
                    ),
                    child: _buildLoginContent(context),
                  ),
                ),
              ),
            ),
          ),

          // Animated circular back button at bottom center
          _buildBackButton(BackButtonShape.ROUND),
          //_buildBackButton(BackButtonShape.RECTANGULAR)
          
        ],
      ),
    );
  }

  // 1️⃣ First, define your enum above the class:


// 2️⃣ Then define this method inside your State class:
Widget _buildBackButton(BackButtonShape shape) {
  return Positioned(
    bottom: 30,
    left: 0,
    right: 0,
    child: Center(
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          width: shape == BackButtonShape.ROUND ? 60 : 160,
          height: shape == BackButtonShape.ROUND ? 60 : 60,
          decoration: BoxDecoration(
            shape: shape == BackButtonShape.ROUND
                ? BoxShape.circle
                : BoxShape.rectangle,
            borderRadius: shape == BackButtonShape.ROUND
                ? null
                : BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [Color(0xFF5B3FFF), Color(0xFF4B39EF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: shape == BackButtonShape.ROUND
                ? const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 30,
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _offsetAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(_offsetAnimation.value, 0),
                            child: child,
                          );
                        },
                        child: Icon(Icons.arrow_back_rounded,
                            color: Colors.white, size: 26),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Go Back",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    ),
  );
}


  Widget _buildLoginContent(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 0, bottom: 32),
          child: Text(
            "sedem.co",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),

        // Login card
        Card(
          color: ResponsiveValue<Color>(
            context,
            defaultValue: Colors.white,
            conditionalValues: [
              Condition.equals(name: TABLET, value: const Color.fromARGB(255, 255, 213, 211)),
              Condition.equals(name: 'LARGE-TABLET', value: const Color.fromARGB(255, 235, 232, 255)),
              Condition.equals(name: DESKTOP, value: const Color.fromARGB(255, 214, 255, 215)),
              Condition.largerThan(name: DESKTOP, value: const Color.fromARGB(255, 229, 212, 255)),
            ],
          ).value,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 12,
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Get Started",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF101213),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 24),
                  child: Text(
                    "Let’s get started by filling out the form below.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF57636C),
                    ),
                  ),
                ),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF57636C),
                    ),
                    filled: true,
                    fillColor: hexToColor('#f1f4f8'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide: BorderSide(
                        color: hexToColor('#4b39ef'),
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide:
                          const BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF57636C),
                    ),
                    suffixIcon: const Icon(Icons.visibility_off_outlined),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide: BorderSide(
                        color: hexToColor('#4b39ef'),
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(inputBorderRadius),
                      borderSide:
                          const BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B3FFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Create Account",
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding:
                      const EdgeInsets.only(top: 8, bottom: 24, left: 16, right: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Or sign up with",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: hexToColor('#57636c'),
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                ),
                Column(
                  children: [
                    _socialButton(
                      icon: Icons.g_mobiledata_rounded,
                      text: "Continue with Google",
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    _socialButton(
                      icon: Icons.apple,
                      text: "Continue with Apple",
                      onPressed: () {},
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: RichText(
                    text: TextSpan(
                      text: "Don’t have an account? ",
                      style: GoogleFonts.plusJakartaSans(
                        color: hexToColor('#101213'),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: "Sign up here",
                          style: GoogleFonts.plusJakartaSans(
                            color: hexToColor('#4b39ef'),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _socialButton({
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        icon: Icon(icon, size: 24, color: Colors.black),
        label: Text(
          text,
          style: GoogleFonts.plusJakartaSans(
            color: hexToColor('#101213'),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: hexToColor('#e0e3e7'), width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
