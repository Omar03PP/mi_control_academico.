import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../modelos/class_modelo.dart';
import '../vistas/class_detail_view.dart';
import '../widgets/calss_card.dart';

class HomeView extends StatelessWidget {
  final String studentName = 'Omar Andrés Pinto';

  final List<ClassModel> classes = [
    ClassModel(nombre: 'Ecologia'),
    ClassModel(nombre: 'Desarrollo de Software II'),
    ClassModel(nombre: 'Seminario de Hardware y Electricidad'),
    ClassModel(nombre: 'Programacion Movil II'),
    ClassModel(nombre: 'Gestion y Estandares de Tecnologia de Informacion'),
    ClassModel(nombre: 'Diseño Grafico'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mis Clases',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/1177/1177568.png'),
            ),
            const SizedBox(height: 10),
            Text(
              studentName,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: classes.length,
                itemBuilder: (context, index) {
                  return ClassCard(
                    classModel: classes[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ClassDetailView(classModel: classes[index]),
                        ),
                      );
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