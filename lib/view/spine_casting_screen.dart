
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';
import 'add_spine_production_screen.dart';

class SpineCastingScreen extends StatefulWidget {
  final String userName;
  final String userRole;
  final Function(int)? onNavigate;

  const SpineCastingScreen({
    super.key,
    this.userName = 'Production Manager',
    this.userRole = 'Production Manager',
    this.onNavigate,
  });

  @override
  State<SpineCastingScreen> createState() =>
      _SpineCastingScreenState();
}

class _SpineCastingScreenState
    extends State<SpineCastingScreen> {

  String selectedFilter = 'All';
  String searchQuery = '';

  final List<String> filters = [
    'All',
    'Running',
    'Paused',
    'Completed',
    'Cancelled',
  ];

  final List<Map<String, dynamic>> batches = [
    {
      'id': 'SC-20261208-001',
      'status': 'Running',
      'machine': 'SPINE-1',
      'product': 'SP-47-2.6T',
      'time': '09:00 PM - 06:00 AM',
      'target': 1000,
      'produced': 650,
    },
    {
      'id': 'SC-20261207-002',
      'status': 'Paused',
      'machine': 'SPINE-2',
      'product': 'SP-47-2.6T',
      'time': '08:00 PM - 05:00 AM',
      'target': 1200,
      'produced': 450,
    },
    {
      'id': 'SC-20261205-001',
      'status': 'Completed',
      'machine': 'SPINE-1',
      'product': 'SP-47-2.6T',
      'time': '10:00 PM - 06:00 AM',
      'target': 1000,
      'produced': 1000,
    },
  ];

  bool get isProductionManager =>
      widget.userRole.toLowerCase().contains('production');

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

  int countStatus(String status) {
    return batches
        .where((batch) => batch['status'] == status)
        .length;
  }

  List<Map<String, dynamic>> get filteredBatches {
    return batches.where((batch) {
      final matchesStatus =
          selectedFilter == 'All' ||
              batch['status'] == selectedFilter;

      final matchesSearch =
          batch['id'].toString().toLowerCase().contains(
            searchQuery.toLowerCase(),
          ) ||
              batch['product'].toString().toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ||
              batch['machine'].toString().toLowerCase().contains(
                searchQuery.toLowerCase(),
              );

      return matchesStatus && matchesSearch;
    }).toList();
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

              // HEADER

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Spine Casting',
                          style: GoogleFonts.poppins(
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        Text(
                          'Spine production and manufacturing',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (isProductionManager)
                    Container(
                      decoration: BoxDecoration(
                        gradient: primaryGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        onPressed: _addProduction,
                        icon: const Icon(
                          Icons.add,
                          color: white,
                        ),
                        tooltip: 'Add Production',
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 20),

              // STATUS SUMMARY

              Row(
                children: [
                  _summaryCard(
                    'Running',
                    countStatus('Running'),
                    const Color(0xFF16A34A),
                    Icons.play_circle_outline,
                  ),
                  const SizedBox(width: 7),
                  _summaryCard(
                    'Paused',
                    countStatus('Paused'),
                    const Color(0xFFE5A100),
                    Icons.pause_circle_outline,
                  ),
                  const SizedBox(width: 7),
                  _summaryCard(
                    'Completed',
                    countStatus('Completed'),
                    const Color(0xFF64748B),
                    Icons.check_circle_outline,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // SEARCH

              TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search spine production...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12,
                    color: textLight,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: textSecondary,
                  ),
                  filled: true,
                  fillColor: white,
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                    const BorderSide(color: borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                    const BorderSide(color: borderColor),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // FILTER HEADING

              Text(
                'Production Status',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),

              const SizedBox(height: 12),

              // FILTERS

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: filters.map((filter) {
                    final selected =
                        selectedFilter == filter;

                    final count = filter == 'All'
                        ? batches.length
                        : countStatus(filter);

                    return Padding(
                      padding:
                      const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                        borderRadius:
                        BorderRadius.circular(10),
                        child: AnimatedContainer(
                          duration:
                          const Duration(milliseconds: 200),
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected ? primary : white,
                            borderRadius:
                            BorderRadius.circular(10),
                            border: Border.all(
                              color:
                              selected ? primary : borderColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                filter,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? white
                                      : textSecondary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '$count',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? white
                                      : darkPrimary,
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

              // BATCH LIST HEADING

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedFilter == 'All'
                        ? 'Spine Production Batches'
                        : '$selectedFilter Batches',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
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
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 13,
        ),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              title,
              maxLines: 1,
              style: GoogleFonts.poppins(
                fontSize: 9,
                color: textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PRODUCTION CARD

  Widget _productionCard(Map<String, dynamic> batch) {
    final status = batch['status'] as String;
    final color = statusColor(status);

    final int target = batch['target'];
    final int produced = batch['produced'];

    final double progress = target > 0
        ? (produced / target).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(13),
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

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  batch['id'],
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
              ),
              _tag(status, color),
            ],
          ),

          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _tag(batch['machine'], primary),
              _tag(batch['product'], darkPrimary),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 15,
                color: textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                batch['time'],
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          Text(
            'Target: $target grids',
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: lightGrey,
              valueColor:
              AlwaysStoppedAnimation<Color>(primary),
            ),
          ),

          const SizedBox(height: 7),

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$produced / $target produced',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: textSecondary,
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          if (status == 'Running')
            _actionButton(
              'Enter Reading',
              Icons.edit_note,
              _enterReading,
            ),

          if (status == 'Paused')
            _actionButton(
              'Resume Production',
              Icons.play_arrow,
              _resumeProduction,
            ),

          if (status == 'Completed')
            _actionButton(
              'View Readings',
              Icons.visibility_outlined,
              _viewReadings,
              outlined: true,
            ),
        ],
      ),
    );
  }

  // TAG

  Widget _tag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  // ACTION BUTTON

  Widget _actionButton(
      String label,
      IconData icon,
      VoidCallback action, {
        bool outlined = false,
      }) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: outlined
          ? OutlinedButton.icon(
        onPressed: action,
        icon: Icon(icon, size: 17),
        label: Text(label),
      )
          : ElevatedButton.icon(
        onPressed: action,
        icon: Icon(icon, size: 17),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: white,
          elevation: 0,
        ),
      ),
    );
  }

  // EMPTY STATE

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
          const Icon(
            Icons.inventory_2_outlined,
            size: 40,
            color: textLight,
          ),
          const SizedBox(height: 10),
          Text(
            'No spine production batches found',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ACTION HANDLERS

  void _addProduction() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddSpineProductionScreen(),
      ),
    );

    if (result != null) {
      debugPrint('Spine Production Data: $result');

      // Refresh Spine production list here.
    }
  }

  void _enterReading() {
    _showMessage('Spine production reading screen coming soon');
  }

  void _resumeProduction() {
    _showMessage('Resume spine production coming soon');
  }

  void _viewReadings() {
    _showMessage('Spine production readings coming soon');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
