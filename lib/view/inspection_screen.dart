
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';

class InspectionScreen extends StatefulWidget {
  const InspectionScreen({super.key});

  @override
  State<InspectionScreen> createState() =>
      _InspectionScreenState();
}

class _InspectionScreenState extends State<InspectionScreen> {
  DateTime selectedDate = DateTime(2026, 12, 22);

  String? selectedShift;
  String? selectedDepartment;
  String? selectedMachine;

  bool showBatches = false;

  final List<String> shifts = [
    'Day Shift',
    'Night Shift',
  ];

  final List<String> departments = [
    'Grid Casting',
    'Assembly',
    'Quality Control',
  ];

  final List<String> machines = [
    'WRTZ-1',
    'WRTZ-2',
    'WRTZ-3',
  ];

  final List<Map<String, dynamic>> batches = [
    {
      'id': 'GC-20261208-001',
      'machine': 'WRTZ-1',
      'department': 'Grid Casting',
      'shift': 'Night Shift',
      'status': 'Running',
      'product': 'GN-47I-22S-2.6T',
      'target': 1000,
      'produced': 600,
    },
    {
      'id': 'GC-20261207-002',
      'machine': 'WRTZ-2',
      'department': 'Grid Casting',
      'shift': 'Night Shift',
      'status': 'Paused',
      'product': 'GN-47I-22S-2.6T',
      'target': 1200,
      'produced': 450,
    },
  ];

  String get formattedDate =>
      '${selectedDate.day.toString().padLeft(2, '0')}-'
          '${selectedDate.month.toString().padLeft(2, '0')}-'
          '${selectedDate.year}';

  Color getStatusColor(String status) {
    switch (status) {
      case 'Running':
        return const Color(0xFF16A34A);
      case 'Paused':
        return const Color(0xFFE5A100);
      default:
        return textSecondary;
    }
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
        showBatches = false;
      });
    }
  }

  void refreshBatches() {
    if (selectedShift == null ||
        selectedDepartment == null ||
        selectedMachine == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select all required filters'),
        ),
      );
      return;
    }

    setState(() {
      showBatches = true;
    });
  }

  List<Map<String, dynamic>> get filteredBatches {
    return batches.where((batch) {
      return batch['shift'] == selectedShift &&
          batch['department'] == selectedDepartment &&
          batch['machine'] == selectedMachine;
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

              // PAGE HEADER

              Text(
                'Inspection',
                style: GoogleFonts.poppins(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                'Find active production batches by date, shift, '
                    'department and machine.',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: textSecondary,
                ),
              ),

              const SizedBox(height: 20),

              // FILTER CONTAINER

              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // PRODUCTION DATE

                    _fieldLabel('Production Date'),

                    const SizedBox(height: 7),

                    InkWell(
                      onTap: pickDate,
                      borderRadius: BorderRadius.circular(9),
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: borderColor),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                formattedDate,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: textPrimary,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                              size: 19,
                              color: textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // SHIFT

                    _fieldLabel('Shift'),

                    const SizedBox(height: 7),

                    _dropdownField(
                      value: selectedShift,
                      items: shifts,
                      hint: 'Select Shift',
                      onChanged: (value) {
                        setState(() {
                          selectedShift = value;
                          showBatches = false;
                        });
                      },
                    ),

                    const SizedBox(height: 15),

                    // DEPARTMENT

                    _fieldLabel('Department'),

                    const SizedBox(height: 7),

                    _dropdownField(
                      value: selectedDepartment,
                      items: departments,
                      hint: 'Select Department',
                      onChanged: (value) {
                        setState(() {
                          selectedDepartment = value;
                          showBatches = false;
                        });
                      },
                    ),

                    const SizedBox(height: 15),

                    // MACHINE

                    _fieldLabel('Machine'),

                    const SizedBox(height: 7),

                    _dropdownField(
                      value: selectedMachine,
                      items: machines,
                      hint: 'Select Machine',
                      onChanged: (value) {
                        setState(() {
                          selectedMachine = value;
                          showBatches = false;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // REFRESH BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: 43,
                      child: ElevatedButton.icon(
                        onPressed: refreshBatches,
                        icon: const Icon(
                          Icons.refresh_rounded,
                          size: 18,
                        ),
                        label: Text(
                          'Refresh Batches',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // INFORMATION MESSAGE

                    Divider(color: borderColor),

                    const SizedBox(height: 5),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 15,
                          color: textSecondary,
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            "Production date is the shift's start date. "
                                "Running and paused batches are shown.",
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // EMPTY STATE

              if (!showBatches)
                _emptyState(),

              // PRODUCTION BATCHES

              if (showBatches) ...[

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Production Batches',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    Text(
                      '${filteredBatches.length} found',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (filteredBatches.isEmpty)
                  _noBatchesFound()
                else
                  ...filteredBatches.map(
                        (batch) => _batchCard(batch),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // FIELD LABEL

  Widget _fieldLabel(String label) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textSecondary,
            ),
          ),
          TextSpan(
            text: ' *',
            style: GoogleFonts.poppins(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // DROPDOWN

  Widget _dropdownField({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textLight,
            ),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: textSecondary,
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: textPrimary,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // EMPTY STATE

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 35,
        horizontal: 15,
      ),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        children: [

          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: lightPrimary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.assignment_outlined,
              color: darkPrimary,
              size: 23,
            ),
          ),

          const SizedBox(height: 13),

          Text(
            'Find your production batch',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            'Select Date, Shift, Department and Machine '
                'to find production batches.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: textSecondary,
            ),
          ),

          const SizedBox(height: 18),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              _stepItem('1', 'Date'),
              _stepItem('2', 'Shift'),
              _stepItem('3', 'Department'),
              _stepItem('4', 'Machine'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepItem(String number, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 21,
          width: 21,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: white,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            number,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: textSecondary,
            ),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: textSecondary,
          ),
        ),
      ],
    );
  }

  // NO BATCHES

  Widget _noBatchesFound() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.inventory_2_outlined,
            size: 40,
            color: textSecondary,
          ),
          const SizedBox(height: 10),
          Text(
            'No active batches found',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // BATCH CARD

  Widget _batchCard(Map<String, dynamic> batch) {
    final color = getStatusColor(batch['status']);

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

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
              _statusTag(batch['status'], color),
            ],
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 7,
            children: [
              _statusTag(batch['machine'], primary),
              _statusTag(batch['product'], darkPrimary),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            'Target: ${batch['target']} grids',
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: textSecondary,
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Opening inspection for ${batch['id']}',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Start Inspection',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.09),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
