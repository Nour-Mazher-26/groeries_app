import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BevergesScreen());
  }
}

class BevergesScreen extends StatelessWidget {
  const BevergesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                  

                 child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.arrow_back_ios),
                    ),
                  ),

                  Text(
                    "Beverages",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.tune_sharp),
                  ),
                ],
              ),

              SizedBox(height: 10),

              PageProductDetalis(
                Image1: "assets/coke.png",
                NameProduct1: "Diet Coke",
                MLText1: "355ml,Price",
                Sale1: "\$1.99",
                Image2: "assets/Sprite.png",
                NameProduct2: "Sprite Can",
                MLText2: "325ml,Price",
                Sale2: "\$1.50",
              ),

              SizedBox(height: 15.5),

              PageProductDetalis(
                Image1: "assets/grapeJuice.png",
                NameProduct1: "Apple &Grape Juice",
                MLText1: "2L,Price",
                Sale1: "\$15.99",
                Image2: "assets/Orenge juice.png",
                NameProduct2: "Orenge Juice",
                MLText2: "2L,price",
                Sale2: "\$15.99",
              ),

              SizedBox(height: 15.5),

              PageProductDetalis(
                Image1: "assets/cocacola.png",
                NameProduct1: "Coca Cola Can",
                MLText1: "325ml,Price",
                Sale1: "\$4.99",
                Image2: "assets/pepci.png",
                NameProduct2: "Pepsi Can",
                MLText2: "330ml,Price",
                Sale2: "\$4.99",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageProductDetalis extends StatelessWidget {
  const PageProductDetalis({
    super.key,
    required this.Image1,
    required this.NameProduct1,
    required this.MLText1,
    required this.Sale1,
    required this.Image2,
    required this.NameProduct2,
    required this.MLText2,
    required this.Sale2,
    this.onTap1,
    this.onTap2,
  });

  final String Image1;
  final String NameProduct1;
  final String MLText1;
  final String Sale1;
  final String Image2;
  final String NameProduct2;
  final String MLText2;
  final String Sale2;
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
              height: 245,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffE2E2E2)),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(Image1, height: 80, fit: BoxFit.contain),
                  ),
            
                  SizedBox(height: 16),
            
                  Text(
                    NameProduct1,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),
            
                  Text(
                    MLText1,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(400),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
            
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Sale1,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight(600),
                          color: Color(0xff181725),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(14.33),
                        decoration: BoxDecoration(
                          color: Color(0xff53B175),
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Icon(Icons.add, size: 25, color: Colors.white),
                      ),
                    ],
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
              height: 245,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffE2E2E2)),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(Image2, height: 80, fit: BoxFit.contain),
                  ),
                  Text(
                    NameProduct2,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),
                  Text(
                    MLText2,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(400),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
            
                  SizedBox(height: 20),
            
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Sale2,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight(600),
                          color: Color(0xff181725),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(14.33),
                        decoration: BoxDecoration(
                          color: Color(0xff53B175),
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Icon(Icons.add, size: 25, color: Colors.white),
                      ),
                    ],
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
