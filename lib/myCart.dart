import 'package:flutter/material.dart';
import 'package:groeries_app/order_accepted.dart';
import 'package:groeries_app/widgets/app_button.dart';
import 'package:groeries_app/widgets/productcart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyCart());
  }
}

class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(
              "My Cart",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight(400),
                color: Color(0xff181725),
              ),
            ),
            Divider(),

            SizedBox(height: 30),

            Expanded(
              child: ListView(
                children: [
                  Product_mycart(
                    ImagePath: "assets/Red pepper.png",
                    maintext: "Bell PePPer Red",
                    countProduct: "1Kg,Price",
                    saleproduct: "\$4.99",
                  ),

                  Divider(),

                  Product_mycart(
                    ImagePath: "assets/Eggss.png",
                    maintext: "Egg Chicken Red",
                    countProduct: "4Pcs,Price",
                    saleproduct: "\$1.99",
                  ),

                  Divider(),

                  Product_mycart(
                    ImagePath: "assets/Bananas .png",
                    maintext: "Organic Bananas",
                    countProduct: "12Kg,Price",
                    saleproduct: "\$3.00",
                  ),

                  Divider(),

                  Product_mycart(
                    ImagePath: "assets/Ginger.png",
                    maintext: "Ginger",
                    countProduct: "250gm , Price",
                    saleproduct: "\$2.99",
                  ),

                  Divider(),
                ],
              ),
            ),

            Button_cart(
              text: "Go to checkout",
              buttoncolor: Color(0xff53B175),
              textColor: Colors.white,
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  backgroundColor: Colors.white,
                  builder: (context) => BottomSheetBody(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BottomSheetBody extends StatelessWidget {
  const BottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Text(
                    "Checkout",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),

                  Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: Color(0xff181725)),
                  ),
                ],
              ),
            ),
            Divider(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Text(
                    "Delivery",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  Spacer(),
                  Text(
                    "SelectMethod",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, color: Color(0xff181725)),
                ],
              ),
            ),

            Divider(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Text(
                    "Payment",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.payments_outlined),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, color: Color(0xff181725)),
                ],
              ),
            ),

            Divider(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Text(
                    "Promo Code",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Pick discount",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, color: Color(0xff181725)),
                ],
              ),
            ),

            Divider(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Text(
                    "Total Cost",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  Spacer(),
                  Text(
                    "\$13.97",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, color: Color(0xff181725)),
                ],
              ),
            ),

            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Text(
                    "By placing an order you agree to our ",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),

                  Text(
                    "Terms",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),

                  Text(
                    " and",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),

                  Text(
                    "conditions",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                ],
              ),
            ),

            App_Button(
              text: "Place Order",
              buttoncolor: Color(0xff53B175),
              textColor: Colors.white,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderAcceptedScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class Button_cart extends StatelessWidget {
  const Button_cart({
    super.key,
    required this.text,
    required this.buttoncolor,
    required this.textColor,
    this.onTap,
  });

  final String text;
  final Color buttoncolor;
  final Color textColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        debugPrint("Pressed: $text"); // for testing
        onTap?.call();
      },
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 24.5),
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
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
