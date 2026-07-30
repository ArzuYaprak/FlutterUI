import 'package:flutter/material.dart';
import 'package:flutterui/constant/app_constant.dart';
import 'package:flutterui/pages.dart/detailPage.dart';
import 'package:flutterui/widgets/customHeader.dart';
import 'package:flutterui/widgets/purple_overlay.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> units = [
      {"unit": "UNIT 1", "title": "Introduction"},
      {"unit": "UNIT 2", "title": "Jobs and school"},
      {"unit": "UNIT 3", "title": "Food and drinks"},
      {"unit": "UNIT 4", "title": "Places and directions"},
      {"unit": "UNIT 5", "title": "Lifestyle"},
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
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 8,
                ),

                itemCount: units.length,
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 14);
                },
                itemBuilder: (context, index) {
                  final unit = units[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            unit: unit["unit"]!,
                            title: unit["title"]!,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: index.isEven
                              ? [
                                  const Color(AppConstant.deepPurple),
                                  const Color(AppConstant.purple),
                                ]
                              : [
                                  const Color(AppConstant.deepPink),
                                  const Color(AppConstant.pink),
                                ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  unit["unit"]!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  unit["title"]!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white70,
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              size: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
