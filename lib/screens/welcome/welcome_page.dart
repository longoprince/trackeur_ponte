import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';
import '../../app/app_routes.dart';
import '../../app/components/button_componet.dart';
import 'package:trackeur_ponte/utils/app_assets.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('Welcome')),
      backgroundColor: backgColor,
      body: Stack(
        children: [
          // Image en arrière-plan
          Positioned.fill(
            child: Image.asset(AppAssets.welcomeImage, fit: BoxFit.cover),
          ),

          // Couche sombre légère pour mieux lire le texte
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)),
          ),

          // Contenu au-dessus de l'image
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Bienvenue sur Trackeur Ponte',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'antiqua',
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "La gestion intelligente de votre ferme ! Et la rapidité accrue par l'expérience.",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  ButtonComponents(
                    textButton: 'Commencer',
                    color: ButtonBg,
                    onPressed: () => context.go(AppRoutes.login),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      color: ButtonTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
