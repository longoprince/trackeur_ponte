import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/app_routes.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _DashboardLink(
              title: 'Collecte',
              onTap: () {
                context.go(AppRoutes.collecte);
              },
            ),

            const SizedBox(height: 25),

            _DashboardLink(
              title: 'Dépenses',
              onTap: () {
                context.go(AppRoutes.depenses);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardLink extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _DashboardLink({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: BarColor,
        ),
      ),
    );
  }
}
