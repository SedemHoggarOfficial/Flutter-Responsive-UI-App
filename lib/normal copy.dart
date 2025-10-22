import 'package:flutter/material.dart';
import 'package:flutter_reponsive_ui_app/constants.dart';
import 'package:flutter_reponsive_ui_app/convertor.dart';
import 'package:flutter_reponsive_ui_app/home.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

class NormalPage extends StatelessWidget {
  const NormalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);
    return SafeArea(
      child: Scaffold(
        //appBar: AppBar(title: const Text('Responsive scaling demo')),
        //appBar: PreferredSize(preferredSize: Size(double.infinity, 100), child: MinimalMenuBar()),
        body: Column(
          children: [
            MinimalMenuBar(),
            Expanded(
              child: Container(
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
                child: isDesktop
                ? Row(
                  children: [
                    //LEFT SIDE (Brand/Visual)
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: 300,
                             // maxHeight: 480,
                            ),
                            child: _buildLoginCard(context),
                          ),
                        ),
                      ),
                    ),

                    //RIGHT SIDE (Brand/Visual)
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF4B39EF),
                              Color(0xFFEE8B60),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(48.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "sedem.co",
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 48,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  "Empowering brands with design intelligence.",
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 20,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Branding
                          Padding(
                            padding: const EdgeInsets.only(top: 70, bottom: 32),
                            child: Text(
                              "sedem.co",
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: ResponsiveValue<double>(
                                context,
                                conditionalValues: [
                                  Condition.equals(name: MOBILE, value: 450),
                                  Condition.equals(name: TABLET, value: 570),
                                ],
                              ).value,
                            ),
                            child: _buildLoginCard(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

    Widget _buildLoginCard(BuildContext context) {
    return Card(
      color: ResponsiveValue<Color>(
        context,
        defaultValue: Colors.white,
        conditionalValues: [
          Condition.equals(name: MOBILE, value: Colors.white),
          //Condition.equals(name: TABLET, value: const Color.fromARGB(255, 255, 188, 184)),
          //Condition.equals(name: DESKTOP, value: const Color.fromARGB(255, 156, 244, 159)),
          //Condition.largerThan(name: DESKTOP, value: const Color.fromARGB(255, 209, 178, 255)),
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
                color: const Color(0xFF101213),
              ),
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
                  color: const Color(0xFF57636C),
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

            // Divider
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

            // Social buttons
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

class MinimalMenuBar extends StatelessWidget {
  const MinimalMenuBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 30),
          child: Row(
            children: [
              InkWell(
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
                onTap: ()=>Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomePage(),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text("MINIMAL",
                      style: GoogleFonts.montserrat(
                          color: Color(0xFF111111),
                          fontSize: 30,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w500)),
                ),
              ),
              if (ResponsiveBreakpoints.of(context).isMobile) ...[
                const Spacer(),
                Transform.translate(
                  offset: const Offset(16, 0),
                  child: IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {},
                  ),
                )
              ] else
                Flexible(
                  child: Container(
                    alignment: Alignment.centerRight,
                    child: Wrap(
                      children: [
                        _MenuItem(label: 'HOME', onTap: () {}),
                        _MenuItem(label: 'PORTFOLIO', onTap: () {}),
                        _MenuItem(label: 'STYLE', onTap: () {}),
                        _MenuItem(label: 'ABOUT', onTap: () {}),
                        _MenuItem(label: 'CONTACT', onTap: () {}),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        // Container(
        //     height: 1,
        //     margin: const EdgeInsets.only(bottom: 30),
        //     color: const Color(0xFFEEEEEE)),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _MenuItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: Color(0xFF3A3A3A),
        backgroundColor: Colors.transparent,
        disabledForegroundColor: const Color.fromRGBO( 0, 0, 0, 0.38),
        textStyle: GoogleFonts.montserrat(
          textStyle: const TextStyle(
            fontSize: 14, 
            color: Color(0xFF111111), 
            letterSpacing: 1
          )
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      child: Text(label),
    );
  }
}

