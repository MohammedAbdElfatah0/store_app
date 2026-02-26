import 'package:flutter/material.dart';

import '../../feature/home/presentation/view/home.dart';
import '../../feature/login/presentation/view/login.dart';

part 'routes.dart';

class AppRoutes {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case Routes.login:
        return MaterialPageRoute(builder: (_) =>  LoginView());
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
        );
    }
  }
}
