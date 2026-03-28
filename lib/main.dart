import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/routes/app_route.dart';
import 'core/routes/routes.dart';

Future<bool> checkIfLoggedIn() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('auth_token');
  return token != null && token.isNotEmpty;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isLoggedIn = await checkIfLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoute().generateRoute,

      initialRoute:
      isLoggedIn ? Routes.homeScreen : Routes.loginScreen,
    );
  }
}