import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../modelos/class_modelo.dart';

class ClassDetailView extends StatefulWidget {
  final ClassModel classModel;

  const ClassDetailView({super.key, required this.classModel});

  @override
  State<ClassDetailView> createState() => _ClassDetailViewState();
}

class _ClassDetailViewState extends State<ClassDetailView> {
  final _formKey = GlobalKey<FormState>();
  final _p1Controller = TextEditingController();
  final _p2Controller = TextEditingController();
  final _p3Controller = TextEditingController();
  double promedio = 0;

  void calcularPromedio() {
    setState(() {
      widget.classModel.parcial1 = double.tryParse(_p1Controller.text) ?? 0;
      widget.classModel.parcial2 = double.tryParse(_p2Controller.text) ?? 0;
      widget.classModel.parcial3 = double.tryParse(_p3Controller.text) ?? 0;
      promedio = widget.classModel.average;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.classModel.nombre,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                'Ingrese las notas de los parciales',
                style: GoogleFonts.poppins(fontSize: 16),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _p1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Parcial 1'),
              ),
              TextFormField(
                controller: _p2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Parcial 2'),
              ),
              TextFormField(
                controller: _p3Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Parcial 3'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: calcularPromedio,
                child: Text(
                  'Calcular Promedio',
                  style: GoogleFonts.poppins(),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Promedio final: ${promedio.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}