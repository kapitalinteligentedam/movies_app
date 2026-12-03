import 'package:flutter/material.dart';
import 'package:movies_app/entities/pelicula.dart';
import 'package:movies_app/widgets/puntuacion.dart';

class TarjetaPortada extends StatelessWidget {
  const TarjetaPortada({
    super.key,
    required this.pelicula,
  });

  final Pelicula pelicula;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: 270,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                "https://image.tmdb.org/t/p/w500${pelicula.urlPortada}",
                fit: BoxFit.cover,
                opacity: const AlwaysStoppedAnimation(0.6),
                isAntiAlias: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top:18.0, bottom: 10, left: 18, right:18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Card(
                        color: Color.fromARGB(200, 50, 200, 255),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 10.0,
                            right: 10,
                            top: 4,
                            bottom: 4,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.circle, size: 11),
                              Text("Tendencia #1 hoy"),
                            ],
                          ),
                        ),
                      ),
                      Puntuacion(puntuacion: pelicula.puntuacion),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Card(
                            color: const Color.fromARGB(180, 66, 66, 66),
                            child: Padding(
                              padding: const EdgeInsets.only(top:3.0, bottom:3, right: 10,left:10),
                              child: Text(
                                pelicula.estreno.toString().split('-')[0],
                                style: TextStyle(fontSize: 10, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        pelicula.titulo!,
                        style: TextStyle(
                          fontSize: 23,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        style: TextStyle(color: Colors.white),
                        pelicula.sinopsis!,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      SizedBox(height: 10),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.lightBlueAccent,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.movie_edit),
                                  SizedBox(width:10),
                                  Text("Ver trailer"),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.grey[600],
                              iconSize: 15,
                            ),
                            icon: Icon(
                              Icons.bookmark_add_outlined,
                              color: Colors.lightBlueAccent,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.grey[600],
                              iconSize: 15,
                            ),
                            icon: Icon(
                              Icons.info_outline,
                              color: Colors.white,
                            ),
                          ),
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
    );
  }
}