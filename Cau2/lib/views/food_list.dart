import 'package:flutter/material.dart';
import '../utils/data.dart';
import '../widgets/food_item.dart';

class FoodListView extends StatelessWidget {
  const FoodListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh Sach Mon An"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: foodList.length,
              itemBuilder: (context, index) {
                return FoodItem(food: foodList[index]);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "MSSV: 6451071054",
              style: TextStyle(fontSize: 16),
            ),
          )
        ],
      ),
    );
  }
}