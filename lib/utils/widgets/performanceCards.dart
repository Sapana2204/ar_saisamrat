import 'package:flutter/cupertino.dart';
import 'package:my_new_project/utils/widgets/performanceItems.dart';

class PerformanceCards extends StatelessWidget {
  const PerformanceCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [

        Expanded(
          child: PerformanceItem(
            title: "TARGET",
            amount: "\$80k",
            color: Color(0xff1B2430),
          ),
        ),

        SizedBox(width: 12),

        Expanded(
          child: PerformanceItem(
            title: "ACHIEVED",
            amount: "\$60k",
            color: Color(0xff10B981),
          ),
        ),

        SizedBox(width: 12),

        Expanded(
          child: PerformanceItem(
            title: "PENDING",
            amount: "\$20k",
            color: Color(0xffEF4444),
          ),
        ),
      ],
    );
  }


}