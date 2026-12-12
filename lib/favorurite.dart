import 'package:flutter/material.dart';
import 'package:groeries_app/widgets/app_button.dart';
import 'package:groeries_app/widgets/favoruriteProduct.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FavoruriteScreen());
  }
}

class FavoruriteScreen extends StatelessWidget {
  const FavoruriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(
              "Favorurite",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight(400),
                color: Color(0xff181725),
              ),
            ),

            SizedBox(height: 22.7),

            Divider(),

          Expanded(child: ListView(
            children: [
                          Favorurite_Product(
              ImagePath: "assets/Sprite.png",
              NameProduct: "Sprite Can",
              CountProduct: "325ml,Price",
              SaleProduct: "\$1.50",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/coke.png",
              NameProduct: "Diet Coke",
              CountProduct: "355ml, Price",
              SaleProduct: "\$1.99",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/grapeJuice.png",
              NameProduct: "Apple & Grape Juice",
              CountProduct: "2L, Price",
              SaleProduct: "\$15.50",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/cocacola.png",
              NameProduct: "Coca Cola Can",
              CountProduct: "325ml,Price",
              SaleProduct: "\$4.99",
            ),

            Divider(),

            Favorurite_Product(
              ImagePath: "assets/pepci.png",
              NameProduct: "Pepis Can",
              CountProduct: "330ml, Price",
              SaleProduct: "\$4.99",
            ),

            Divider(),
            ],
          ),
          ),
           

            App_Button(
              text: "Add All To Cart",
              buttoncolor: Color(0xff53B175),
              textColor: Colors.white,

              onTap: () {
                showDialog(context: context, builder: (context) => Dialog(
                backgroundColor: Colors.white,
                    surfaceTintColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(18),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.close),
                            ),
                          ),

                          Image.asset("assets/failedScreen.png"),
                          SizedBox(height: 25),
                          Text(
                            "Oops!Order Failed",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight(600),
                              color: Color(0xff181725),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Something went tembly wrong.",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(400),
                              color: Color(0xff7C7C7C),
                            ),
                          ),

                          SizedBox(height: 30),

                          App_Button(
                            text: "Please Try Again",
                            buttoncolor: Color(0xff53B175),
                            textColor: Colors.white,
                          ),

                          App_Button(
                            text: "Back to home",
                            buttoncolor: Colors.white,
                            textColor: Colors.black,
                          ),
                        ],
                      ),
                    ),
                ));
              },
            ),
          ],
        ),
      ),
    );
  }
}
