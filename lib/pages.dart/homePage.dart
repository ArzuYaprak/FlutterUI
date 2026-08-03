import 'package:flutter/material.dart';
import 'package:flutterui/constant/appConstant.dart';
import 'package:flutterui/models/unitModel.dart';
import 'package:flutterui/pages.dart/detailPage.dart';
import 'package:flutterui/widgets/unitList.dart';
import 'package:flutterui/widgets/customHeader.dart';
import 'package:flutterui/widgets/purpleOverlay.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Unitmodel> units = [
      Unitmodel(title: "Introduction", unit: "UNIT 1"),
      Unitmodel(title: "Jobs and school", unit: "UNIT 2"),
      Unitmodel(title: "Food and drinks", unit: "UNIT 3"),
      Unitmodel(title: "Places and directions", unit: "UNIT 4"),
      Unitmodel(title: "Lifestyle", unit: "UNIT 5"),
      Unitmodel(title: "Introduction", unit: "UNIT 6"),
    ];

    return Scaffold(
      backgroundColor: const Color(AppConstant.color),
      body: SafeArea(
        child: Column(
          children: [
            // Üst resimli alan
            CustomHeader(
              height: 220,
              borderRadius: 55,
              smallTitle: "ENGLISH",
              mainTitle: AppConstant.unitText,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset("assets/images/image.png", fit: BoxFit.cover),
                  const PurpleOverlay(
                    width: double.infinity,
                    height: 220,
                    borderRadius: BorderRadius.zero,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            // Unit listesi
            UnitList(units: units),
          ],
        ),
      ),
    );
  }
}
