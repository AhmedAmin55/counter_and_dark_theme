import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
 static final ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.lightBackground,
      actionsIconTheme: IconThemeData(color: AppColors.darkBackground),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(fontSize: 20, color: AppColors.black),
    ),
    scaffoldBackgroundColor: AppColors.lightBackground,
  );

 static final ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      actionsIconTheme: IconThemeData(color: AppColors.lightBackground),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(fontSize: 20, color: AppColors.white),
    ),
    scaffoldBackgroundColor: AppColors.darkBackground,
  );
}
