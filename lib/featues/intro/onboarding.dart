import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/methods/nevigations.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/featues/auth/login.dart';
import 'package:mart_app/main/main_screen.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            Appassets.onboarding,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 100,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  SvgPicture.asset(Appassets.whitecarrot),

                  SizedBox(height: 20),
                  Text(
                    "  Welcome\nto Our Store",
                    style: Textstyles.subbody.copyWith(
                      color: Colors.white,
                      fontSize: 34,
                    ),
                  ),
                  Text(
                    "Get your groceries in as fast as in one hour",
                    style: Textstyles.subtitle.copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 20),

                  CustomButton(
                    text: "Get started",
                    color: Appcolors.primarycolor,
                    onpressed: () {
                      pushto(context, MainScreen());
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
