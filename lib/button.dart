import 'package:flutter/material.dart';

class WdButton extends StatelessWidget {
  const WdButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        ElevatedButton(
          onPressed: () {
            print('holaaa');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
          child: Row(
            children: [
              Icon(Icons.lock_outline),
              Text('iniciar sesion'.toUpperCase()),
            ],
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () {
              print('boton presionado');
            },
            icon: Icon(Icons.lock_outline),
            label: Text('iniciar sesion'.toUpperCase()),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        SizedBox(height: 15),
        OutlinedButton(
          onPressed: () {
            print('cmoes');
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.red,
            side: BorderSide(color: Colors.red, width: 2),
          ),
          child: Text(
            'cancelar'.toUpperCase(),
            style: TextStyle(color: Colors.red),
          ),
        ),
        SizedBox(height: 15),
        FloatingActionButton.extended(
          onPressed: () {
            print('ahora q');
          },
          backgroundColor: Colors.teal,
          icon: Icon(Icons.add, color: Colors.white, size: 25),
          label: Text(
            'nueva tarea'.toUpperCase(),
            style: TextStyle(color: Colors.white, fontWeight: FontWeight(900)),
          ),
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton(
              onPressed: () {
                print('mostrar info');
              },
              child: Text('mas informacion'.toUpperCase()),
            ),
            TextButton(onPressed: null, child: Text('procesar'.toUpperCase())),
          ],
        ),
      ],
    );
  }
}
