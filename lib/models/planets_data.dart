// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:space_app/models/planetsInfo.dart';

class PlanetsData {
  static List<Planet> planets = [
    Planet(
      name: "Mercury",
      image: "assets/mercury.png",
      description:
          "Mercury is the closest planet to the Sun and the smallest in the solar system. "
          "It has no atmosphere to retain heat, causing extreme temperature changes between day and night. "
          "A year on Mercury lasts only 88 Earth days.",
      distanceFromSun: "57.9 million km",
      diameter: "4,879 km",
      glowColor: Colors.grey,
      model3D: '',
    ),

    Planet(
      name: "Venus",
      image: "assets/venus.png",
      description:
          "Venus is the hottest planet due to its thick atmosphere made of carbon dioxide. "
          "Its surface temperature is hot enough to melt lead. "
          "Venus rotates in the opposite direction of most planets and has very slow rotation.",
      distanceFromSun: "108.2 million km",
      diameter: "12,104 km",
      glowColor: Colors.orangeAccent,
      model3D: '',
    ),

    Planet(
      name: "Earth",
      image: "assets/earth.png",
      description:
          "Earth is the only known planet that supports life. "
          "It has liquid water, a protective atmosphere, and a strong magnetic field. "
          "About 71% of Earth's surface is covered by oceans.",
      distanceFromSun: "149.6 million km",
      diameter: "12,742 km",
      glowColor: Colors.blue,
      model3D: '',
    ),

    Planet(
      name: "Mars",
      image: "assets/mars.png",
      description:
          "Mars is known as the Red Planet because of iron oxide on its surface. "
          "It has the largest volcano and canyon in the solar system. "
          "Scientists believe Mars once had liquid water and may have supported life.",
      distanceFromSun: "227.9 million km",
      diameter: "6,779 km",
      glowColor: Colors.redAccent,
      model3D: '',
    ),

    Planet(
      name: "Jupiter",
      image: "assets/jupiter.png",
      description:
          "Jupiter is the largest planet in the solar system and is made mostly of gas. "
          "It has a powerful magnetic field and dozens of moons. "
          "The Great Red Spot is a giant storm that has lasted for hundreds of years.",
      distanceFromSun: "778.5 million km",
      diameter: "139,820 km",
      glowColor: Colors.orange,
      model3D: '',
    ),

    Planet(
      name: "Saturn",
      image: "assets/saturn.png",
      description:
          "Saturn is famous for its beautiful ring system made of ice and rock. "
          "It is a gas giant and has more than 80 moons. "
          "Despite its large size, Saturn is very low in density.",
      distanceFromSun: "1.43 billion km",
      diameter: "116,460 km",
      glowColor: Colors.amber,
      model3D: '',
    ),

    Planet(
      name: "Uranus",
      image: "assets/uranus.png",
      description:
          "Uranus is an ice giant with a pale blue color due to methane in its atmosphere. "
          "It rotates on its side, making its seasons extremely unusual. "
          "Uranus is one of the coldest planets in the solar system.",
      distanceFromSun: "2.87 billion km",
      diameter: "50,724 km",
      glowColor: Colors.lightBlueAccent,
      model3D: '',
    ),

    Planet(
      name: "Neptune",
      image: "assets/neptune.png",
      description:
          "Neptune is the farthest planet from the Sun and is known for its deep blue color. "
          "It has the fastest winds in the solar system, reaching over 2,000 km/h. "
          "Neptune takes 165 Earth years to complete one orbit around the Sun.",
      distanceFromSun: "4.5 billion km",
      diameter: "49,244 km",
      glowColor: Colors.blueAccent,
      model3D: '',
    ),
  ];
}
