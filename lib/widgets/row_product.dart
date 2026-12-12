import 'package:flutter/material.dart';

class Row_Product extends StatelessWidget {
  const Row_Product({
    super.key,
    required this.Image1,
    required this.text1,
    required this.colorborder1,
    required this.color1,
    required this.Image2,
    required this.text2,
    required this.colorborder2,
    required this.color2,
     this.onTap1,
      this.onTap2,
  });

  final String Image1;
  final String text1;
  final Color colorborder1;
  final Color color1;
  final String Image2;
  final String text2;
  final Color colorborder2;
  final Color color2;
  final VoidCallback? onTap1;
  final VoidCallback? onTap2;
  

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onTap1,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 190,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: color1,
                border: Border.all(color: colorborder1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(Image1, height: 80, fit: BoxFit.contain),
            
                  SizedBox(height: 16),
            
                  Text(
                    text1,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        SizedBox(width: 15),

        Expanded(
          child: InkWell(
            onTap: onTap2,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 190,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: colorborder2),
                color: color2,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(Image2, height: 80, fit: BoxFit.contain),
                  Text(
                    text2,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
