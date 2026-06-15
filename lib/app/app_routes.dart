import 'package:go_router/go_router.dart';

import '../screens/splash/splash_screen.dart';
import '../screens/welcome/welcome_page.dart';
import '../screens/login/login_page.dart';
import '../screens/setup/setup_farm_page.dart';
import '../screens/dashboard/dashboard_page.dart';
import '../screens/collecte/collecte_page.dart';
import '../screens/sante/sante_page.dart';
import '../screens/depenses/depenses_page.dart';
import '../screens/clients/clients_page.dart';
import '../screens/rapports/rapports_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String setupFarm = '/setup-farm';
  static const String dashboard = '/dashboard';
  static const String collecte = '/collecte';
  static const String sante = '/sante';
  static const String depenses = '/depenses';
  static const String clients = '/clients';
  static const String rapports = '/rapports';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: welcome, builder: (context, state) => const WelcomePage()),
      GoRoute(path: login, builder: (context, state) => const LoginPage()),
      GoRoute(
        path: setupFarm,
        builder: (context, state) => const SetupFarmPage(),
      ),
      GoRoute(
        path: dashboard,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: collecte,
        builder: (context, state) => const CollectePage(),
      ),
      GoRoute(path: sante, builder: (context, state) => const SantePage()),
      GoRoute(path: depenses, builder: (context, state) => const DepensePage()),
      GoRoute(path: clients, builder: (context, state) => const ClientsPage()),
      GoRoute(
        path: rapports,
        builder: (context, state) => const RapportsPage(),
      ),
    ],
  );
}
