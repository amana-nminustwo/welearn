import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class LoginSuccess extends StatelessWidget {
  const LoginSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Cloud checkmark image
              Image.asset(
                'assets/images/login.png', // Replace with your image path
                width: 125,
                height: 132,
              ),
              const SizedBox(height: 24),
              // Login Successful text
              Text(
                'Login Successful!',
                style: GoogleFonts.inter(
                  color: const Color(0xFF8066FF), // Purple color
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              // Continue button
              ElevatedButton(
                onPressed: () {
                  // Use GetX for navigation
                  Get.offAllNamed('/home'); // Replace '/home' with your route
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5A4DD0), // Purple color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 16,
                  ),
                ),
                child: Text(
                  'Continue',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
