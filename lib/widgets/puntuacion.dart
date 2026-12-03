import 'package:flutter/material.dart';

class Puntuacion extends StatelessWidget {
  const Puntuacion({
    super.key,
    this.puntuacion,
  });

  final double? puntuacion;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(180, 0, 0, 0),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 10.0,
          right: 10,
          top: 4,
          bottom: 4,
        ),
        child: Row(
          children: [
            Icon(
              Icons.star,
              size: 11,
              color: Colors.amber,
            ),
            Text(
              puntuacion?.toString() ?? "-",
              style: TextStyle(
                color: Colors.amber,
              ),
            ),
          ],
        ),
      ),
    );
  }
}