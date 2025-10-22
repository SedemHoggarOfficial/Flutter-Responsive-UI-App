import 'package:flutter/material.dart';
import 'package:flutter_reponsive_ui_app/constants.dart';
import 'package:flutter_reponsive_ui_app/convertor.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
//import 'responsive_text_theme.dart';

class LoginPageTwo extends StatelessWidget {
  const LoginPageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;
    //final pixelRatio = MediaQuery.of(context).devicePixelRatio;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF4B39EF), // purple top
              Color(0xFFEE8B60), // orange bottom
            ],
            stops: [0, 1]
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //Branding outside the card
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
                  //Card
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: ResponsiveValue<double>(
                        context,
                        defaultValue: 450,
                        conditionalValues: [
                          Condition.equals(name: MOBILE, value: 450),
                          // Condition.equals(name: TABLET, value: 570),
                          // Condition.equals(name: DESKTOP, value: 700),
                          // Condition.largerThan(name: DESKTOP, value: 900),
                        ],
                      ).value,
                    ),
                    child: Card(
                      //color: Colors.white,
                      color: ResponsiveValue<Color>(
                        context,
                        defaultValue: Colors.white,
                        conditionalValues: [
                          Condition.equals(name: MOBILE, value: Colors.white),
                          // Condition.equals(name: TABLET, value: const Color.fromARGB(255, 255, 188, 184)),
                          // Condition.equals(name: DESKTOP, value: const Color.fromARGB(255, 156, 244, 159)),
                          // Condition.largerThan(name: DESKTOP, value: const Color.fromARGB(255, 209, 178, 255)),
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
                            // Title
                            Text(
                              "Get Started",
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF101213)
                              ),
                              //style: buildResponsiveTextTheme(context).headlineLarge,
                            ),
                            // Subtitle
                            Padding(
                              padding: const EdgeInsets.only(top: 12, bottom: 24),
                              child: Text(
                                "Let’s get started by filling out the form below.",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF57636C),
                                ),
                              ),
                            ),
              
                            // Email field
                            TextField(
                              decoration: InputDecoration(
                                labelText: "Email",
                                labelStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF57636C),
                                ),
                                filled: true,
                                fillColor: hexToColor('#f1f4f8'),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(inputBorderRadius),
                                  borderSide: BorderSide.none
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
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
              
                            // Password field
                            TextField(
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: "Password",
                                labelStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF57636C),
                                ),
                                suffixIcon:
                                    const Icon(Icons.visibility_off_outlined),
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
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
              
                            // Create account button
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
              
                            // OR divider
                            Padding(
                              padding: const EdgeInsets.only(top: 8, bottom: 24, left: 16, right: 16),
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
                            const SizedBox(height: 16),
              
                            // Google + Apple Buttons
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
                            const SizedBox(height: 16),
              
                            // Footer
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: RichText(
                                text: TextSpan(
                                  text: "Don’t have an account? ",
                                  style: GoogleFonts.plusJakartaSans(
                                    color: hexToColor('#101213'),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "Sign up here",
                                      style: GoogleFonts.plusJakartaSans(
                                        color: hexToColor('#4b39ef'),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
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
            fontSize: 16
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: hexToColor('#e0e3e7'),width: 2),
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
