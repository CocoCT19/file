import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PantallaMemory extends StatefulWidget {
  const PantallaMemory({super.key});

  @override
  State<PantallaMemory> createState() => _PantallaMemoryState();
}

class _PantallaMemoryState extends State<PantallaMemory> {

  Uint8List? bytes;

  @override
  void initState() {
    super.initState();
    cargarImagen();
  }

  Future<void> cargarImagen() async {

    final data = await rootBundle.load("assets/img/img1.jpg");

    setState(() {
      bytes = data.buffer.asUint8List();
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Image.memory ejemplo"),
      ),
      body: Center(
        child: bytes == null
            ? const CircularProgressIndicator()
            : Image.memory(
                bytes!,
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),
      ),
    );
  }
}