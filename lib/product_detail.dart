import 'package:flutter/material.dart';
import 'package:groeries_app/widgets/app_button.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ProductDetail());
  }
}

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child:
            Column(
              children: [
                Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  Icon(Icons.arrow_back , color: Color(0xff181725),
                  ),
                  Icon(Icons.ios_share , color: Color(0xff181725),
                  )
              
              ],
                ),
            
            SizedBox(height: 16,),
          
          
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Color(0xffF2F3F2),
                    border: Border.all(color:Color(0xffF2F3F2) ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     Image.asset("assets/apple.png", height: 180,
                     fit: BoxFit.contain,
                     ),
          
                    ],
                  ),),
                  
          
            SizedBox(height: 30.5,),
               
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
          
                  children: [
                  Text("Naturel Red Apple",
              style:TextStyle(
                fontWeight: FontWeight(400),
                fontSize: 24,
                color: Color(0xff181725),
                
              ),),
              
              Icon(Icons.favorite_border),
              ],
                ),
                
              
              
              
              SizedBox(height: 10.5,) ,
          
              Text("1kg, Price", style: TextStyle(
             fontSize: 16,
             fontWeight: FontWeight(600),
             color: Color(0xff7C7C7C),
             ),),
              ],
            ),
          
          
          
          SizedBox(height:30.14 ,),
          
          Row(
            children: [
              Icon(Icons.remove , color: Color(0xffB3B3B3)),
              
              SizedBox(width: 20,),
          
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffE2E2E2)),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: Text("1",style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight(600),
                    color: Color(0xff181725),
                  ),),
                ),
              ),
          
              SizedBox(width: 20,),
          
              Icon(Icons.add , color: Color(0xff53B175),),
          
             const Spacer(),
          
              Text("\$4.99", style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight(400),
                color: Color(0xff181725),
              ),)
            ],
          ),
          SizedBox(height: 44,),
          
          Text("__________________________________________",
          style: TextStyle(color: Color(0xffE2E2E2B2),),),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [ Text(
                "Product Detail",
              style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight(600),
              color: Color(0xff181725),
            ),),
              
            Icon(Icons.keyboard_arrow_down)
            ],
              ),
            
            
            SizedBox(height: 10,),
          
            Text("Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good for Your Heart. As Part Of A Healtful And Varied Diet.",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight(400),
              color: Color(0xff7C7C7C),
            ),),],),
            
          
          
            SizedBox(height: 19,),
          
            Text("__________________________________________",
          style: TextStyle(color: Color(0xffE2E2E2B2),),),
            
          
           SizedBox(height: 20,),
          
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
          Text(
            "Nutritions",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight(600),
              color: Color(0xff181725),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xff7C7C7C)),
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0xffEBEBEB),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Text(
                    "100 gr",
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                ),
              ),
          
              Icon(Icons.keyboard_arrow_right),
            ],
          ),
                ],
            ),
          
          
          
            SizedBox(height: 20),
          
          
          Text(
            "__________________________________________",
            style: TextStyle(color: Color(0xffE2E2E2B2)),
          ),
          
          SizedBox(height: 20),
            
                
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
          Text(
            "Review",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight(600),
              color: Color(0xff181725),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5,
               (index)=>const Padding(padding: EdgeInsets.only(right: 2),
               child: Icon(Icons.star,
               color: Color(0xffF3603F),
               size: 18,),
               ),),
             ),
              Icon(Icons.keyboard_arrow_right),
            ],
          ),
                ],
            ),
           
          
          SizedBox(height: 23,),
          
          
          App_Button(text: "Add To Basket", buttoncolor: Color(0xff53B175),textColor: Colors.white,),
            
              ],
            ),
          ),
        ),
        
      
    );
  }
}

