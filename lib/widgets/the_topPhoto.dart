// ignore_for_file: file_names, sized_box_for_whitespace, deprecated_member_use

import 'package:flutter/material.dart';

class TheTopphoto extends StatelessWidget {
  const TheTopphoto({super.key});

  @override
  Widget build(BuildContext context) {
    return     Container(
                  height: 200,
                  child: Stack(
                    children: [
                      Positioned(
                        top: -120,
                        left: -40,
                        right: -50,
                        child: Image.asset(
                          "assets/topphoto.png",
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xff0E0E00).withOpacity(.3),
                              Color(0xff0E0E00),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
  }
}