import 'package:flutter/material.dart';

enum Themes {
  //
  light("lightTheme"),
  dark("darkTheme");

  // Codification du theme
  final String code;

  const Themes(this.code);
}

class Themer {
  //
  /// private constructor which prevents the class from being instantiated.
  Themer._();

  /// Couleur marron
  static const Color whiteColor = Color(0xFFffffff);

  /// Couleur marron
  static const Color brownColor = Color(0xFF542D00);

  /// Couleur jaune
  static const Color amberColor = Color(0xFFF2A900);

  /// Couleur neural 01
  static const Color neural01Color = Color(0xFFE6E4E2);
  /// Couleur neural 0
  static const Color neural0Color = Color (0xFFF4F4F4);
  /// Couleur neural
  static const Color neuralColor = Color (0xFFFAFAFA);

  /// Couleur neural 02
  static const Color neural02Color = Color(0xFFBDBDBB);

  /// Couleur neural 03
  static const Color neural03Color = Color(0xFF8B887E);

  /// Couleur neural 04
  static const Color neural04Color = Color(0xFF615D52);

  /// Couleur neural 05
  static const Color neural05Color = Color(0xFF5C5451);

  /// Primary Light
  static const Color primaryLight = Color(0xFFF9EBC2);

  /// Couleur primaire bordure
  static const Color primaryStroke = Color(0xFFFFD573);

  /// System/error
  static const Color systemErrorColor = Color(0xFFFA5A25);

  /// System blue for cancel btn
  static const Color systemBlueColor = Color(0xFF007AFF);

  static const Color successColor = Color(0xFF46A93D);

  static const TextStyle _defaultStyle = TextStyle(
    color: Colors.black,
    fontFamily: 'Inter',
  );

  // primary btn height
  static const double btnNormalHeight = 56;
  // primary small btn height
  static const double btnSmallHeight = 38;

  /// Light theme data
  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFffffff),
        foregroundColor: Color(0xFF000000),
        titleTextStyle: TextStyle(
          color: Color(0xFF000000),
        ),
        elevation: 0,
      ),
      brightness: Brightness.light,
      primaryColor: const Color(0xFFF2A900),
      secondaryHeaderColor: const Color(0xFFF9EBC2),
      cardColor: const Color(0xFFFAF8F6),
      scaffoldBackgroundColor: const Color(0xFFffffff),
      dialogBackgroundColor: Colors.white,
      dialogTheme: const DialogTheme(
        surfaceTintColor: Colors.white,
      ),
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFFF2A900),
        onPrimary: Color(0xFF000000),
        secondary: Color(0xFFf9ebc2),
        onSecondary: Color(0xFF000000),
        error: Color(0xFFFA5A25),
        onError: Color(0xFF000000),
        background: Color(0xFFffffff),
        onBackground: Color(0xFF000000),
        surface: Color(0xFFdfe2eb),
        onSurface: Color(0xFF43474e),
      ),
      buttonTheme: const ButtonThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFFF2A900),
          onPrimary: Color(0xFF000000),
          secondary: Color(0xFFf9ebc2),
          onSecondary: Color(0xFF000000),
          error: Color(0xFFFA5A25),
          onError: Color(0xFF000000),
          background: Color(0xFFffffff),
          onBackground: Color(0xFF000000),
          surface: Color(0xFFdfe2eb),
          onSurface: Color(0xFF43474e),
        ),
      ),
      primaryIconTheme: const IconThemeData(
        color: Color(0xFFF2A900),
      ),
      textTheme: TextTheme(
        // Default / Regular / LargeTitle (Semi)
        titleLarge: _defaultStyle.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.w600,
        ),
        // Default / Regular / LargeTitle
        titleMedium: _defaultStyle.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.w400,
        ),
        // Default / Regular / Title1 et Default / Regular / Title1 (Semi)
        titleSmall: _defaultStyle.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        headlineLarge: _defaultStyle.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: _defaultStyle.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        // Default / Regular / Body (Med) / Headline
        headlineSmall: _defaultStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w500,
          height: 1.53, //26
        ),
        // Default / Regular / Body
        bodyLarge: _defaultStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w400,
          height: 1.5, // 26/17
        ),
        bodyMedium: _defaultStyle.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        // Subheadline (med)
        bodySmall: _defaultStyle.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        // Subheadline
        displayLarge: _defaultStyle.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          height: 1.4, // 20/15
        ),
        displayMedium: _defaultStyle.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        // Default / Regular / Footnote
        displaySmall: _defaultStyle.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF615D52),
          height: 1.4, // 18/13
        ),
        labelLarge: _defaultStyle.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelMedium: _defaultStyle.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
      ),
      cardTheme: const CardTheme(
        color: Color(0xFFFAF8F6),
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(20.0),
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(
              15.0,
            ),
            topRight: Radius.circular(
              15.0,
            ),
          ),
        ),
      ),
      // Style des champs inputs de formulaire
      inputDecorationTheme: const InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 5.0),
        fillColor: Color(0xFFFAF8F6),
        filled: true,
        border: InputBorder.none,
        //floatingLabelStyle: textstyle(color: colors.red),
        floatingLabelStyle: TextStyle(
          color: Color(0xFF615D52),
          fontSize: 13,
          fontWeight: FontWeight.w400,
          //height: 1, // 26/17
        ),
        labelStyle: TextStyle(
          color: Color(0xFF8B887E),
          fontSize: 17,
        ),
        hintStyle: TextStyle(
          color: Color(0xFFBDBDBB),
          fontSize: 17,
        ),
        //constraints: BoxConstraints(maxHeight: 48),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          //borderSide: BorderSide.none,
          borderSide: BorderSide(
            color: Color(0xFFF2A900),
          ),
        ),
        //border: InputBorder.none,
        errorMaxLines: 3,
        errorStyle: TextStyle(
          color: systemErrorColor,
          fontSize: 12,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          //borderSide: BorderSide.none,
          borderSide: BorderSide(
            color: systemErrorColor,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          //borderSide: BorderSide.none,
          borderSide: BorderSide(
            color: systemErrorColor,
          ),
        ),
        // icon color
        suffixIconColor: Color(0xFF8b887e),
      ),
      // Bouton elevated
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
              if (states.contains(MaterialState.pressed)) {
                return const Color(0xFFE1A009);
              } else if (states.contains(MaterialState.disabled)) {
                return const Color(0xFFF5F5F1);
              } else {
                return const Color(
                    0xFFF2A900); // Defer to the widget's default.
              }
            },
          ),
          foregroundColor: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
              if (states.contains(MaterialState.disabled)) {
                return const Color(0xFF8B887E);
              } else {
                return const Color(
                    0xFF000000); // Defer to the widget's default.
              }
            },
          ),
          minimumSize: const MaterialStatePropertyAll(Size.fromHeight(56)),
          shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
          elevation: const MaterialStatePropertyAll(0.0),
          textStyle: MaterialStateProperty.all(
            const TextStyle(
              color: Colors.black, // Text color
              fontSize: 17,
              fontWeight: FontWeight.w600, // Text size
            ),
          ),
        ),
      ),
      // Bouton link
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          backgroundColor: const MaterialStatePropertyAll(Colors.transparent),
          foregroundColor: const MaterialStatePropertyAll(Color(0xFFC08507)),
          textStyle: const MaterialStatePropertyAll(
            TextStyle(
              color: Color(0xFFC08507),
              fontSize: 17,
              fontWeight: FontWeight.w400,
            ),
          ),
          overlayColor:
              MaterialStateProperty.all<Color>(const Color(0xFFF9EBC2)),
          padding: const MaterialStatePropertyAll(EdgeInsets.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: const MaterialStatePropertyAll(Size(55, 26)),
        ),
      ),
      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: const MaterialStatePropertyAll(Colors.white),
        trackColor: MaterialStateProperty.resolveWith<Color?>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              return amberColor;
            } else {
              return neural01Color;
            }
          },
        ),
        trackOutlineColor: const MaterialStatePropertyAll(Colors.transparent),
      ),
      // Filled button theme
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const MaterialStatePropertyAll(Size.fromHeight(56)),
          foregroundColor: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
              if (states.contains(MaterialState.disabled)) {
                return const Color(0xFF8B887E);
              } else {
                return const Color(
                    0xFF000000); // Defer to the widget's default.
              }
            },
          ),
          textStyle: MaterialStateProperty.all(
            const TextStyle(
              color: Colors.black, // Text color
              fontSize: 17,
              fontWeight: FontWeight.w600, // Text size
            ),
          ),
          shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
        ),
      ),
      // Snackbar
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Color(0xFFFA5A25),
        insetPadding: EdgeInsets.all(10),
        behavior: SnackBarBehavior.floating,
      ));

  /// Dark theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
  );

  /// Méthode qui retourne un theme demandé
  static ThemeData get(String code) {
    //
    if (code == Themes.light.code) {
      return lightTheme;
    }
    //
    else if (code == Themes.dark.code) {
      return darkTheme;
    }
    //
    else {
      return lightTheme;
    }
  }
}

// }
