// ignore_for_file: file_names

import 'package:flutter/material.dart';

class Planet {
  final String name;
  final String image;
  final String description;
  final String distanceFromSun;
  final String diameter;
  final Color glowColor;

  Planet({
    required this.name,
    required this.image,
    required this.description,
    required this.distanceFromSun,
    required this.diameter,
    required this.glowColor,
  });
}