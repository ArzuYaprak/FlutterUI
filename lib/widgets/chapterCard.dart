import 'package:flutter/material.dart';
import 'package:flutterui/models/chapterModel.dart';

class ChapterList extends StatelessWidget {
  final List<Chaptermodel> chapters;

  const ChapterList({super.key, required this.chapters});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: chapters.map((chapter) {
          return Container(
            margin: const EdgeInsets.only(bottom: 5),
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 5),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE0DCE4))),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 75,
                  child: Text(
                    chapter.chapter,
                    style: const TextStyle(
                      color: Color(0xFF333333),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    chapter.title,
                    style: const TextStyle(
                      color: Color(0xFF88828C),
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  chapter.progress,
                  style: const TextStyle(
                    color: Color(0xFF555057),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
