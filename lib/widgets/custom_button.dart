// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.onTap, required this.text});
  final VoidCallback onTap;
  String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(seconds: 2),
        curve: Curves.bounceInOut,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        height: 55,
        width: 250,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0xffEE403D),
          borderRadius: BorderRadius.circular(29),
          border: Border.all(width: 1),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Icon(Icons.arrow_forward, size: 25, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
