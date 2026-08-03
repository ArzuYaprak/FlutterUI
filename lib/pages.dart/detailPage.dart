import 'package:flutter/material.dart';
import 'package:flutterui/constant/appConstant.dart';
import 'package:flutterui/models/chapterModel.dart';
import 'package:flutterui/models/exerciseModel.dart';
import 'package:flutterui/widgets/chapterCard.dart';
import 'package:flutterui/widgets/customHeader.dart';
import 'package:flutterui/widgets/scrollCard.dart';

class DetailPage extends StatelessWidget {
  final String unit;
  final String title;

  const DetailPage({super.key, required this.unit, required this.title});

  @override
  Widget build(BuildContext context) {
    List<Chaptermodel> chapters = [
      Chaptermodel(
        chapter: "Chapter 1",
        title: "Introduction",
        progress: "%100",
      ),
      Chaptermodel(chapter: "Chapter 2", title: "School", progress: "%67"),
      Chaptermodel(chapter: "Chapter 3", title: "Jobs", progress: "%34"),
      Chaptermodel(chapter: "Chapter 4", title: "Job", progress: "%55"),
      Chaptermodel(chapter: "Chapter 5", title: "University", progress: "%0"),
    ];

    final List<Exercisemodel> exercises = [
      Exercisemodel(
        title: "Grammar",
        icon: Icons.menu_book_outlined,
        color: const Color(AppConstant.deepPurple),
      ),
      Exercisemodel(
        title: "Listening",
        icon: Icons.volume_up_outlined,
        color: const Color(AppConstant.deepPink),
      ),
      Exercisemodel(
        title: "Writing",
        icon: Icons.edit_note_outlined,
        color: const Color(AppConstant.deepPurple),
      ),
      Exercisemodel(
        title: "Speaking",
        icon: Icons.mic_none,
        color: const Color(AppConstant.deepPink),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // Üst mor başlık alanı
            CustomHeader(
              height: 190,
              borderRadius: 65,
              smallTitle: AppConstant.smallTitle,
              mainTitle: unit,
              subTitle: title.toUpperCase(),
              background: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF5D16E8), Color(0xFF8B2CF5)],
                  ),
                ),
              ),
              trailingBottomWidget: Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white70, width: 1.5),
                ),
                child: const Text(
                  "67%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            //chapter listesi
            ChapterList(chapters: chapters),
            // Aşağıdaki içerik dikey kaydırılabilir
            scrollCard(chapters: chapters, unit: unit, exercises: exercises),
          ],
        ),
      ),
    );
  }
}
