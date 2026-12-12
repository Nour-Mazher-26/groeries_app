import 'package:flutter/material.dart';

class Product_mycart extends StatelessWidget {
  const Product_mycart({super.key, required this.ImagePath, required this.maintext, required this.countProduct, required this.saleproduct});
  final String ImagePath;
  final String maintext;
  final String countProduct;
  final String saleproduct;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.27),
      child: Row(
        children: [
          Image.asset(
            ImagePath,
             width: 70, 
             fit: BoxFit.contain),

          SizedBox(width: 32.71),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      maintext,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(400),
                        color: Color(0xff181725),
                      ),
                    ),

                    Icon(Icons.close),
                  ],
                ),

                SizedBox(height: 5),

                Text(
                  countProduct,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight(400),
                    color: Color(0xff7C7C7C),
                  ),
                ),

                SizedBox(height: 12),

                UpdateItemCartCount(saleproduct: saleproduct),

                SizedBox(height: 30,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UpdateItemCartCount extends StatelessWidget {
  const UpdateItemCartCount({
    super.key,
    required this.saleproduct,
  });

  final String saleproduct;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(14.33),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: Color(0xffF0F0F0)),
          ),
          child: Icon(Icons.remove, color: Color(0xffB3B3B3)),
        ),
    
        Spacer(),
    
        Text(
          "1",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),
        ),
    
        SizedBox(width: 17.45),
    
        Container(
          padding: EdgeInsets.all(14.33),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: Color(0xffF0F0F0)),
          ),
          child: Icon(Icons.add, color: Color(0xff53B175)),
        ),
    
        Spacer(),
    
        Text(
          saleproduct,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),
        ),
      ],
    );
  }
}
