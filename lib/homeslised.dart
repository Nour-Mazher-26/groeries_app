import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

List<String> images = [
  "assets/fruits-vegetables.jpg",
 "assets/fruits.jpg",
"assets/picture-image.jpg",
"assets/vegetable.jpg",
];

class HomeSlider extends StatelessWidget {
  const HomeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 100.0, 
        autoPlay: true,
        viewportFraction: 1,
        ),
      items: images.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image:DecorationImage(
                  image: Image.asset(i).image
                  )
                   ),
            );
          },
        );
      }).toList(),
    );
  }
}
