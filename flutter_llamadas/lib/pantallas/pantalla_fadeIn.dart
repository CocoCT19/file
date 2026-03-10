import 'package:flutter/material.dart';

class PantallaFadein extends StatelessWidget {
  const PantallaFadein({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FadeInImage ejemplos"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text("FadeInImage básico"),

          FadeInImage.assetNetwork(
            placeholder: "assets/img/img_gif.gif",
            image: "https://picsum.photos/300",
            
          ),

          const SizedBox(height: 30),

          const Text("FadeInImage con propiedades"),

          FadeInImage.assetNetwork(
            placeholder: "assets/img/img2.jpg",
            image: "https://picsum.photos/400",
            width: 250,
            height: 200,
            fit: BoxFit.cover,
            fadeInDuration: const Duration(seconds: 2),
          ),

          const SizedBox(height: 30),

          const Text("FadeInImage dentro de Card"),

          Card(
            elevation: 6,
            child: FadeInImage.assetNetwork(
              placeholder: "assets/img/img_gif.gif",
              image: "https://picsum.photos/500",
              height: 200,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 30),

          const Text("FadeInImage dentro de GridView"),

          SizedBox(
            height: 300,
            child: GridView.builder(

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),

              itemCount: 6,

              itemBuilder: (context, index) {

                return Card(
                  child: FadeInImage.assetNetwork(
                    placeholder: "assets/img/img4.jpg",
                    image:
                        "https://picsum.photos/300?random=$index",
                    fit: BoxFit.cover,
                  ),
                );

              },
            ),
          ),

        ],
      ),
    );
  }
}