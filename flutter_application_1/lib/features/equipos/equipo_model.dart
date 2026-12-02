import 'package:flutter/material.dart';

class Equipo {
  final String nombre;
  final String iniciales;
  final Color color;

  const Equipo({required this.nombre, required this.iniciales, required this.color});

  factory Equipo.fromJson(Map<String, dynamic> json) {
    return Equipo(
      nombre: json['nombre'] as String,
      iniciales: json['iniciales'] as String,
      color: Color(int.parse(json['color'] as String)),
    );
  }
}