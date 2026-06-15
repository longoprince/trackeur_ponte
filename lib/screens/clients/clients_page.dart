import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_routes.dart';

class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dépenses')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go(AppRoutes.dashboard),
          child: const Text('Retour au Dashboard'),
        ),
      ),
    );
  }
}
