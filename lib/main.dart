import 'package:flutter/material.dart';
import 'package:flutter_reponsive_ui_app/home.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // disables in release builds
      builder: (context) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: (context, child) {
        return DevicePreview.appBuilder(
          context,
          ResponsiveBreakpoints.builder(
            child: child!,
            breakpoints: [
              const Breakpoint(start: 0, end: 450, name: MOBILE),
              const Breakpoint(start: 451, end: 800, name: TABLET),
              const Breakpoint(start: 801, end: 1280, name: 'LARGE-TABLET'),
              const Breakpoint(start: 1281, end: 1920, name: DESKTOP),
              //const Breakpoint(start: 801, end: 1920, name: DESKTOP),
              const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
            ],
            // breakpoints: [
            //   const Breakpoint(start: 0, end: 450, name: MOBILE),
            //   const Breakpoint(start: 451, end: 1024, name: TABLET),
            //   const Breakpoint(start: 1025, end: 1920, name: DESKTOP),
            //   const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
            // ],
          ),
        );
      },
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
