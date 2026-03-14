import 'package:flutter/material.dart';
import '../models/food.dart';

class FoodItem extends StatelessWidget {
  final Food food;

  const FoodItem({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            Image.asset(
              food.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name,
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text(food.description),
                Text(food.price,
                    style: TextStyle(color: Colors.green)),
              ],
            )
          ],
        ),
      ),
    );
  }
}