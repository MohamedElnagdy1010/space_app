

import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:space_app/models/planetsInfo.dart';

import 'package:space_app/widgets/custom_text.dart';
import 'package:space_app/widgets/the_topPhoto.dart';

class PlanetDetails extends StatefulWidget {
  const PlanetDetails({super.key, required this.planet});
  final Planet planet;

  @override
  State<PlanetDetails> createState() => _PlanetDetailsState();
}

class _PlanetDetailsState extends State<PlanetDetails> {
  bool more = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // appBar: AppBar(
      //   leading: Container(
      //     alignment: Alignment(0, 0),
      //     padding: EdgeInsets.all(5),
      //     margin: EdgeInsets.all(5),
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(50),
      //       color: Colors.orange,
      //     ),
      //     child: IconButton(
      //       onPressed: () {},
      //       icon: Icon(Icons.arrow_back, size: 30),
      //     ),
      //   ),
      //   //  toolbarHeight: 150,
      //   flexibleSpace: TheTopphoto(),
      //   centerTitle: true,
      //   title: CustomText(
      //     text: "earth",
      //     size: 24,
      //     weight: FontWeight.w600,
      //     thecolor: Colors.white,
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 237,
              child: Stack(
                children: [
                  TheTopphoto(),

                  Positioned(
                    top: 30,
                    left: 16,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Color.fromARGB(200, 238, 64, 61),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.arrow_back, size: 30),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: CustomText(
                        text: widget.planet.name,
                        size: 24,
                        weight: FontWeight.w700,
                        thecolor: Colors.white,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 165,
                    left: 30,
                    child: CustomText(
                      text: widget.planet.name,
                      size: 30,
                      weight: FontWeight.w600,
                      thecolor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              // width:343,
              // height: 343,
              child: 
      Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(500),
    boxShadow: [
      BoxShadow(
        color: widget.planet.glowColor.withValues(alpha: .6),
        blurRadius: 40,
        spreadRadius: 5,
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: Image.asset(
      widget.planet.image,
      fit: BoxFit.cover,
      width: 343,
      height: 343,
    ),
  ),
),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 20,
              ),
              child: Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomText(
                    text: "About",
                    size: 24,
                    weight: FontWeight.w700,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: widget.planet.description,
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  maxLines: more ? 100 : 3,
                  ),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        more = !more;
                      });

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(31, 100, 12, 12),
                    ),
                    child: CustomText(
                      text: more ?   "See less" :"See More",
                      size: 20,
                      weight: FontWeight.w700,
                      thecolor: Colors.white54,
                    ),
                  ),
                  CustomText(
                    text:
                        "  Distance from Sun (km) : ${widget.planet.distanceFromSun}",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: "  Diameter (km) (hours) : ${widget.planet.diameter}",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: "  Orbital Period (Earth years) : 1",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: "  Radius (km) : 6371",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: " Mass (kg) : 5.972 × 10²⁴",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: "  Gravity (m/s²) : 9.81",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                  CustomText(
                    text: "  Surface Area (km²) : 5.10 × 10⁸",
                    size: 16,
                    weight: FontWeight.w400,
                    thecolor: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
