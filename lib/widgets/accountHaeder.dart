import 'package:flutter/material.dart';

class Account_Header extends StatelessWidget {
  const Account_Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child:Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(27),
            child: Image.asset(
              "assets/person.jpg",
              width: 64,
              height: 64,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(width: 20),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Afsar Hossen",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),

                  SizedBox(width: 10),

                  Icon(Icons.edit, color: Color(0xff53B175)),
                ],
              ),

              SizedBox(height: 5),

              Text(
                "Imshuvo97@gmail.com",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                  color: Color(0xff7C7C7C),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
