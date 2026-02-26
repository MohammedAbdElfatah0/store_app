import 'package:flutter/material.dart';
import 'package:storeapp/core/routes/app_routes.dart';
import 'package:storeapp/core/shared_pref.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPref.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store App',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xfff0f0f0),
        
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: SharedPref.getToken() != null ? Routes.home : Routes.login,
      onGenerateRoute: AppRoutes().generateRoute,
    );
  }
}
