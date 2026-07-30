import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final double height;
  final Widget background;
  final String smallTitle;
  final String mainTitle;
  final String? subTitle;
  final Widget? trailingBottomWidget;
  final double borderRadius;

  const CustomHeader({
    super.key,
    required this.height,
    required this.background,
    required this.smallTitle,
    required this.mainTitle,
    this.subTitle,
    this.trailingBottomWidget,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(borderRadius),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            background,

            Positioned(
              top: 15,
              left: 10,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),

            Positioned(
              top: 22,
              right: 22,
              child: Container(
                width: 23,
                height: 23,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Positioned(
              left: 28,
              bottom: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    smallTitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    mainTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subTitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subTitle!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            if (trailingBottomWidget != null)
              Positioned(right: 22, bottom: 38, child: trailingBottomWidget!),
          ],
        ),
      ),
    );
  }
}
