import 'package:flutter/material.dart';
import 'vistas/home.dart';

void main() {
  runApp(const MiControlAcademicoApp());
}

class MiControlAcademicoApp extends StatelessWidget {
  const MiControlAcademicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Control Académico',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
