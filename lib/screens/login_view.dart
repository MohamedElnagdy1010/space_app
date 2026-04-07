import 'package:flutter/material.dart';
import 'package:space_app/screens/home_view.dart';
import 'package:space_app/widgets/custom_button.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: -398,
              top: 33,
              child: AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: controller.value * .5 * 3.14,
                    child: child,
                  );
                },
                child: Image.asset("assets/sun.png", width: 740, height: 746),
              ),
            ),

            Positioned(
              bottom: 219,
              left: 16,
              child: Text(
                "Explore \nThe \n Universe ",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              right: 16,
              left: 16,
              bottom: 22,
              child: CustomButton(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const HomeView(),
                    ),
                  );
                },
                text: 'Explore',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
