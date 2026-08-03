import 'package:flutter/material.dart';
import 'package:flutterui/constant/appConstant.dart';
import 'package:flutterui/models/unitModel.dart';
import 'package:flutterui/pages.dart/detailPage.dart';

class UnitList extends StatelessWidget {
  const UnitList({super.key, required this.units});

  final List<Unitmodel> units;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),

        itemCount: units.length,
        separatorBuilder: (context, index) {
          return const SizedBox(height: 14);
        },
        itemBuilder: (context, index) {
          final unit = units[index];

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              final selectedIndex = units[index];
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    unit: selectedIndex.unit,
                    title: selectedIndex.title,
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
                          unit.unit ?? "-",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          unit.title ?? "-",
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
                      border: Border.all(color: Colors.white70, width: 1.5),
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
    );
  }
}
