import 'package:flutter/material.dart';

class WidListGrid extends StatelessWidget {
  const WidListGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 25,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.teal,
            child: Text('${index + 1}'),
          ),
          title: Text(
            'Contacto ${index + 1}',
            style: TextStyle(
              fontSize: 16,
              color: const Color.fromARGB(255, 0, 46, 35),
              fontWeight: FontWeight(600),
              letterSpacing: 2,
            ),
          ),
          subtitle: Text('hola como stas'),
          trailing: Icon(Icons.arrow_circle_down_rounded, size: 16),
          onTap: () {
            print('abrir chat');
          },
        );
      },
    );
  }
}
