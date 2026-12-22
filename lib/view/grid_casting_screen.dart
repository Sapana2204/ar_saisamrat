import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_grid_production_screen.dart';
import '../utils/app_colors.dart';

class GridCastingScreen extends StatefulWidget {
  final String userName;
  final String userRole;
  final Function(int)? onNavigate;

  const GridCastingScreen({
    super.key,
    this.userName = 'Production Manager',
    this.userRole = 'Production Manager',
    this.onNavigate,
  });

  @override
  State<GridCastingScreen> createState() => _GridCastingScreenState();
}

class _GridCastingScreenState extends State<GridCastingScreen> {
  String selectedFilter = 'All';
  String searchQuery = '';

  final List<Map<String, dynamic>> batches = [
    {
      'id': 'GC-20261208-001',
      'status': 'Running',
      'machine': 'WRTZ-1',
      'product': 'GN-47I-22S-2.6T',
      'time': '09:00 PM - 06:00 AM',
      'target': 1000,
      'produced': 600,
      'qc': '',
    },
    {
      'id': 'GC-20261207-002',
      'status': 'Paused',
      'machine': 'WRTZ-2',
      'product': 'GN-47I-22S-2.6T',
      'time': '08:00 PM - 05:00 AM',
      'target': 1200,
      'produced': 450,
      'qc': '',
    },
    {
      'id': 'GC-20261205-001',
      'status': 'Completed',
      'machine': 'WRTZ-1',
      'product': 'GN-47I-22S-2.6T',
      'time': '10:00 PM - 06:00 AM',
      'target': 1000,
      'produced': 1000,
      'qc': 'QC: Approved',
    },
    {
      'id': 'GC-20261204-002',
      'status': 'Cancelled',
      'machine': 'WRTZ-3',
      'product': 'GN-47I-22S-2.6T',
      'time': '07:00 PM - 04:00 AM',
      'target': 800,
      'produced': 250,
      'qc': '',
    },
  ];

  final List<String> filters = [
    'All',
    'Running',
    'Paused',
    'Completed',
    'Cancelled',
  ];

  Color statusColor(String status) {
    switch (status) {
      case 'Running':
        return const Color(0xFF16A34A);
      case 'Paused':
        return const Color(0xFFE5A100);
      case 'Completed':
        return const Color(0xFF64748B);
      case 'Cancelled':
        return const Color(0xFFDC2626);
      default:
        return primary;
    }
  }

  IconData statusIcon(String status) {
    switch (status) {
      case 'Running':
        return Icons.play_circle_outline_rounded;
      case 'Paused':
        return Icons.pause_circle_outline_rounded;
      case 'Completed':
        return Icons.check_circle_outline_rounded;
      case 'Cancelled':
        return Icons.cancel_outlined;
      default:
        return Icons.dashboard_rounded;
    }
  }

  int countStatus(String status) {
    return batches.where((b) => b['status'] == status).length;
  }

  List<Map<String, dynamic>> get filteredBatches {
    return batches.where((batch) {
      final matchesStatus =
          selectedFilter == 'All' || batch['status'] == selectedFilter;

      final query = searchQuery.toLowerCase();

      final matchesSearch =
          batch['id'].toString().toLowerCase().contains(query) ||
              batch['machine'].toString().toLowerCase().contains(query) ||
              batch['product'].toString().toLowerCase().contains(query);

      return matchesStatus && matchesSearch;
    }).toList();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }


  Future<Map<String, dynamic>?> showAddProductionScreen(
      BuildContext context,
      ) {
    return Navigator.of(context, rootNavigator: true).push<Map<String, dynamic>>(
      MaterialPageRoute(
        fullscreenDialog: false,
        builder: (_) => const AddGridProductionScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 18, 15, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
// PAGE HEADER
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Grid Casting',
                          style: GoogleFonts.poppins(
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Negative & Positive Grids manufactured',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),


                  Container(
                    decoration: BoxDecoration(
                      gradient: primaryGradient,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: () async {
                        final result = await Navigator.push<Map<String, dynamic>>(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddGridProductionScreen(),
                          ),
                        );

                        if (!mounted) return;

                        if (result != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Production details saved successfully'),
                            ),
                          );

                          setState(() {
                            // Refresh production list here.
                          });
                        }
                      },
                      icon: const Icon(
                        Icons.add,
                        color: white,
                      ),
                      tooltip: 'Add Production',
                    ),
                  )


                ],
              ),

              const SizedBox(height: 20),

// SUMMARY HEADING
              Text(
                'Production Overview',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),

              const SizedBox(height: 12),

// FOUR STATUS SUMMARY CARDS
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2.25,
                ),
                itemBuilder: (context, index) {
                  final status = filters[index + 1];

                  return _summaryCard(
                    status,
                    countStatus(status),
                    statusColor(status),
                    statusIcon(status),
                  );
                },
              ),

              const SizedBox(height: 23),

// SEARCH AND FILTER HEADER
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Production Batches',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '${filteredBatches.length} records',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: textSecondary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

// SEARCH FIELD
              TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search batch, machine or product...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 11,
                    color: textLight,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: textSecondary,
                    size: 20,
                  ),
                  filled: true,
                  fillColor: white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: borderColor,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: borderColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: primary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 17),

// STATUS FILTER TITLE
              Row(
                children: [
                  const Icon(
                    Icons.filter_list_rounded,
                    color: primary,
                    size: 19,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Filter by Status',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 11),

// VISIBLE HORIZONTAL FILTERS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: filters.map((filter) {
                    final selected = selectedFilter == filter;

                    final count =
                        filter == 'All' ? batches.length : countStatus(filter);

                    final color =
                        filter == 'All' ? primary : statusColor(filter);

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected ? color : white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: selected ? color : borderColor,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (filter != 'All') ...[
                                Icon(
                                  statusIcon(filter),
                                  size: 14,
                                  color: selected ? white : color,
                                ),
                                const SizedBox(width: 5),
                              ],
                              Text(
                                filter,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: selected ? white : textPrimary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? white.withOpacity(.20)
                                      : color.withOpacity(.10),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Text(
                                  '$count',
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: selected ? white : color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

// KANBAN STYLE PRODUCTION CARDS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedFilter == 'All'
                        ? 'Production Board'
                        : '$selectedFilter Batches',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        selectedFilter = 'All';
                        searchQuery = '';
                      });
                    },
                    icon: const Icon(
                      Icons.refresh_rounded,
                      size: 15,
                    ),
                    label: Text(
                      'Reset',
                      style: GoogleFonts.poppins(fontSize: 10),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              if (filteredBatches.isEmpty)
                _emptyState()
              else
                ...filteredBatches.map(
                  (batch) => _productionCard(batch),
                ),
            ],
          ),
        ),
      ),
    );
  }

// SUMMARY CARD
  Widget _summaryCard(
    String title,
    int count,
    Color color,
    IconData icon,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.025),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: color,
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$count',
                    style: GoogleFonts.poppins(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// PRODUCTION KANBAN CARD
  Widget _productionCard(Map<String, dynamic> batch) {
    final status = batch['status'] as String;
    final color = statusColor(status);

    final int target = batch['target'];
    final int produced = batch['produced'];

    final double progress =
        target > 0 ? (produced / target).clamp(0.0, 1.0) : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.035),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
// COLOURED STATUS STRIP
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
// BATCH ID AND STATUS
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        batch['id'],
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(.10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            statusIcon(status),
                            size: 12,
                            color: color,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            status,
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 13),

// MACHINE AND PRODUCT TAGS
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    _tag(batch['machine'], primary),
                    _tag(batch['product'], darkPrimary),
                  ],
                ),

                const SizedBox(height: 13),

// PRODUCTION TIME
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 15,
                      color: textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        batch['time'],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

// TARGET AND PRODUCED
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Production Progress',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    Text(
                      '$produced / $target grids',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

// PROGRESS BAR
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: lightGrey,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      color,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(progress * 100).round()}% completed',
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),

                if (batch['qc'] != '') ...[
                  const SizedBox(height: 10),
                  _tag(batch['qc'], const Color(0xFF16A34A)),
                ],

                const SizedBox(height: 14),

// ACTION BUTTONS
                _buildActionButtons(batch),
              ],
            ),
          ),
        ],
      ),
    );
  }

// ACTION BUTTONS
  Widget _buildActionButtons(Map<String, dynamic> batch) {
    final status = batch['status'];

    if (status == 'Running') {
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: _primaryButton(
              'Enter Reading',
              Icons.edit_note_rounded,
              () => showMessage(
                'Reading screen will be connected to API.',
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _outlineButton(
              'Close Batch',
              () => showMessage(
                'Batch closing API integration pending.',
              ),
            ),
          ),
        ],
      );
    }

    if (status == 'Paused') {
      return _primaryButton(
        'Resume Production',
        Icons.play_arrow_rounded,
        () => showMessage(
          'Production resume API integration pending.',
        ),
      );
    }

    if (status == 'Completed') {
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: _primaryButton(
              'View Readings',
              Icons.visibility_outlined,
              () => showMessage(
                'Production readings will appear here.',
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _outlineButton(
              'QC Decision',
              () => showMessage(
                'QC decision screen will be connected to API.',
              ),
            ),
          ),
        ],
      );
    }

    return _outlineButton(
      'View Details',
      () => showMessage('Cancelled batch details.'),
    );
  }

  Widget _primaryButton(
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      height: 39,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  Widget _outlineButton(
    String label,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      height: 39,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: darkPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 7),
          side: const BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _tag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 9,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 42,
            color: textLight,
          ),
          const SizedBox(height: 12),
          Text(
            'No production batches found',
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Try changing the status filter or search.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }


}
