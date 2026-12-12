import 'package:flutter/material.dart';
import 'package:groeries_app/account.dart';
import 'package:groeries_app/explore.dart';
import 'package:groeries_app/favorurite.dart';
import 'package:groeries_app/homescreen.dart';
import 'package:groeries_app/myCart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BottomNavBarScreen());
  }
}

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int currentIndex = 0;
  List<Widget> Screens=[
    HomeScreen(),
    Explore(),
    MyCart(),
    FavoruriteScreen(),
    AcccountScreen(),

  ];
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Screens[currentIndex] ,

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
          
        },
        selectedItemColor: Color(0xff53B175),
        unselectedItemColor:Color(0xff030303) ,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            label: "Shop",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_search_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Account",
          ),
        ],
      ),
    );
  }
}
