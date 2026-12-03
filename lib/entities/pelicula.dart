class Pelicula{
  String? urlPortada;
  String? urlFondo;
  String? titulo;
  String? sinopsis;
  String? estreno;
  double? puntuacion;

  Pelicula.fromJson(Map datos){
    urlPortada = datos['poster_path'];
    urlFondo = datos['backdrop_path'];
    titulo = datos['title'];
    sinopsis = datos['overview'];
    estreno = datos['release_date'];
    puntuacion = datos['vote_average'];
  }

}