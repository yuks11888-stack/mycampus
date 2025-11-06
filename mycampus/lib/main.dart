import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(MyCampusApp());
}

class MyCampusApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyCampus - Fadli Anwar',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo).copyWith(
          secondary: Colors.indigoAccent,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 235, 250, 255),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoginPage(),
    );
  }
}
