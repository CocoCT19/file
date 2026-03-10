import 'package:flutter/material.dart';

class PantallaBoxFit extends StatelessWidget {
  const PantallaBoxFit({super.key});

  Widget ejemplo(String titulo, BoxFit fit) {
    return Column(
      children: [

        Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        Container(
          width: 150,
          height: 150,
          color: Colors.grey[300],
          child: Image.asset(
            "assets/img/img3.jpg",
            fit: fit,
          ),
        ),

        const SizedBox(height: 30),

      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Comparación BoxFit"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          ejemplo("BoxFit.cover", BoxFit.cover),

          ejemplo("BoxFit.contain", BoxFit.contain),

          ejemplo("BoxFit.fill", BoxFit.fill),

          ejemplo("BoxFit.fitWidth", BoxFit.fitWidth),

          ejemplo("BoxFit.fitHeight", BoxFit.fitHeight),

          ejemplo("BoxFit.none", BoxFit.none),

          ejemplo("BoxFit.scaleDown", BoxFit.scaleDown),

        ],
      ),
    );
  }
}







// cover

// La imagen llena todo el contenedor pero puede recortarse.

// contain

// La imagen se muestra completa sin recortarse.

// fill

// La imagen se estira para llenar el espacio.

// fitWidth

// Ajusta la imagen al ancho.

// fitHeight

// Ajusta la imagen a la altura.

// none

// No se ajusta, mantiene su tamaño original.

// scaleDown

// Reduce la imagen solo si es más grande.