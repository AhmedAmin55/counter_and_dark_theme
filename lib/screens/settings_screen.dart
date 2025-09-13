import 'package:counter_app/constants/app_texts.dart';
import 'package:counter_app/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider =Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTexts.settings,style: Theme.of(context).textTheme.titleMedium,),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: SwitchListTile(value: themeProvider.isDarkMode, onChanged:(e)=>themeProvider.currentTheme(),
        title: Text(AppTexts.darkMode,style: Theme.of(context).textTheme.titleMedium,),
        ),
      ),
    );
  }
}
