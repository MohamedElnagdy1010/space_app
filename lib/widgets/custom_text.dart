// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.size,
    required this.weight,
    required this.thecolor,
    this.maxLines=3
  });
  final String text;
  final double size;
  final FontWeight weight;
  final Color thecolor;
  final int maxLines;
  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines:maxLines ,
      overflow: TextOverflow.ellipsis,

      text,
      style: TextStyle(fontSize: size, fontWeight: weight, color: thecolor),
    );
  }
}
