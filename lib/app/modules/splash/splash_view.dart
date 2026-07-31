import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'splash_controller.dart';
import '../../../core/theme/app_colors.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('assets/images/splash.json', width: 250, height: 250),
            const SizedBox(height: 5),
            SizedBox(
              width: 250.0,
              child: DefaultTextStyle(
                style:  const TextStyle(
                  fontSize: 25.0,
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.bold,
                ),
                child: AnimatedTextKit(

                  animatedTexts: [
                    // TyperAnimatedText(
                    //   'مطاعم القرموشي',

                     
                    //   textAlign: TextAlign.center,
                    //   speed: Duration(milliseconds: 200),
                    //   textStyle: const TextStyle(
                    //     fontSize: 32.0,
                    //     color: AppColors.primaryDark,
                    //     fontFamily: 'tajawal',
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                

                    ColorizeAnimatedText(
                      // 'القرموشي',
                       'مطاعم القرموشي',
                      textAlign: TextAlign.center,
                      // speed: Duration(milliseconds: 100),
                      textStyle:  const TextStyle(
                        fontSize: 25.0,
                        fontFamily: 'tajawal',
                        fontWeight: FontWeight.bold,
                      ),
                      colors: const [
                        AppColors.primary,
                        AppColors.secondary,
                        AppColors.primaryDark,
                        AppColors.secondaryDark,
                        AppColors.primary,
                      ],
                    ),
                 
                  ],
                  isRepeatingAnimation: true,
                  totalRepeatCount: 100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
