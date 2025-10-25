import 'package:flutter/material.dart';
import 'package:geeks_pro/domain/entities/car.dart';

class DetailCar extends StatefulWidget {
  final Car car;
  const DetailCar({super.key, required this.car});

  @override
  State<DetailCar> createState() => _DetailCarState();
}

class _DetailCarState extends State<DetailCar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.car.name,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Image.network(widget.car.image),
            SizedBox(height: 16),
            Text(
              "year: ${widget.car.year}",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(widget.car.description),
            ),
          ],
        ),
      ),
    );
  }
}
