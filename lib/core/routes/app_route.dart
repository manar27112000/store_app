import 'package:flutter/material.dart';
import 'package:store_app/core/routes/routes.dart';
import 'package:store_app/features/login_screen/view/login_screen.dart';

import '../../features/home_screen/view/home_screen.dart';

class AppRoute {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name){
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (context) => LoginScreen(),
        );

      case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (context) => HomeScreen(),
        );
        default:
          return MaterialPageRoute(
            builder: (context) => Scaffold(
              body: Center(
                child: Text('No Route Found for ${settings.name}'),
              ),
            )
          );
    }

  }
}