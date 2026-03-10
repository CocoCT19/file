import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_llamadas/pantallas/pantalla_fadeIn.dart';

class PantallaImagenes extends StatefulWidget {
  const PantallaImagenes({super.key});

  @override
  State<PantallaImagenes> createState() => _PantallaImagenesState();
}

class _PantallaImagenesState extends State<PantallaImagenes> {

  File? imagen;

  Future seleccionarImagen() async {
    final picker = ImagePicker();

    final XFile? foto = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (foto != null) {
      setState(() {
        imagen = File(foto.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplos de Image")),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text("Image.asset (vanilla)"),
          Image.asset("assets/img/img1.jpg"),

          const SizedBox(height: 20),

          const Text("Image.asset con propiedades"),
          Image.asset(
            "assets/img/img2.jpg",
            width: 200,
            height: 200,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 20),

          const Text("Image.network"),
          Image.network("https://picsum.photos/300"),

          const SizedBox(height: 20),

          const Text("Image.network con propiedades"),
          Image.network(
            "https://picsum.photos/400",
            width: 250,
            height: 200,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 40),

          const Text(
            "Formatos soportados por Image",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          const Text("PNG (permite transparencia)"),
          Image.asset("assets/img/img_png.png", height: 150),

          const SizedBox(height: 20),

          const Text("JPG / JPEG (fotos)"),
          Image.asset("assets/img/img_jpg.jpg", height: 150),

          const SizedBox(height: 20),

          const Text("WEBP (optimizado para apps móviles)"),
          Image.asset("assets/img/img_webp.webp", height: 150),

          const SizedBox(height: 20),

          const Text("GIF (animación)"),
          Image.asset("assets/img/img_gif.gif", height: 150), 

          const SizedBox(height: 40),

          const Text("Comparación BoxFit"),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Image.asset(
                  "assets/img/img3.jpg",
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Image.asset(
                  "assets/img/img3.jpg",
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
              Expanded(
                child: Image.asset(
                  "assets/img/img3.jpg",
                  height: 120,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          const Text(
            "Image.file (imagen desde el celular)",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: seleccionarImagen,
            child: const Text("Seleccionar imagen de la galería"),
          ),

          const SizedBox(height: 20),

          imagen == null
              ? const Text("No se ha seleccionado imagen")
              : Image.file(
                  imagen!,
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                ),

          const SizedBox(height: 40),

          GestureDetector(
            onPanUpdate: (details) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaFadein(),
                ),
              );
            },
            child: Container(
              width: 150,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.yellow,
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: const Center(child: Text('Interactivo')),
            ),
          )

        ],
      ),
    );
  }
}