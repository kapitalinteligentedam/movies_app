import 'package:flutter/material.dart';
import 'package:movies_app/entities/pelicula.dart';
import 'package:movies_app/widgets/puntuacion.dart';

class PeliculaScreen extends StatelessWidget {
  //Pelicula pelicula;
  const PeliculaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 400,
            color: Colors.white,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black26,
                              padding: EdgeInsets.only(
                                right: 20,
                                left: 20,
                                top: 0,
                                bottom: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.arrow_back),
                                Text("Volver"),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.bookmark_border),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.share),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 110,
                            child: Card(
                              clipBehavior: Clip.hardEdge,
                              child: SizedBox(
                                height: 180,
                                width: 120,
                                child: Positioned.fill(
                                  child: Image.network(
                                    "https://image.tmdb.org/t/p/w500//r3pPehX4ik8NLYPpbDRAh0YRtMb.jpg",
                                    fit: BoxFit.cover,
                                    isAntiAlias: true,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Chip(
                                    label: Text("Estreno"),
                                    backgroundColor: Colors.black12,
                                    side: BorderSide(
                                      color: Colors.deepOrangeAccent,
                                    ),
                                    labelPadding: EdgeInsets.all(1),
                                  ),
                                ],
                              ),
                              Text("Titulo", style: TextStyle(fontSize: 30)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
