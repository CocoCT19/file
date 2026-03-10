import 'package:flutter/material.dart';

class MenuOpciones {
  final String name;
  final String ruta;
  final String descripcion;
  final Widget pantalla;
  final IconData icono;

  MenuOpciones({
    required this.name,
    required this.ruta,
    required this.descripcion,
    required this.pantalla,
    required this.icono,
  });
}
