import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:welearn/features/auth/presentation/pages/homescreen/home.dart';
import 'features/auth/presentation/pages/education_details/education_detail_page.dart';
import 'features/auth/presentation/pages/login/widgets/login_success.dart';
import 'features/auth/presentation/pages/otp/otp_verification_page.dart';
import 'features/auth/presentation/pages/register/register_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WeLearn',
      builder: EasyLoading.init(),
      // home: GoogleAuthPage(),
      // home: RegisterPage(),
      // home: OtpVerificationPage(),
      // home: EducationDetailsPage(),
      // home: LoginSuccess(),
      home: HomePage(),
    );
  }
}