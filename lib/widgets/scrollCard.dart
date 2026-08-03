import 'package:flutter/material.dart';
import 'package:flutterui/models/chapterModel.dart';
import 'package:flutterui/models/exerciseModel.dart';
import 'package:flutterui/widgets/chapterCard.dart';

class scrollCard extends StatelessWidget {
  const scrollCard({
    super.key,
    required this.chapters,
    required this.unit,
    required this.exercises,
  });

  final List<Chaptermodel> chapters;
  final String unit;
  final List<Exercisemodel> exercises;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 18, bottom: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: unitText(),
            ),
            const SizedBox(height: 12),
            // Yatay scroll alanı
            scroll(),
          ],
        ),
      ),
    );
  }

  SizedBox scroll() {
    return SizedBox(
      height: 135,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        itemCount: exercises.length,
        separatorBuilder: (context, index) {
          return const SizedBox(width: 12);
        },
        itemBuilder: (context, index) {
          final exercise = exercises[index];

          return Container(
            width: 105,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            decoration: BoxDecoration(
              color: exercise.color as Color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(exercise.icon as IconData, color: Colors.white, size: 36),
                Text(
                  exercise.title as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Text unitText() {
    return Text(
      "General Exercises $unit",
      style: const TextStyle(
        color: Color(0xFF5D16E8),
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
