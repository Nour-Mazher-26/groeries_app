import 'package:flutter/material.dart';
import 'package:groeries_app/BevergesScreen.dart';
import 'package:groeries_app/filtersScreen.dart';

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

class EggScreen extends StatelessWidget {
  const EggScreen({super.key});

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
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.arrow_back_ios),
                  ),
                  ),
                  Text(
                    "Egg",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight(400),
                      color: Color(0xff181725),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:IconButton(onPressed: ()=>Navigator.push(
                      context,
                       MaterialPageRoute(builder: (context)=>FiltersScreen())),
                     icon: Icon(Icons.tune_sharp))
                     ,
                  ),
                ],
              ),

              SizedBox(height: 10),

        PageProductDetalis(Image1: "assets/Eggss.png",
         NameProduct1: "Egg Chicken Red", 
        MLText1: "4Pcs,Price", 
        Sale1: "\$1.99",
        Image2: "assets/pngfuel 18.png",
        NameProduct2: "Egg Chicken White",
         MLText2: "180g,Price",
         Sale2: "\$1.50"),

         SizedBox(height: 15.5,),


        PageProductDetalis(
          Image1: "assets/eggPasta.png", NameProduct1: "Egg Pasta", MLText1: "30gm,Price", Sale1: "\$15.99", 
          Image2: "assets/eggNoodles.png", NameProduct2: "Egg Noodles", MLText2: "2L,price", Sale2: "\$15.99"
          ),

          SizedBox(height: 15.5,),

          PageProductDetalis(
            Image1: "assets/Mayonnaise-Eggless-473ml 2.png", NameProduct1: "Mayonnaise Eggless", MLText1: "473ml,Price", Sale1: "\$10.99",
             Image2: "assets/Egg Noodles.png", NameProduct2: "Egg Noodles", MLText2: "2L,Price", Sale2: "\$10.99")
            ],
          ),
        ),
      ),
    );
  }
}
