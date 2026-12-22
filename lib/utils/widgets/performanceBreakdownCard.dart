import 'package:flutter/cupertino.dart';

import '../app_colors.dart' as Colors;
import 'categoryProgressBar.dart';

class ProductBreakdownCard extends StatelessWidget {
  const ProductBreakdownCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          "PRODUCT CATEGORY BREAKDOWN",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xff6B7A90),
            letterSpacing: 1,
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.05),
                blurRadius: 12,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: const Column(
            children: [

              CategoryProgress(
                title: "Laptops & PC",
                percentage: 0.90,
              ),

              SizedBox(height: 22),

              CategoryProgress(
                title: "Accessories",
                percentage: 0.72,
              ),

              SizedBox(height: 22),

              CategoryProgress(
                title: "Printers",
                percentage: 0.55,
              ),

              SizedBox(height: 22),

              CategoryProgress(
                title: "Networking",
                percentage: 0.35,
              ),

              SizedBox(height: 22),

              CategoryProgress(
                title: "Software",
                percentage: 0.80,
              ),
            ],
          ),
        ),
      ],
    );
  }


}