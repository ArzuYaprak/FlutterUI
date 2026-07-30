import 'package:flutter/material.dart';
import 'package:flutterui/constant/app_constant.dart';
import 'package:flutterui/pages.dart/homePage.dart';
import 'package:flutterui/widgets/customDrawer.dart';
import 'package:flutterui/widgets/purple_overlay.dart';

class Onboardingpage extends StatelessWidget {
  const Onboardingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Customdrawer(),
      body: Column(
        children: [
          Stack(
            children: [
              // Arka plan resmi
              SizedBox(
                width: 385,
                height: 560,
                child: ClipRRect(
                  //içindeki widget'i yuvarlatılmış sınırlar içinde keser
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(150),
                  ),
                  child: Image.asset(
                    "assets/images/image.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Resmi mor ve soluk gösteren katman
              PurpleOverlay(
                width: 385,
                height: 560,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(150),
                ),
              ),

              // Sol üst menü butonu
              Positioned(
                top: 35,
                left: 15,
                child: Builder(
                  builder: (context) {
                    return IconButton(
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                        size: 30,
                      ),
                    );
                  },
                ),
              ),

              // Sağ üst beyaz daire
              Positioned(
                top: 42,
                right: 22,
                child: GestureDetector(
                  onTap: () {
                    debugPrint("Daireye basıldı");
                  },
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),

              // Resmin üzerindeki yazı
              const Positioned(
                left: 40,
                bottom: 65,
                child: Text(
                  AppConstant.text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.05,
                  ),
                ),
              ),
            ],
          ),
          Spacer(),
          // Beyaz alt alan
          Container(
            width: 385,
            height: 200,
            color: Colors.white,
            alignment: Alignment.center,
            child: SizedBox(
              width: 180,
              height: 42,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
                child: const Text(AppConstant.start),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
