import 'package:flutter/material.dart';
import 'package:storeapp/feature/home/data/model/product_model.dart';
import 'package:storeapp/feature/home/presentation/widget/info_product.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade500,
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        spacing: 6,
        children: [
          //image
          Expanded(
            child: Image.network(product.image, height: 150, fit: BoxFit.cover),
          ),

          InfoProduct(
            title: product.title ,
            description: product.description,
            price: product.price,
          ),
        ],
      ),
    );
  }
}
