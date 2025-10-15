import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../modelos/clases.dart';

class ClaseScreen extends StatefulWidget {
  final Clase clase;

  const ClaseScreen({super.key, required this.clase});

  @override
  State<ClaseScreen> createState() => _ClaseScreenState();
}

class _ClaseScreenState extends State<ClaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nota1Controller = TextEditingController();
  final _nota2Controller = TextEditingController();
  final _nota3Controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nota1Controller.text = widget.clase.nota1?.toString() ?? '';
    _nota2Controller.text = widget.clase.nota2?.toString() ?? '';
    _nota3Controller.text = widget.clase.nota3?.toString() ?? '';
  }

  void guardarNotas() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        widget.clase.nota1 = double.tryParse(_nota1Controller.text);
        widget.clase.nota2 = double.tryParse(_nota2Controller.text);
        widget.clase.nota3 = double.tryParse(_nota3Controller.text);
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.clase.nombre, style: GoogleFonts.roboto()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nota1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Nota Parcial 1'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingrese una nota' : null,
              ),
              TextFormField(
                controller: _nota2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Nota Parcial 2'),
              ),
              TextFormField(
                controller: _nota3Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Nota Parcial 3'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: guardarNotas,
                child: const Text('Guardar y Calcular'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
