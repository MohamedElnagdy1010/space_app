// ignore_for_file: deprecated_member_use, sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:space_app/models/planetsInfo.dart';
import 'package:space_app/models/planets_data.dart';
import 'package:space_app/screens/planet_details.dart';
import 'package:space_app/widgets/custom_button.dart';
import 'package:space_app/widgets/custom_text.dart';
import 'package:space_app/widgets/the_topPhoto.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController(
      viewportFraction: 0.7, 
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  int currentIndex = 0;
  List<Planet> planets = PlanetsData.planets;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [
          SizedBox(
            height: 237,
            child: Stack(
              children: [
                // Positioned(
                //   top: -120,
                //   left: -50,
                //   right: -50,
                //   child: Image.asset(
                //     "assets/moon.png",
                //     height: 300,
                //     fit: BoxFit.cover,
                //   ),
                // ),
                // Container(
                //   height: 200,
                //   child: Stack(
                //     children: [
                //       Positioned(
                //         top: -120,
                //         left: -40,
                //         right: -50,
                //         child: Image.asset(
                //           "assets/moon.png",
                //           height: 300,
                //           fit: BoxFit.cover,
                //         ),
                //       ),
                //       Container(
                //         decoration: BoxDecoration(
                //           gradient: LinearGradient(
                //             begin: Alignment.topCenter,
                //             end: Alignment.bottomCenter,
                //             colors: [
                //               Color(0xff0E0E00).withOpacity(0),
                //               Color(0xff0E0E00),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                TheTopphoto(),
                Positioned(
                  top: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: CustomText(
                      text: 'Explore',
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
                    text: 'Which planet\nwould you like to explore?',
                    size: 22,
                    weight: FontWeight.w600,
                    thecolor: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          Spacer(),

          // SizedBox(
          //   height: 400,
          //   child: PageView.builder(
          //     itemCount: 1000,
          //     controller: controller,
          //     // physics: ,
          //     onPageChanged: (index) {
          //       setState(() {
          //         currentIndex = index;
          //       });
          //     },
          //     itemBuilder: (context, index) {
          //       int realIndex = index % images.length;
          //       return Center(
          //         child: ClipOval(
          //           child: Image.asset(
          //             images[currentIndex],
          //             width: 342,
          //             height: 339,
          //             fit: BoxFit.cover,
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // ),
          SizedBox(
            height: 400,
            child: PageView.builder(
              controller: controller,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 1000,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index % planets.length;
                });
              },
              itemBuilder: (context, index) {
                int realIndex = index % planets.length;

                return AnimatedBuilder(
                  animation: controller,
                  builder: (context, child) {
                    double value = 1;

                    if (controller.position.haveDimensions) {
                      value = controller.page! - index;
                      value = (1 - (value.abs() * 0.3)).clamp(0.7, 1.0);
                    }

                    return Center(
                      child: Transform.scale(
                        scale: value,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: realIndex == currentIndex
                                ? [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.6),
                                      blurRadius: 40,
                                      spreadRadius: 5,
                                    ),
                                  ]
                                : [],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              planets[realIndex].image,
                              width: 280,
                              height: 280,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          //   Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceAround,
          //   children: [
          //     Container(
          //       padding: EdgeInsets.all(10),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(50),
          //         color: Colors.orange,
          //       ),
          //       child: IconButton(
          //         onPressed: () {},
          //         icon: Icon(Icons.arrow_back, size: 30),
          //       ),
          //     ),
          //     Text(
          //       planetName[0],
          //       style: TextStyle(
          //         fontSize: 24,
          //         fontWeight: FontWeight.w700,
          //         color: Colors.white,
          //       ),
          //     ),
          //     Container(
          //       padding: EdgeInsets.all(10),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(50),
          //         color: Colors.orange,
          //       ),
          //       child: IconButton(
          //         onPressed: () {},
          //         icon: Icon(Icons.arrow_forward, size: 30),
          //       ),
          //     ),
          //   ],
          // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Color(0xffEE403D),
                ),
                child: IconButton(
                  onPressed: () {
                    if (currentIndex > 0) {
                      controller.previousPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  icon: Icon(Icons.arrow_back, size: 30),
                ),
              ),

              AnimatedSwitcher(
                duration: Duration(milliseconds: 400),
                child: CustomText(
                  text: planets[currentIndex].name,
                  size: 24,
                  weight: FontWeight.w700,
                  thecolor: Colors.white,
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Color(0xffEE403D),
                ),
                child: IconButton(
                  onPressed: () {
                    if (currentIndex < planets.length - 1) {
                      controller.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  icon: Icon(Icons.arrow_forward, size: 30),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),

            child: CustomButton(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) =>
                        PlanetDetails(planet: planets[currentIndex]),
                  ),
                );
              },
              text: "explore ${planets[currentIndex].name} ",
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
