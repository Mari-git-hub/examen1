import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_examen_1/modelos/clases.dart';
import 'package:flutter_examen_1/vistas/clase_prom.dart';
import 'package:flutter_examen_1/modelos/notas.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String nombreEstudiante = 'Mari Jennette Vasquez';
  final List<Clase> clases = [
    Clase(nombre: 'Desarrollo de portales web 2'),
    Clase(nombre: 'Seminario de Harware y Electricidad'),
    Clase(nombre: 'Programción movil 2'),
    Clase(nombre: 'Programacion de negocios'),
  ];

  double get promedioGeneral {
    final promedios = clases.map((c) => c.promedio).toList();
    if (promedios.isEmpty) return 0.0;
    return promedios.reduce((a, b) => a + b) / promedios.length;
  }

  String get rangoGeneral {
    final p = promedioGeneral;
    if (p >= 85) return 'Sobresaliente';
    if (p >= 65) return 'Aprobado';
    return 'Reprobado';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Control Académico', style: GoogleFonts.roboto()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('lib/assets/examen.jpg'),
                ),
                const SizedBox(width: 16),
                Text(
                  nombreEstudiante,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Promedio General: ${promedioGeneral.toStringAsFixed(1)} ($rangoGeneral)',
              style: GoogleFonts.roboto(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: clases.length,
                itemBuilder: (context, index) {
                  return ClaseTile(
                    clase: clases[index],
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClaseScreen(clase: clases[index]),
                        ),
                      );
                      setState(() {}); // Refresca promedio general
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
