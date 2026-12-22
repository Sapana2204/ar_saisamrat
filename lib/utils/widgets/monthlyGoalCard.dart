import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MonthlyGoalCard extends StatelessWidget {
  const MonthlyGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [

          SizedBox(
            height: 170,
            width: 170,
            child: Stack(
              alignment: Alignment.center,
              children: [

                SizedBox(
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    value: .75,
                    strokeWidth: 12,
                    backgroundColor: Color(0xffE7EEFF),
                    color: Color(0xff2E63E8),
                  ),
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [

                    Text(
                      "75%",
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1B2430),
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      "MONTHLY GOAL",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                        letterSpacing: .6,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            "Excellent Progress!",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Color(0xff1B2430),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "You are ahead of last month by 12%",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}