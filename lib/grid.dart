import 'package:flutter/material.dart';

class WidGrid extends StatelessWidget {
  const WidGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 15,
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey[200],
            border: Border.all(color: Colors.blueGrey, width: 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.production_quantity_limits_rounded,
                size: 34,
                color: Colors.redAccent,
              ),
              SizedBox(height: 10),
              Text(
                'PRODUCTO ${index + 1}',
                style: TextStyle(
                  fontSize: 23,
                  color: Colors.blue,
                  fontWeight: FontWeight(600),
                ),
              ),
              SizedBox(height: 8),
              Text(
                '/Bs. ${(index + 1) * 4}.00',
                style: TextStyle(
                  fontSize: 22,
                  letterSpacing: 2,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
