import 'package:flutter/material.dart';


import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_button.dart';

import '../services/auth_service.dart';

import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Logo
              Image.asset(
                "assets/images/ridego_logo.png",
                height: 110,
              ),

              const SizedBox(height: 25),

              Text(
                "Welcome to RideGo",
                style: AppTextStyles.heading1,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              Text(
                "Ride • Food • Parcel",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 45),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Phone Number",
                  style: AppTextStyles.heading3,
                ),
              ),

              const SizedBox(height: 10),

              CustomTextField(
                controller: phoneController,
                hintText: "98XXXXXXXX",
                keyboardType: TextInputType.phone,
                prefix: const Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    "🇳🇵 +977",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              PrimaryButton(
  text: "Continue",
  isLoading: isLoading,
  onPressed: () async {
    String phone = phoneController.text.trim();

    if (phone.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter a valid 10-digit phone number"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    await AuthService.instance.sendOtp(
      phoneNumber: "+977$phone",

      onCodeSent: () {
        setState(() {
          isLoading = false;
        });

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const OtpScreen(),
          ),
        );
      },

      onError: (error) {
        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error)),
        );
      },
    );
  },
),

              const SizedBox(height: 35),

              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "OR",
                      style: AppTextStyles.caption,
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 30),

             
                  
              const SizedBox(height: 30),

SocialButton(
  image: "assets/images/google_logo.png",
  text: "Continue with Google",
  onPressed: () {},
),

const SizedBox(height: 15),

              TextButton(
                onPressed: () {},
                child: const Text(
                  "Continue as Guest",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Text(
                "By continuing you agree to our\nTerms & Privacy Policy",
                textAlign: TextAlign.center,
                style: AppTextStyles.caption,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}