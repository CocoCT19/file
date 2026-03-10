// import 'package:flutter/material.dart';
// import 'package:flutter_llamadas/pantallas/pantalla_fadeIn.dart';
// import 'package:flutter_llamadas/pantallas/pantalla_gridview.dart';
// import 'package:flutter_llamadas/pantallas/pantalla_imagenes.dart';
// import 'package:flutter_llamadas/pantallas/pantalla_index.dart';
// import 'package:flutter_llamadas/rutas/constructor.dart';

// class Rutasapp {
//   static final inicialruta = '/index';
//   static final List<MenuOpciones> menuopciones = [
//     MenuOpciones(
//       name: 'Index',
//       ruta: '/index',
//       descripcion: 'inicio',
//       pantalla: PantallaIndex(),
//       icono: Icons.home,
//     ),
//     MenuOpciones(
//       name: 'Imagenes',
//       ruta: '/imagenes',
//       descripcion: 'Menu1',
//       pantalla: PantallaImagenes(),
//       icono: Icons.image,
//     ),
//     MenuOpciones(
//       name: 'GridView',
//       ruta: '/gridview',
//       descripcion: 'Menu1',
//       pantalla: PantallaGridview(),
//       icono: Icons.grid_on_outlined,
//     ),
//     MenuOpciones(
//       name: 'FadeIn',
//       ruta: '/fadein',
//       descripcion: 'Menu1',
//       pantalla: PantallaFadein(),
//       icono: Icons.animation,
//     ),
    
//   ];

//   static Map<String, WidgetBuilder> R() {
//     Map<String, WidgetBuilder> re = {};
//     for (final opcion in menuopciones) {
//       re.addAll({opcion.ruta: (BuildContext context) => opcion.pantalla});
//     }
//     return re;
//   }
// }
