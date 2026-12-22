import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';
import '../utils/routes/routes_names.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
// =====================================
// BACKGROUND IMAGE
// =====================================

          Positioned.fill(
            child: Image.asset(
              "assets/images/opd_bg.png",
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        darkPrimary,
                        primary,
                        darkPrimary,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

// =====================================
// ORANGE DARK OVERLAY
// =====================================

          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    darkPrimary.withOpacity(0.30),
                    darkPrimary.withOpacity(0.78),
                    const Color(0xFF43200F).withOpacity(0.98),
                  ],
                ),
              ),
            ),
          ),

// =====================================
// SUBTLE ORANGE LIGHT EFFECT
// =====================================

          Positioned(
            top: -100,
            right: -90,
            child: Container(
              height: 260,
              width: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: lightPrimary.withOpacity(0.14),
              ),
            ),
          ),

          Positioned(
            bottom: 120,
            left: -130,
            child: Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primary.withOpacity(0.12),
              ),
            ),
          ),

// =====================================
// MAIN CONTENT
// =====================================

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  const Spacer(flex: 3),

// =====================================
// COMPANY LOGO
// =====================================

                  FadeInDown(
                    duration: const Duration(milliseconds: 700),
                    child: Container(
                      height: 100,
                      width: 100,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.18),
                            blurRadius: 25,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        "assets/images/logo.png",
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.factory_rounded,
                            color: darkPrimary,
                            size: 55,
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 23),

// =====================================
// APP NAME
// =====================================

                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Sai',
                            style: GoogleFonts.poppins(
                              fontSize: 38,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          TextSpan(
                            text: 'Samrat',
                            style: GoogleFonts.poppins(
                              fontSize: 38,
                              fontWeight: FontWeight.w700,
                              color: lightPrimary,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 10),

// =====================================
// SMALL DIVIDER
// =====================================

                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    child: Container(
                      height: 3,
                      width: 48,
                      decoration: BoxDecoration(
                        color: lightPrimary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

// =====================================
// MAIN HEADLINE
// =====================================

                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      "Plan smarter.\n"
                      "Produce faster.\n"
                      "Dispatch accurately.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.45,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

// =====================================
// DESCRIPTION
// =====================================

                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      "Complete Casting Production Management\n"
                      "Planning, Production, Ready Stock & Dispatch",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.88),
                        fontSize: 11,
                        height: 1.9,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

// =====================================
// FEATURE HIGHLIGHTS
// =====================================

                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 19,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.09),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.18),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildFeature(
                            Icons.inventory_2_rounded,
                            "Planning",
                          ),
                          _featureDivider(),
                          _buildFeature(
                            Icons.precision_manufacturing_rounded,
                            "Production",
                          ),
                          _featureDivider(),
                          _buildFeature(
                            Icons.local_shipping_rounded,
                            "Dispatch",
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

// =====================================
// GET STARTED BUTTON
// =====================================

                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: SizedBox(
                      width: double.infinity,
                      height: 57,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: buttonGradient,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: primary.withOpacity(0.35),
                              blurRadius: 18,
                              offset: const Offset(0, 7),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              RouteNames.login,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            foregroundColor: white,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Get Started",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

// =====================================
// FOOTER
// =====================================

                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: Text(
                      "SMARTER CASTING. BETTER PRODUCTION.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.60),
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

// =====================================
// FEATURE ITEM
// =====================================

  Widget _buildFeature(IconData icon, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: lightPrimary,
            size: 25,
          ),
          const SizedBox(height: 9),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

// =====================================
// FEATURE SEPARATOR
// =====================================

  Widget _featureDivider() {
    return Container(
      height: 35,
      width: 1,
      color: Colors.white.withOpacity(0.20),
    );
  }
}
