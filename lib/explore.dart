import 'package:flutter/material.dart';
import 'package:groeries_app/BevergesScreen.dart';
import 'package:groeries_app/EggScreen.dart';
import 'package:groeries_app/widgets/row_product.dart';
import 'package:groeries_app/widgets/search_box.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Explore());
  }
}

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              const Center(
                child: Text(
                  "Find Products",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight(600),
                    color: Color(0xff181725),
                  ),
                ),
              ),

              SizedBox(height: 30),

              SearchBox(),

              SizedBox(height: 20),

              Row_Product(
                Image1: "assets/vegetable.png",
                text1: "Frash Fruits& Vegetable",
                colorborder1: Color(0xff53B175),
                color1: Color(0xff53B175),
                Image2: "assets/oil.png",
                text2: "Cooking Oil& Ghee",
                colorborder2: Color(0xffF8A44C),
                color2: Color(0xffF8A44C),
              ),

              SizedBox(height: 15),

              Row_Product(
                Image1: "assets/fish.png",
                text1: "Meat & Fish",
                colorborder1: Color(0xffF7A593),
                color1: Color(0xffF7A593),
                Image2: "assets/bakery.png",
                text2: "Bakery & Snacks",
                colorborder2: Color(0xffD3B0E0),
                color2: Color(0xffD3B0E0),
              ),

              SizedBox(height: 15),

              Row_Product(
                Image1: "assets/eggs.png",
                text1: "Dairy & Eggs",
                colorborder1: Color(0xffFDE598),
                color1: Color(0xffFDE598),
                onTap1: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EggScreen(),
                    ),
                  );
                  
                },
                Image2: "assets/beverages.png",
                text2: "Beverages",
                colorborder2: Color(0x40B7DFF5),
                color2: Color(0xffB7DFF5),
                onTap2: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BevergesScreen(),
                    ),
                  );
                },
              ),

              SizedBox(height: 15),

              Row_Product(
                Image1: "assets/fish.png",
                text1: "Meat & Fish",
                colorborder1: Color(0xff836AF6),
                color1: Color(0xff836AF6),
                Image2: "assets/bakery.png",
                text2: "Bakery & Snacks",
                colorborder2: Color(0xffD73B77),
                color2: Color(0xffD73B77),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
