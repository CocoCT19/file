import 'package:flutter/material.dart';

List<String> imagenes = [
  "assets/img/img1.jpg",
  "assets/img/img2.jpg",
  "assets/img/img3.jpg",
  "assets/img/img1.jpg",
  "assets/img/img2.jpg",
];

// imagenes.map((img) {
//     return Image.asset(img);
//   }).toList(),

class PantallaGrid extends StatelessWidget {
  const PantallaGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ejemplos GridView"),
      ),

      body: ListView(
        children: [

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text("GridView.count"),
          ),

          SizedBox(
            height: 200,
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 5,
              children: List.generate(
                6,
                (index) => Image.asset(
                  "assets/img/img1.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text("GridView.extent"),
          ),

          SizedBox(
            height: 200,
            child: GridView.extent(
              maxCrossAxisExtent: 120,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              children: List.generate(
                6,
                (index) => Image.asset(
                  "assets/img/img2.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text("GridView.builder"),
          ),

          SizedBox(
            height: 200,
            child: GridView.builder(
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Image.network(
                  "https://picsum.photos/200?image=$index",
                  fit: BoxFit.cover,
                );
              },
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text("GridView horizontal"),
          ),

          SizedBox(
            height: 200,
            child: GridView.builder(

             
              scrollDirection: Axis.horizontal,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // filas
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),

              itemCount: 20,

              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.all(4),
                  child: Image.network(
                    "https://picsum.photos/200?image=$index",
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text("GridView.custom"),
          ),

          SizedBox(
            height: 200,
            child: GridView.custom(

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),

              childrenDelegate: SliverChildBuilderDelegate(

                (context, index) {

                  return Container(
                    margin: const EdgeInsets.all(4),
                    color: Colors.blue,
                    child: Center(
                      child: Text(
                        "Item $index",
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );

                },

                childCount: 9,
              ),
            ),
          ),

        ],
      ),
    );
  }
}