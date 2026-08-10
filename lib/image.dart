import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzkd42TAGM4HGBtEjSIvENNVLmIqztWxYmu7i60HlfVA&s=10',
          width: 150,
          height: 150,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return CircularProgressIndicator();
          },
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.error_sharp, size: 60, color: Colors.red);
          },
        ),
        Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.amberAccent,
            border: Border.all(color: Colors.black, width: 5),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset('assets/pez.jpg', fit: BoxFit.cover),
        ),
      ],
    );
  }
}
