import 'package:flutter/material.dart';

class SearchBox extends StatelessWidget {
  const SearchBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        fillColor: Color(0xffF2F3F2),
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(Icons.search),
        hintText: "Search Store",
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(600),
          color: Color(0xff7C7C7C),
        ),
      ),
    );
  }
}
