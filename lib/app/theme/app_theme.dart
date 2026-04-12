import 'dart:io';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData getTheme() {
    return ThemeData(
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xffA1ACBA),
      ),
      colorScheme: ColorScheme.fromSwatch(
        accentColor: Colors.black12,
        backgroundColor: Colors.white,
      ),
      useMaterial3: true,
      fontFamily: Platform.isIOS ? 'Gotham3' : 'Gotham',
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: Colors.black12),
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.macOS: const CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: const ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: const CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

class WebTransitionBuilder extends PageTransitionsBuilder {
  const WebTransitionBuilder();
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    var fadeTween = Tween(begin: 0.9, end: 1.0);
    var fadeAnimation = animation.drive(fadeTween);

    return FadeTransition(opacity: fadeAnimation, child: child);
  }
}
