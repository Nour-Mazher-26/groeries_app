import 'package:flutter/material.dart';
import 'package:groeries_app/widgets/accountHaeder.dart';
import 'package:groeries_app/widgets/accountItems.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AcccountScreen());
  }
}

class AcccountScreen extends StatelessWidget {
  const AcccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 20,),
              Account_Header(),
             SizedBox(height: 25,),
             Divider(),
             Account_Items(nameIcon: Icons.shopping_bag, text:"Orders" ),
             Divider(),
             Account_Items(nameIcon: Icons.contact_mail_outlined, text: "My Details"),
             Divider(),
             Account_Items(nameIcon: Icons.location_on_outlined, text: "Delivery Address"),
             Divider(),
             Account_Items(nameIcon: Icons.payment_outlined, text: "Payment Methods"),
             Divider(),
             Account_Items(nameIcon: Icons.local_activity_outlined, text: "Promo Cord"),
             Divider(),
             Account_Items(nameIcon: Icons.notifications_none_outlined, text: "Notifecations"),
             Divider(),
             Account_Items(nameIcon: Icons.help_outline, text: "Help"),
             Divider(),
             Account_Items(nameIcon: Icons.warning_rounded, text: "About"),
             Divider(),
          
          
            Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                width: double.infinity,
                decoration: BoxDecoration(
          color: Color(0xffF2F3F2),
          borderRadius: BorderRadius.circular(19),
                ),
                child: 
                Stack(
                  alignment: Alignment.center,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child:Icon(
                Icons.logout,
                color:Color(0xff53B175),
                ),
            ),

          
            const  Text("Log Out", style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(600),
                color: Color(0xff53B175),
              ),),
            
          ],
                )
              
          
                ),
                
          
                
                
              ],
          ),
        )
      ),

    );
  }
}

