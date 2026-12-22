
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';
import '../utils/routes/routes_names.dart';
import '../utils/widgets/common_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const ProfileScreen({
    super.key,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: CommonAppBar(
        title: 'My Profile',
        subtitle: 'Manage your account and settings',
        onBackPressed: onBack,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  Container(
                    height: 78,
                    width: 78,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: primaryGradient,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      'SW',
                      style: GoogleFonts.poppins(
                        color: white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'Sarah Williams',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'MD-24850',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: successColor.withOpacity(0.09),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: successColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Identity Verified',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: successColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Account Section

            _sectionTitle('ACCOUNT'),

            _profileGroup([
              _profileTile(
                icon: Icons.person_outline_rounded,
                title: 'Personal Information',
                subtitle: 'Manage your personal details',
                onTap: () => _showMessage(context, 'Personal Information'),
              ),
              _profileTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Manage your notification settings',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.notificationsScreen,
                  );
                },
              ),
            ]),

            const SizedBox(height: 20),

            _sectionTitle('PREFERENCES'),

            _profileGroup([
              _profileTile(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: 'English',
                onTap: () => _showMessage(context, 'Language Preferences'),
              ),
            ]),

            const SizedBox(height: 20),

            _sectionTitle('HOSPITAL & PRIVACY'),

            _profileGroup([
              _profileTile(
                icon: Icons.local_hospital_outlined,
                title: 'Hospital Information',
                subtitle: 'View hospital details',
                onTap: () => _showMessage(context, 'Hospital Information'),
              ),
              _profileTile(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy & Linked Records',
                subtitle: 'Manage your privacy and linked records',
                onTap: () => _showMessage(context, 'Privacy & Linked Records'),
              ),
            ]),

            const SizedBox(height: 25),


            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RouteNames.login,
                        (route) => false,
                  );
                },
                icon: const Icon(Icons.logout_rounded),
                label: Text(
                  'Log Out',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: errorColor,
                  side: BorderSide(
                    color: errorColor.withOpacity(0.4),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            Text(
              'MediDesk Mobile · Version 1.0.0',
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: textLight,
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _profileGroup(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          for (int i = 0; i < tiles.length; i++) ...[
            tiles[i],
            if (i != tiles.length - 1)
              Divider(
                height: 1,
                thickness: 1,
                indent: 65,
                endIndent: 15,
                color: dividerColor,
              ),
          ],
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 3),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: textSecondary,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }

  Widget _profileTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 2,
      ),
      leading: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(
          icon,
          color: primary,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 10,
          color: textSecondary,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: textLight,
        size: 21,
      ),
    );
  }

  void _showMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title screen coming soon'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
