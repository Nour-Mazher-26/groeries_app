import 'package:flutter/material.dart';

class Ad_headline extends StatelessWidget {
  const Ad_headline({super.key, required this.firstText});

  final String firstText;
 

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          firstText,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),
        ),

        Text(
          "See all",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight(600),
            color: Color(0xff53B175),
          ),
        ),
      ],
    );
  }
}
