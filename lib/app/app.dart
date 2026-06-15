import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';

class FarmTrackerApp extends StatelessWidget {
  const FarmTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Mini Ferme Tracker',
      routerConfig: AppRoutes.router,

      theme: ThemeData(
        scaffoldBackgroundColor: backgColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: BarColor,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),
      ),
    );
  }
}
