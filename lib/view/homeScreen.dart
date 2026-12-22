
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_project/view/spine_casting_screen.dart';

import '../utils/app_colors.dart';
import 'grid_casting_screen.dart';
import 'inspection_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userRole;

  const HomeScreen({
    super.key,
    this.userName = 'Production Manager',
    this.userRole = 'Production Manager',
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  bool get isProductionManager =>
      widget.userRole.toLowerCase().contains('production');

  List<String> get navigationLabels => [
    'Dashboard',
    'Grid Casting',
    'Spine Casting',
    // 'Tasks',
  ];

  List<IconData> get navigationIcons => [
    Icons.dashboard_rounded,
    Icons.fact_check_outlined,
    Icons.grid_view_rounded,
    // Icons.task_alt_rounded,
  ];

  void changePage(int index) {
    // Both roles can access the dashboard.
    // Configure these permissions according to your web app.
    if (index == 1 && !isProductionManager) {
      // QC Inspector can access Inspection.
    }

    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const InspectionScreen(),
      GridCastingScreen(
        userName: widget.userName,
        userRole: widget.userRole,
        onNavigate: changePage,
      ),

      SpineCastingScreen(
        userName: widget.userName,
        userRole: widget.userRole,
        onNavigate: changePage,
      ),
      // const ModulePlaceholder(
      //   title: 'Tasks',
      //   subtitle: 'Manage assigned production tasks',
      //   icon: Icons.task_alt_rounded,
      // ),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: white,
      elevation: 0,
      toolbarHeight: 65,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        children: [
          // SaiSamrat branding
          Container(
            height: 39,
            width: 39,
            decoration: BoxDecoration(
              color: lightPrimary,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.factory_rounded,
              color: darkPrimary,
              size: 23,
            ),
          ),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SAI SAMRAT',
                style: GoogleFonts.poppins(
                  color: textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: .3,
                ),
              ),
              Text(
                'MANUFACTURING',
                style: GoogleFonts.poppins(
                  color: textSecondary,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          const Spacer(),

          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications will appear here'),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: textPrimary,
            ),
          ),

          const SizedBox(width: 4),

          Container(
            height: 36,
            width: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: lightPrimary,
              shape: BoxShape.circle,
            ),
            child: Text(
              widget.userName.isNotEmpty
                  ? widget.userName.substring(0, 1).toUpperCase()
                  : 'U',
              style: GoogleFonts.poppins(
                color: darkPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 12),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: borderColor,
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 5, 12, 10),
        padding: const EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: List.generate(
            navigationLabels.length,
                (index) {
              final selected = selectedIndex == index;

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(13),
                  onTap: () => changePage(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      vertical: 9,
                      horizontal: 2,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? lightPrimary : Colors.transparent,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          navigationIcons[index],
                          size: 21,
                          color: selected
                              ? darkPrimary
                              : textSecondary,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          navigationLabels[index],
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: selected
                                ? darkPrimary
                                : textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// Temporary screens until your API-connected module screens are added.
class ModulePlaceholder extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const ModulePlaceholder({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 55, color: primary),
          const SizedBox(height: 15),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
