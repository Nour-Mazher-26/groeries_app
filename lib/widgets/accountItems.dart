import 'package:flutter/material.dart';

class Account_Items extends StatelessWidget {
  const Account_Items({super.key, required this.nameIcon, required this.text});

  final IconData nameIcon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(nameIcon, color: Color(0xff181725)),

          SizedBox(width: 21),

          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(600),
                color: Color(0xff181725),
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
