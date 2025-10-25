import 'package:flutter/material.dart';
import 'package:geeks_pro/domain/entities/car.dart';
import 'package:geeks_pro/presentation/detail_car.dart';

class CarItem extends StatelessWidget {
  final Car car;
  const CarItem({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailCar(car: car)),
        );
      },
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Image.network(car.image, height: 60, fit: BoxFit.cover),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(car.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(car.year),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
