import 'package:flutter/material.dart';
import 'package:groeries_app/homeslised.dart';

import '../widgets/ad_headline.dart';

import '../widgets/search_box.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            children: [
              Image.asset("assets/Group.png", height: 30),

              SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on),
                  Text(
                    "Dhaka, Banassre",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff4C4F4D),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              SearchBox(),

              SizedBox(height: 20),

             HomeSlider(),
              SizedBox(height: 30),

              Ad_headline(firstText: "Exclusive Offer"),

              SizedBox(height: 20),

              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 173,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffE2E2E2)),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            index == 0
                                ? "assets/Bananas .png"
                                : "assets/apple.png",
                          ),

                          SizedBox(height: 12),

                          Text(
                            index == 0 ? "Organic Bananas" : "Red Apple",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(400),
                              color: Color(0xff181725),
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            index == 0 ? "7pcs,Priceg" : "1Kg,Priceg",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight(400),
                              color: Color(0xff7C7C7C),
                            ),
                          ),

                          SizedBox(height: 36.8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$4.99",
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
                                child: Icon(
                                  Icons.add,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );

                  },
                  separatorBuilder: (context, index) => SizedBox(width: 12),

                  itemCount: 3,
                ),
              ),

              SizedBox(height: 30),

              Ad_headline(firstText: "Best Selling"),

              SizedBox(height: 20.28),

              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 173,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffE2E2E2)),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            index == 0
                                ? "assets/Red pepper.png"
                                : "assets/Ginger.png",
                          ),

                          SizedBox(height: 12),

                          Text(
                            index == 0 ? "Red Pepper " : "Ginger",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(400),
                              color: Color(0xff181725),
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "7pcs,Priceg",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight(400),
                              color: Color(0xff7C7C7C),
                            ),
                          ),

                          SizedBox(height: 36.8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$4.99",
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
                                child: Icon(
                                  Icons.add,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 12),

                  itemCount: 3,
                ),
              ),

              SizedBox(height: 30),

              Ad_headline(firstText: "Groceries"),

              SizedBox(
                height: 105,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 248,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: index == 0
                              ? Color(0xffF8A44C)
                              : Color(0xff53B175),
                        ),
                        borderRadius: BorderRadius.circular(18),
                        color: index == 0
                            ? Color(0xffF8A44C)
                            : Color(0xff53B175),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            index == 0
                                ? "assets/Pulses.png"
                                : "assets/Rice.png",
                          ),

                          Center(
                            child: Text(
                              index == 0 ? "Pulses " : "Rice",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight(600),
                                color: Color(0xff3E423F),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 12),

                  itemCount: 3,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 173,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffE2E2E2)),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            index == 0
                                ? "assets/Beef Bone.png"
                                : "assets/Broiler Chicken.png",
                          ),
                          SizedBox(height: 12),

                          Text(
                            index == 0 ? "Beef Bone " : "Broiler Chicken",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(400),
                              color: Color(0xff181725),
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "1Kg,Priceg",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight(400),
                              color: Color(0xff7C7C7C),
                            ),
                          ),

                          SizedBox(height: 36.8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$4.99",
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
                                child: Icon(
                                  Icons.add,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 12),

                  itemCount: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
