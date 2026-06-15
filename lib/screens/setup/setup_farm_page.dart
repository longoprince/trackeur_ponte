import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_routes.dart';

class SetupFarmPage extends StatelessWidget {
  const SetupFarmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuration de la ferme')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.go(AppRoutes.dashboard);
          },
          child: const Text('Commencer'),
        ),
      ),
    );
  }
}
