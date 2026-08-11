import 'package:flutter/material.dart';

class WdIcon extends StatelessWidget {
  const WdIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: Icon(Icons.favorite, size: 60, color: Colors.redAccent)),
        SizedBox(height: 15),
        IconButton(
          onPressed: () {
            print('hola estoy presionado');
          },
          icon: Icon(Icons.play_arrow_rounded, size: 40, color: Colors.indigo),
          tooltip: 'reproducir',
        ),
        SizedBox(height: 15),
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Colors.blueGrey,
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Icon(Icons.camera_alt, size: 30, color: Colors.white),
        ),
        Row(
          children: [
            IconTheme(
              data: IconThemeData(color: Colors.amber, size: 28),
              child: Row(
                children: [
                  Icon(Icons.star),
                  Icon(Icons.star),
                  Icon(Icons.star),
                ],
              ),
            ),
            Icon(Icons.star_half, color: Colors.amber, size: 28),
            Icon(Icons.star_border, color: Colors.amber, size: 28),
          ],
        ),
      ],
    );
  }
}
