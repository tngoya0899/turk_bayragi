import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TurkBayragi(g: 150));
  }
}

class TurkBayragi extends StatelessWidget {
  final double g;

  TurkBayragi({required this.g});
  @override
  Widget build(BuildContext context) {
    Widget bayrak = Container(color: Colors.red, width: 1.5 * g, height: g);
    Widget disay = Container(
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
      width: 0.5 * g,
      height: 0.5 * g,
    );
    Widget icay = Container(
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.red),
      width: 0.4 * g,
      height: 0.4 * g,
    );

    Widget yildiz = RotatedBox(
      quarterTurns: 3,
      child: Icon(Icons.star, color: Colors.white, size: 0.25 * g),
    );
    return Center(
      child: Stack(
        alignment: Alignment.center,

        children: [
          bayrak,
          Positioned(child: disay, top: 0.25 * g, left: 0.25 * g),
          Positioned(child: icay, top: 0.3 * g, left: 0.3625 * g),
          Positioned(child: yildiz, left: 0.7 * g, top: 0.375 * g), //
        ],
      ),
    );
  }
}
