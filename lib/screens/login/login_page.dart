import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trackeur_ponte/app/components/button_componet.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';

import '../../app/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgColor,
      appBar: AppBar(title: const Text('Connexion'), backgroundColor: BarColor),
      body: Center(
        child: Center(
          child: ButtonComponents(
            textButton: "commencer",
            color: ButtonBg,
            onPressed: () {
              context.go(AppRoutes.dashboard);
            },
            textStyle: const TextStyle(
              fontSize: 16,
              color: ButtonTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
