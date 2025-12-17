import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import './app/utils/theme.dart';

void main() {
  runApp(GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App",
      theme: themeLight,
      initialRoute: Routes.INTRODUCTION,
      getPages: AppPages.routes));
}
