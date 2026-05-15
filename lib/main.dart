import 'package:flutter/material.dart';
import 'package:nguyenhoanghuy_2224802010446_lab6/accounts/login.dart';
import 'dart:io';

void main() {

  HttpOverrides.global = MyHttpOverrides();

  runApp(const MainApp());
}

class MyHttpOverrides extends HttpOverrides {

  @override
  HttpClient createHttpClient(
      SecurityContext? context) {

    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: LoginScreen(),
    );
  }
}