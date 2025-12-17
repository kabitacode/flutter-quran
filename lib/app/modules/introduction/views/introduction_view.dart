import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:quranapp/app/routes/app_pages.dart';
import 'package:quranapp/app/utils/theme.dart';

import '../controllers/introduction_controller.dart';

class IntroductionView extends GetView<IntroductionController> {
  const IntroductionView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text(
          "Al-Quran App",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 20,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 50),
          child: Text(
            "The best of you is someone who learns the Qur'an, then teaches it [HR.Bukhari]",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
            width: 300,
            height: 300,
            child: Lottie.asset('assets/lotties/quran_animation.json')),
        const SizedBox(
          height: 20,
        ),
        ElevatedButton(
            onPressed: () => {Get.offAllNamed(Routes.HOME)},
            child: const Text('Get Started'),
            style: ElevatedButton.styleFrom(
                primary: bgColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)))),
      ])),
    );
  }
}
