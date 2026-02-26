import 'package:flutter/material.dart';

class InfoProduct extends StatelessWidget {
  const InfoProduct({super.key, required this.title, required this.description, required this.price});
  final String title;
  final String description;
  final double price;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          //description
          Text(
            description,
            style: TextStyle(fontSize: 14, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
          Text('\$${price.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, color: Colors.indigo)),
        ],
      ),
    );
  }
}
