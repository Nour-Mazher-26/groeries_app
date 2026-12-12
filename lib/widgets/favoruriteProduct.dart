import 'package:flutter/material.dart';

class Favorurite_Product extends StatelessWidget {
  const Favorurite_Product({super.key, required this.ImagePath, required this.NameProduct, required this.CountProduct, required this.SaleProduct});

  final String ImagePath;
  final String NameProduct;
  final String CountProduct;
  final String SaleProduct;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Row(
        children: [
          Image.asset(ImagePath, width: 30, fit: BoxFit.contain),

          SizedBox(width: 42),

          Column(
            children: [
              Text(
                NameProduct,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                  color: Color(0xff181725),
                ),
              ),

              SizedBox(height: 6),

              Text(
                CountProduct,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(400),
                  color: Color(0xff7C7C7C),
                ),
              ),
            ],
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                SaleProduct,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(600),
                  color: Color(0xff181725),
                ),
              ),

              SizedBox(width: 15,),

              Icon(Icons.arrow_forward_ios),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
