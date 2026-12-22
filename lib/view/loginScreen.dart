import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/app_colors.dart';
import '../utils/routes/routes_names.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;
  bool remember = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _forgotPassword() async {
    final uri = Uri.parse(
      'https://saipl.flowups.in/forgot-password',
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
// Orange header background
          Container(
            height: screenHeight * 0.57,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: primaryGradient,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [

// =====================================
// BRANDING SECTION
// =====================================

                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 25, 26, 30),
                        child: Column(
                          children: [
                            // Logo container
                            Container(
                              height: 78,
                              width: 78,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.12),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.factory_rounded,
                                    color: Color(0xFFD96A2B),
                                    size: 42,
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 13),

                            // // Company name
                            // Text(
                            //   'SaiSamrat',
                            //   style: GoogleFonts.poppins(
                            //     fontSize: 25,
                            //     fontWeight: FontWeight.w700,
                            //     color: Colors.white,
                            //     letterSpacing: 0.6,
                            //   ),
                            // ),
                            //
                            const SizedBox(height: 23),

                            // Main headline
                            Text.rich(
                              TextSpan(
                                children: [
                                  const TextSpan(text: 'Plan smarter.\n'),
                                  const TextSpan(text: 'Produce faster.\n'),
                                  TextSpan(
                                    text: 'Dispatch accurately.',
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFFFFE4CE),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 13),

                            Text(
                              'Track product-wise quantities, planning, '
                                  'production, ready stock, and dispatch '
                                  'flow in real time.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                height: 1.8,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),


// =====================================
// LOGIN CARD
// =====================================

                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(
                          25,
                          30,
                          25,
                          25,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back',
                              style: GoogleFonts.poppins(
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                color: textPrimary,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              'Please enter your credentials to access '
                              'your workspace.',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                height: 1.6,
                                color: textSecondary,
                              ),
                            ),

                            const SizedBox(height: 27),

// Username
                            _buildLabel('Username'),

                            const SizedBox(height: 9),

                            TextField(
                              controller: usernameController,
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.next,
                              decoration: _inputDecoration(
                                hint: 'Enter your username',
                                icon: Icons.person_outline_rounded,
                              ),
                            ),

                            const SizedBox(height: 21),

// Password + Forgot password
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildLabel('Password'),
                                TextButton(
                                  onPressed: _forgotPassword,
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    'Forgot password?',
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: primary600,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 9),

                            TextField(
                              controller: passwordController,
                              obscureText: obscure,
                              textInputAction: TextInputAction.done,
                              decoration: _inputDecoration(
                                hint: 'Enter your password',
                                icon: Icons.lock_outline_rounded,
                              ).copyWith(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      obscure = !obscure;
                                    });
                                  },
                                  icon: Icon(
                                    obscure
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: textSecondary,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

// Remember me
                            Row(
                              children: [
                                SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: Checkbox(
                                    value: remember,
                                    activeColor: primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        remember = value ?? false;
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Text(
                                  'Remember me',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: textSecondary,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 27),

// Sign In Button
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: buttonGradient,
                                  borderRadius: BorderRadius.circular(13),
                                  boxShadow: [
                                    BoxShadow(
                                      color: shadowPrimary,
                                      blurRadius: 14,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      RouteNames.home,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: Colors.white,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Sign In',
                                        style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 25),

// Contact administrator
                            Center(
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                children: [
                                  Text(
                                    "Don't have an account? ",
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      color: textSecondary,
                                    ),
                                  ),
                                  Text(
                                    'Contact administrator',
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: primary600,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 23),

                            const Divider(
                              color: dividerColor,
                              height: 1,
                            ),

                            const SizedBox(height: 17),

// Footer
                            Center(
                              child: Text(
                                '© 2026 FlowupS CallDesk. All rights reserved.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: textLight,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

// =====================================
// LABEL
// =====================================

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
    );
  }

// =====================================
// INPUT DECORATION
// =====================================

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(
        fontSize: 12,
        color: textLight,
      ),
      prefixIcon: Icon(
        icon,
        color: primary500,
        size: 20,
      ),
      filled: true,
      fillColor: surfaceSoft,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: inputBorderColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: focusedBorderColor,
          width: 1.5,
        ),
      ),
    );
  }
}
