import 'package:flutter/material.dart';

class Portrait extends StatelessWidget {
  final String imagePath;
  final double size;

  const Portrait({
    super.key,
    required this.imagePath,
    this.size = 70,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: Image.asset(
        imagePath,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}
