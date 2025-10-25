import 'package:flutter/material.dart';
import 'package:weather_app/business/provider/location_provider.dart';
import 'package:weather_app/business/provider/theme_provider.dart';
import 'package:weather_app/business/provider/weather_provider.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/presentation/screens/home_screen.dart';
import 'package:provider/provider.dart';
class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> WeatherProvider()),
        ChangeNotifierProvider(create: (_)=> LocationProvider()),
        ChangeNotifierProvider(create: (_)=> ThemeProvider()),
      ],

      child: Consumer<ThemeProvider>(
        builder: (context,provider,child) {
          return MaterialApp(

            debugShowCheckedModeBanner: false,
            home: HomeScreen(),
            theme:  provider.isDarkTheme?
            AppTheme.dark:AppTheme.light,

            themeMode:
            provider.isDarkTheme?
            ThemeMode.dark:ThemeMode.light,

          );
        }
      ),
    );
  }
}
