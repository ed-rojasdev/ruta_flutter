import 'package:e7_all/button.dart';
import 'package:e7_all/carrusel.dart';
import 'package:e7_all/cuadricula.dart';
import 'package:e7_all/grid.dart';
import 'package:e7_all/icons.dart';
import 'package:e7_all/image.dart';
import 'package:e7_all/image2.dart';
import 'package:e7_all/view_grid.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Center(child: Cuadricula())),
    );
  }

  Column widgettext() {
    return Column(
      children: [
        Text(
          'diseño de apps con flutter'.toUpperCase(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
            letterSpacing: 1.5,
            decoration: TextDecoration.overline,
            decorationColor: Colors.lightBlueAccent,
            decorationStyle: TextDecorationStyle.dashed,
          ),
        ),
        SizedBox(height: 15),
        Text(
          'Control de Desbordamiento y Puntos Suspensivos Objetivo: Aprender a manejar párrafos largos usando maxLines, overflow y textAlign para evitar que rompan el diseño.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.justify,
          style: TextStyle(fontSize: 16, height: 2, color: Colors.black87),
        ),
        SizedBox(height: 15),
        RichText(
          text: TextSpan(
            text: 'Acepto los ',
            style: TextStyle(color: const Color.fromARGB(255, 95, 93, 93)),
            children: [
              TextSpan(
                text: 'Terminos y Condiciones',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.red,
                ),
              ),
              TextSpan(text: ' y las '),
              TextSpan(
                text: 'politicas de privacidad',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15),
        Text(
          'Curso de Flutter',
          style: TextStyle(
            fontSize: 30,
            shadows: [
              Shadow(
                offset: Offset(3, 3),
                blurRadius: 4,
                color: Colors.black38,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
