import 'package:flutter/material.dart';
import 'package:groeries_app/login.dart';
import 'package:groeries_app/widgets/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: OnbordingScreen());
  }
}

class OnbordingScreen extends StatelessWidget {
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset("assets/onbording (2).png").image,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Image.asset("assets/logo.png")),
          SizedBox(height: 20,),

            Center(
              child: Text(
                "Welcome \n To our Store",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight(600),
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),

            Text(
              "Get your groceries in as fast as one hour",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xffFCFCFCB2),
              ),
            ),
            SizedBox(height: 30,),

            App_Button(
              text: "Get Started",
              buttoncolor: Color(0xff53B175),
              textColor: Colors.white,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>const LoginScreen()),
                );
              },
            ),
            SizedBox(height: 100,),
          ],
        ),
      ),
    );
  }
}
