import 'package:flutter/material.dart';
import 'package:flutterui/widgets/customHeader.dart';

class DetailPage extends StatelessWidget {
  final String unit;
  final String title;

  const DetailPage({super.key, required this.unit, required this.title});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chapters = [
      {"chapter": "Chapter 1", "title": "Introduction", "progress": "100%"},
      {"chapter": "Chapter 2", "title": "School", "progress": "67%"},
      {"chapter": "Chapter 3", "title": "Jobs", "progress": "34%"},
      {"chapter": "Chapter 4", "title": "Job interview", "progress": "55%"},
      {"chapter": "Chapter 5", "title": "University", "progress": "0%"},
    ];

    final List<Map<String, dynamic>> exercises = [
      {
        "title": "Grammar",
        "icon": Icons.menu_book_outlined,
        "color": const Color(0xFF5D16E8),
      },
      {
        "title": "Listening",
        "icon": Icons.volume_up_outlined,
        "color": const Color(0xFFC65AF5),
      },
      {
        "title": "Writing",
        "icon": Icons.edit_note_outlined,
        "color": const Color(0xFF5D16E8),
      },
      {
        "title": "Speaking",
        "icon": Icons.mic_none,
        "color": const Color(0xFFC65AF5),
      },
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
              smallTitle: "ENGLISH",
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

            // Aşağıdaki içerik dikey kaydırılabilir
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 18, bottom: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Chapter listesi
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Column(
                        children: chapters.map((chapter) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 5),
                            padding: const EdgeInsets.symmetric(
                              vertical: 11,
                              horizontal: 5,
                            ),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Color(0xFFE0DCE4)),
                              ),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 75,
                                  child: Text(
                                    chapter["chapter"]!,
                                    style: const TextStyle(
                                      color: Color(0xFF333333),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    chapter["title"]!,
                                    style: const TextStyle(
                                      color: Color(0xFF88828C),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Text(
                                  chapter["progress"]!,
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
                    ),

                    const SizedBox(height: 18),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Text(
                        "General Exercises $unit",
                        style: const TextStyle(
                          color: Color(0xFF5D16E8),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Yatay scroll alanı
                    SizedBox(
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
                            padding: const EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              color: exercise["color"] as Color,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  exercise["icon"] as IconData,
                                  color: Colors.white,
                                  size: 36,
                                ),
                                Text(
                                  exercise["title"] as String,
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
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
