import 'dart:ui';

import 'package:flutter/material.dart';

class CategoryProgress extends StatelessWidget {
  final String title;
  final double percentage;

  const CategoryProgress({
    super.key,
    required this.title,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Row(
          children: [

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Text(
              "${(percentage * 100).toInt()}%",
              style: const TextStyle(
                color: Color(0xff2E63E8),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: percentage,
            minHeight: 8,
            backgroundColor: const Color(0xffEDF2FA),
            valueColor: const AlwaysStoppedAnimation(
              Color(0xff2E63E8),
            ),
          ),
        ),
      ],
    );
  }
}