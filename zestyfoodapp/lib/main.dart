import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestyfoodapp/Pages/cart_provider.dart';
import 'package:zestyfoodapp/Pages/orders_provider.dart';
import 'package:zestyfoodapp/Pages/auth_wrapper.dart';
import 'package:zestyfoodapp/Pages/user_session.dart';
import 'package:zestyfoodapp/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserSession().init(); // Initialize UserSession in main
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => OrdersProvider()),
      ],
      child: MaterialApp(
        title: 'Zesty Foods',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AuthWrapper(),
      ),
    );
  }
}