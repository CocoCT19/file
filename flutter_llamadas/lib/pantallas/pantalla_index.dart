import 'package:flutter/material.dart';
import 'package:flutter_llamadas/pantallas/pantalla_boxfit.dart';
import 'package:flutter_llamadas/pantallas/pantalla_fadeIn.dart';
import 'package:flutter_llamadas/pantallas/pantalla_gridview.dart';
import 'package:flutter_llamadas/pantallas/pantalla_imagenes.dart';
import 'package:flutter_llamadas/pantallas/pantalla_memory.dart';


class PantallaIndex extends StatelessWidget {
  const PantallaIndex({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ejemplos de Imágenes"),
      ),
      body: ListView(
        children: [

          ListTile(
            title: const Text("Image (todos los tipos)"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaImagenes(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("FadeInImage ejemplos"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaFadein(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("GridView ejemplos"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaGrid(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("boxfit ejemplos"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaBoxFit(),
                ),
              );
            },
          ),
             ListTile(
            title: const Text("memory ejemplo"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaMemory(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}