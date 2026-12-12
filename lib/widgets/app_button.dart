import 'package:flutter/material.dart';

class App_Button extends StatelessWidget {
  const App_Button({
    super.key,
    required this.text,
    required this.buttoncolor,
    required this.textColor, this.onTap,
  });
  final String text;
  final Color buttoncolor;
  final Color textColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
 color: buttoncolor,
      borderRadius: BorderRadius.circular(19),
      clipBehavior: Clip.antiAlias,
       child: InkWell(
         onTap: onTap,
        borderRadius: BorderRadius.circular(19),
         child: Container(
          padding: EdgeInsets.symmetric(vertical: 24.5),
          width: double.infinity,
          decoration: BoxDecoration(
            color: buttoncolor,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(600),
                color: textColor,
              ),
            ),
          ),
             ),
       ),
     );
  }
}
