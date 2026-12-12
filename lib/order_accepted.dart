import 'package:flutter/material.dart';
import 'package:groeries_app/widgets/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: OrderAcceptedScreen());
  }
}

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
        
            Center(child: Image.asset("assets/0rder.png")),
        
            Spacer(),
        
           
            Center(
              child: Text("Your Order has been ",style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight(600),
                color: Color(0xff181725)
              ),),
            ),
             Center(
              child: Text(" accepted",style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight(600),
                color: Color(0xff181725)
              ),),
            ),
        
        
            SizedBox(height: 20,),
        
            Center(
              child: Text("Your items has been placcd and is on ",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xff7C7C7C)
              ),),
            ),
             Center(
             child: Text("it’s way to being processed",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xff7C7C7C)
              ),),
            ),
        
            Spacer(),
        
            App_Button(text: "Track Order", buttoncolor: Color(0xff53B175), textColor:Colors.white),
            App_Button(text: "Back tp home", buttoncolor: Colors.white, textColor: Colors.black),
          ],
        ),
      ),
    );
  }
}
