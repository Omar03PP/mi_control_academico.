class ClassModel {
  final String nombre;
  double? parcial1;
  double? parcial2;
  double? parcial3;

  ClassModel({
    required this.nombre,
    this.parcial1,
    this.parcial2,
    this.parcial3,
  });

  double get average {
    if (parcial1 == null && parcial2 == null && parcial3 == null) {
      return 0.0;
    } else {
      return (parcial1! + parcial2! + parcial3!) / 3;
    }
  }
}
