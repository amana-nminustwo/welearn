import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/education_details/education_details_controller.dart';
import 'widgets/submit_button.dart';
import 'widgets/custom_dropdown.dart';

class EducationDetailsPage extends StatelessWidget {
  const EducationDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EducationDetailsController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new,
                        size: 20, color: Colors.black),
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  "Education Details",
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 30),

                CustomDropdown(
                  hintText: "Select Your Degree",
                  items: controller.degrees,
                  selectedValue: controller.selectedDegree,
                ),

                const SizedBox(height: 20),

                CustomDropdown(
                  hintText: "Select Your University",
                  items: controller.universities,
                  selectedValue: controller.selectedUniversity,
                ),

                const SizedBox(height: 20),

                CustomDropdown(
                  hintText: "Select Your Course",
                  items: controller.courses,
                  selectedValue: controller.selectedCourse,
                ),

                const SizedBox(height: 20),

                CustomDropdown(
                  hintText: "Select Your Scheme",
                  items: controller.schemes,
                  selectedValue: controller.selectedScheme,
                ),

                const SizedBox(height: 20),

                CustomDropdown(
                  hintText: "Select Your Current Semester",
                  items: controller.semesters,
                  selectedValue: controller.selectedSemester,
                ),

                const SizedBox(height: 40),

                SubmitButton(onTap: controller.submitDetails),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
