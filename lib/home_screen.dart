import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movies_app/entities/pelicula.dart';
import 'package:movies_app/widgets/puntuacion.dart';
import 'package:movies_app/widgets/tarjeta_portada.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List populares = [];
  List estrenos = [];
  bool cargando = true;

  _cargarPeliculas() async {
    populares = await _cargarLista("popular");
    estrenos = await _cargarLista("now_playing");
    setState(() {
      cargando = false;
    });
  }

  Future<List> _cargarLista(String lista) async {
    List peliculas = [];
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/$lista?language=es-ES&page=1',
    );
    final respuesta = await http.get(
      url,
      headers: {
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJhYTA4ZWViMzY5N2UyM2ZhY2YxNjAxYmM4YTNhNjA2NyIsIm5iZiI6MTY3NDEzMTAxMS40MTYsInN1YiI6IjYzYzkzNjQzMmYzYjE3MDBiYWFiMTAyMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.TznizIb2VOKXu_gIiD-14IZyeH3A-b5zGD9jrUU8Aag",
      },
    );
    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      peliculas = datos['results']
          .map((mapa) => Pelicula.fromJson(mapa))
          .toList();
    }
    return peliculas;
  }

  @override
  void initState() {
    super.initState();
    _cargarPeliculas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 5,
          children: [Icon(Icons.movie_creation_outlined), Text("CineScope")],
        ),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 25),
          Icon(Icons.notifications_outlined, color: Colors.white),
        ],
        actionsPadding: EdgeInsets.only(right: 10),
      ),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10.0),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        Expanded(
                          child: SearchBar(
                            textStyle: WidgetStatePropertyAll(
                              TextStyle(color: Colors.grey),
                            ),
                            leading: Icon(
                              Icons.search_outlined,
                              color: Colors.grey,
                            ),
                            hintText: "Busca películas",
                            hintStyle: WidgetStatePropertyAll(
                              TextStyle(color: Colors.grey),
                            ),
                            backgroundColor: WidgetStatePropertyAll(
                              Colors.grey[900],
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.all(15),
                          onPressed: () {},
                          icon: Icon(Icons.tune_outlined),
                          color: Colors.lightBlueAccent,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.grey[900],
                            iconSize: 25,
                          ),
                        ),
                      ],
                    ),
                    TarjetaPortada(pelicula: populares[0]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Películas populares",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        TextButton(onPressed: () {}, child: Text("Ver todo >")),
                      ],
                    ),
                    cargando
                        ? CircularProgressIndicator()
                        : SizedBox(
                            height: 250,
                            child: Expanded(
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: populares.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  return SizedBox(
                                    width: 110,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Card(
                                          clipBehavior: Clip.hardEdge,
                                          child: SizedBox(
                                            height: 150,
                                            width: 110,
                                            child: Stack(
                                              children: [
                                                Positioned.fill(
                                                  child: Image.network(
                                                    "https://image.tmdb.org/t/p/w500${populares[index].urlPortada}",
                                                    fit: BoxFit.cover,
                                                    isAntiAlias: true,
                                                  ),
                                                ),
                                                Puntuacion(
                                                  puntuacion:
                                                      populares[index].puntuacion,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Text(
                                          populares[index].titulo!,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Estrenos de la semana",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        TextButton(onPressed: () {}, child: Text("Ver todo >")),
                      ],
                    ),
                    SizedBox(
                      height: 500,
                      child: ListView.builder(
                        itemCount: estrenos.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return PeliculaHorizontal(pelicula: estrenos[index]);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class PeliculaHorizontal extends StatelessWidget {
  final Pelicula pelicula;
  const PeliculaHorizontal({super.key, required this.pelicula});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Card(
        child: Row(
          children: [
            Positioned.fill(
              child: Image.network(
                "https://image.tmdb.org/t/p/w92${pelicula.urlPortada}",
                fit: BoxFit.cover,
                isAntiAlias: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
