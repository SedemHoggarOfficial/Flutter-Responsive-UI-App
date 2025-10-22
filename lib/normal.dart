import 'package:flutter/material.dart';
import 'package:flutter_reponsive_ui_app/home.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

class NormalPage extends StatelessWidget {
  const NormalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Responsive scaling example',
                          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        const Text('Resize the browser to see scaling behavior.',textAlign: TextAlign.center,style: TextStyle(color: Colors.white),),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Click Me'),
                        ),
                      ],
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
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text("MINIMAL",
                        style: GoogleFonts.montserrat(
                            color: Color(0xFF111111),
                            fontSize: 30,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w500)),
                  ),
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

