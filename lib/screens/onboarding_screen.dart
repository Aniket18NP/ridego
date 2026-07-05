import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'onboarding_page.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  bool isLastPage = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: PageView(
                controller: _controller,

                onPageChanged: (index) {
                  setState(() {
                    isLastPage = index == 2;
                  });
                },

                children: const [

                  OnboardingPage(
                    image: "assets/images/ride.png",
                    title: "Ride Anywhere",
                    subtitle:
                        "Book rides in seconds with real-time driver tracking.",
                  ),

                  OnboardingPage(
                    image: "assets/images/food.png",
                    title: "Order Food",
                    subtitle:
                        "Delicious meals from your favorite restaurants delivered fast.",
                  ),

                  OnboardingPage(
                    image: "assets/images/parcel.png",
                    title: "Send Parcels",
                    subtitle:
                        "Fast, secure and reliable parcel delivery with live tracking.",
                  ),
                ],
              ),
            ),

            SmoothPageIndicator(
              controller: _controller,
              count: 3,
              effect: const WormEffect(
                dotHeight: 10,
                dotWidth: 10,
                spacing: 8,
                activeDotColor: Color(0xFF1565C0),
                dotColor: Color(0xFFD9D9D9),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [

                  TextButton(
                    onPressed: goToLogin,
                    child: const Text(
                      "Skip",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),

                  const Spacer(),

                  isLastPage
                      ? ElevatedButton(
                          onPressed: goToLogin,
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            child: Text(
                              "Get Started",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        )
                      : SizedBox(
  width: 120,
  height: 50,
  child: ElevatedButton(
    onPressed: () {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    },
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
    child: const Text(
      "Next",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
                ],
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}