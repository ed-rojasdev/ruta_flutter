import 'package:flutter/material.dart';

class WidImage extends StatelessWidget {
  const WidImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(border: Border.all(width: 1)),
          child: Image.network(
            'https://verdecora.es/blog/wp-content/uploads/2019/09/cuidados-peces-disco.jpg',
            width: 150,
            height: 150,
            fit: BoxFit.scaleDown,
          ),
        ),
        SizedBox(height: 10),
        Container(
          width: 150,
          height: 200,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.teal, width: 5),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset('assets/gato.jpg', fit: BoxFit.cover),
        ),
        SizedBox(height: 10),
        CircleAvatar(
          radius: 60,
          backgroundImage: NetworkImage(
            'https://img.icons8.com/stickers/1200/user.jpg',
          ),
        ),
        Container(
          width: double.infinity,
          height: 150,
          child: Image.asset(
            'assets/textura.jpg',
            repeat: ImageRepeat.repeat,
            color: Colors.blue,
            colorBlendMode: BlendMode.multiply,
            fit: BoxFit.none,
          ),
        ),
      ],
    );
  }
}
