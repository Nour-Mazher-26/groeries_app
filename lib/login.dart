import 'package:flutter/material.dart';
import 'package:groeries_app/signup.dart';
import 'package:groeries_app/widgets/app_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 28.42),

              Center(child: Image.asset("assets/Group.png")),

              SizedBox(height: 80),

              Text(
                "Login",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight(600)),
              ),

              SizedBox(height: 12),

              Text(
                "Enter your email & password",
                style: TextStyle(fontSize: 16, color: Color(0xff7C7C7C)),
              ),

              SizedBox(height: 35),

              TextFormField(
                cursorColor: Color(0xff53B175),

                decoration: InputDecoration(
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff53B175)),
                  ),
                  labelText: "Email",
                  labelStyle: TextStyle(fontSize: 20, color: Colors.grey),
                  //استعمل hintلو عمل text فوق مش lable عشان الاتين يلخبطوا
                  // hintText: "example.com"
                ),
              ),

              SizedBox(height: 30),

              TextFormField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff53B175)),
                  ),
                  labelText: "Password",
                  labelStyle: TextStyle(fontSize: 20, color: Colors.grey),
                ),
              ),
              SizedBox(height: 18),

              // Row(
              // mainAxisAlignment: MainAxisAlignment.end,
              // children: [
              //   Text("Forgot Password?")
              //],
              // )
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    
                  },
              child: Text("Forgot Password?",style: TextStyle(fontWeight: FontWeight(500)),
              ),
              ),
              ),
              SizedBox(height: 28),

              App_Button(
                text: "login",
                buttoncolor: Color(0xff53B175),
                textColor: Colors.white,
              ),
              SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(fontWeight: FontWeight(600)),
                  ),

                  SizedBox(width: 4,),
                  InkWell(
                    onTap: () {
                     Navigator.push(context, 
                      MaterialPageRoute(
                        builder: (context)=>SignupScreen(),
                        ),
                        );
                    },
                    child: Text(
                    "SingUp",
                    style: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Color(0xff53B175),
                    ),
                  ),
                  ),
                 
                 SizedBox(height: 20,),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
