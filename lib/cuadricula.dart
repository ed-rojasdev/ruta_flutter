import 'package:flutter/material.dart';

class Cuadricula extends StatelessWidget {
  const Cuadricula({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 20,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 150,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.teal[(index % 9 + 1) * 100],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            'foto ${index + 1}'.toUpperCase(),
            style: TextStyle(color: Colors.white, fontWeight: FontWeight(900)),
          ),
        );
      },
    );
  }
}
