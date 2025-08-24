import 'package:flutter/material.dart';
import 'package:expense_tracker/core/constants/constants.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: kPrimaryColor,
    colorScheme: const ColorScheme.light(
      primary: kPrimaryColor,
      onPrimary: Colors.white,
      secondary: kPrimaryColor, // Use primary for secondary accent as well
      onSecondary: Colors.white,
      background: kLightBackgroundColor,
      onBackground: kLightTextColor,
      surface: kLightSurfaceColor,
      onSurface: kLightTextColor,
      error: kErrorColor,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: kLightBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: kPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: kHeadingMedium,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: kHeadingLarge, fontWeight: FontWeight.bold, color: kLightTextColor),
      displayMedium: TextStyle(fontSize: kHeadingMedium, fontWeight: FontWeight.bold, color: kLightTextColor),
      displaySmall: TextStyle(fontSize: kHeadingSmall, fontWeight: FontWeight.bold, color: kLightTextColor),
      bodyLarge: TextStyle(fontSize: kBodyLarge, color: kLightTextColor),
      bodyMedium: TextStyle(fontSize: kBodyMedium, color: kLightTextColor),
      bodySmall: TextStyle(fontSize: kBodySmall, color: kLightSecondaryTextColor),
      labelLarge: TextStyle(fontSize: kBodyLarge, color: kLightTextColor, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: kBodyMedium, color: kLightSecondaryTextColor),
      labelSmall: TextStyle(fontSize: kBodySmall, color: kLightSecondaryTextColor),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kDefaultBorderRadius),
      ),
      color: kLightSurfaceColor,
      margin: const EdgeInsets.all(kDefaultPadding / 2),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: kPrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kDefaultBorderRadius),
        ),
        padding: const EdgeInsets.symmetric(
            vertical: kDefaultPadding, horizontal: kDefaultPadding * 1.5),
        textStyle: const TextStyle(fontSize: kBodyLarge, fontWeight: FontWeight.w600),
        shadowColor: kPrimaryColor.withOpacity(0.3), // Apply shadow color
        elevation: 5, // Apply elevation
      ).copyWith(
        // Ensure shadow is applied consistently
        shadowColor: MaterialStateProperty.all(kPrimaryColor.withOpacity(0.3)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kPrimaryColor,
        textStyle: const TextStyle(fontSize: kBodyMedium, fontWeight: FontWeight.w500),
        // Text buttons typically don't have shadows, but if needed, can be added here
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kLightSurfaceColor,
      contentPadding: const EdgeInsets.symmetric(
          vertical: kDefaultPadding, horizontal: kDefaultPadding),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: BorderSide.none,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kErrorColor, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kErrorColor, width: 1.5),
      ),
      hintStyle: const TextStyle(color: kHintTextColor, fontSize: kBodyMedium),
      labelStyle: const TextStyle(color: kLightTextColor, fontSize: kBodyMedium),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    // Add page transitions
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: kPrimaryColor,
    colorScheme: const ColorScheme.dark(
      primary: kPrimaryColor,
      onPrimary: Colors.white,
      secondary: kPrimaryColor, // Use primary for secondary accent as well
      onSecondary: Colors.white,
      background: kDarkBackgroundColor,
      onBackground: kDarkTextColor,
      surface: kDarkSurfaceColor,
      onSurface: kDarkTextColor,
      error: kErrorColor,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: kDarkBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: kDarkBackgroundColor,
      foregroundColor: kDarkTextColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: kDarkTextColor,
        fontSize: kHeadingMedium,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: kHeadingLarge, fontWeight: FontWeight.bold, color: kDarkTextColor),
      displayMedium: TextStyle(fontSize: kHeadingMedium, fontWeight: FontWeight.bold, color: kDarkTextColor),
      displaySmall: TextStyle(fontSize: kHeadingSmall, fontWeight: FontWeight.bold, color: kDarkTextColor),
      bodyLarge: TextStyle(fontSize: kBodyLarge, color: kDarkTextColor),
      bodyMedium: TextStyle(fontSize: kBodyMedium, color: kDarkTextColor),
      bodySmall: TextStyle(fontSize: kBodySmall, color: kDarkSecondaryTextColor),
      labelLarge: TextStyle(fontSize: kBodyLarge, color: kDarkTextColor, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: kBodyMedium, color: kDarkSecondaryTextColor),
      labelSmall: TextStyle(fontSize: kBodySmall, color: kDarkSecondaryTextColor),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kDefaultBorderRadius),
      ),
      color: kDarkSurfaceColor,
      margin: const EdgeInsets.all(kDefaultPadding / 2),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: kPrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kDefaultBorderRadius),
        ),
        padding: const EdgeInsets.symmetric(
            vertical: kDefaultPadding, horizontal: kDefaultPadding * 1.5),
        textStyle: const TextStyle(fontSize: kBodyLarge, fontWeight: FontWeight.w600),
        shadowColor: kPrimaryColor.withOpacity(0.3), // Apply shadow color
        elevation: 5, // Apply elevation
      ).copyWith(
        // Ensure shadow is applied consistently
        shadowColor: MaterialStateProperty.all(kPrimaryColor.withOpacity(0.3)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kPrimaryColor,
        textStyle: const TextStyle(fontSize: kBodyMedium, fontWeight: FontWeight.w500),
        // Text buttons typically don't have shadows, but if needed, can be added here
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kDarkSurfaceColor,
      contentPadding: const EdgeInsets.symmetric(
          vertical: kDefaultPadding, horizontal: kDefaultPadding),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: BorderSide.none,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kErrorColor, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kMediumBorderRadius),
        borderSide: const BorderSide(color: kErrorColor, width: 1.5),
      ),
      hintStyle: const TextStyle(color: kHintTextColor, fontSize: kBodyMedium),
      labelStyle: const TextStyle(color: kDarkTextColor, fontSize: kBodyMedium),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    // Add page transitions
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}
