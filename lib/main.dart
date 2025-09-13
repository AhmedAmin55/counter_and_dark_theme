import 'package:counter_app/constants/app_colors.dart';
import 'package:counter_app/constants/app_routes.dart';
import 'package:counter_app/constants/app_theme.dart';
import 'package:counter_app/providers/counter_provider.dart';
import 'package:counter_app/providers/theme_provider.dart';
import 'package:counter_app/screens/home_screen.dart';
import 'package:counter_app/screens/settings_screen.dart';
import 'package:counter_app/screens/summary_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => CounterProvider()),
        ChangeNotifierProvider(create: (ctx) => ThemeProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final Map<String, WidgetBuilder> routes = {
    AppRoutes.homeScreen: (ctx) => HomeScreen(),
    AppRoutes.settingsScreen: (ctx) => SettingsScreen(),
    AppRoutes.summaryScreen: (ctx) => SummaryScreen(),
  };

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider =Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeScreen,
      routes: routes,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
    );
  }
}
