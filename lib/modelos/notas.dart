import 'package:flutter/material.dart';
import '../modelos/clases.dart';

class ClaseTile extends StatelessWidget {
  final Clase clase;
  final VoidCallback onTap;

  const ClaseTile({super.key, required this.clase, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(clase.nombre),
      subtitle: Text(
        'Promedio: ${clase.promedio.toStringAsFixed(1)} (${clase.rango})',
      ),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
