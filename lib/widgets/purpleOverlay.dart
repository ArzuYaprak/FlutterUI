import 'package:flutter/material.dart';

class PurpleOverlay extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const PurpleOverlay({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.deepPurple.withValues(alpha: 0.45),
        borderRadius: borderRadius,
      ),
    );
  }
}
