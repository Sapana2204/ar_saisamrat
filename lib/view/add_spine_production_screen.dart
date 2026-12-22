
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';
import '../utils/widgets/common_app_bar.dart';

class AddSpineProductionScreen extends StatefulWidget {
  const AddSpineProductionScreen({super.key});

  @override
  State<AddSpineProductionScreen> createState() =>
      _AddSpineProductionScreenState();
}

class _AddSpineProductionScreenState
    extends State<AddSpineProductionScreen> {
  final _formKey = GlobalKey<FormState>();

  String castingType = 'Spine';
  String? machine;
  String? part;
  String? shift;
  String? operatorName;
  String? material;
  String? vendor;

  DateTime productionDate = DateTime.now();
  TimeOfDay? startTime;

  bool is24Hour = false;

  final TextEditingController targetController =
  TextEditingController();

  final TextEditingController remarksController =
  TextEditingController();

  final List<String> machines = [
    'SPINE-1',
    'SPINE-2',
    'SPINE-3',
  ];

  final List<String> parts = [
    'Spine',
    'Positive Spine',
    'Negative Spine',
  ];

  final List<String> shifts = [
    'Morning Shift',
    'Evening Shift',
    'Night Shift',
  ];

  final List<String> operators = [
    'Rahul Patil',
    'Amit Sharma',
    'Suresh Pawar',
  ];

  final List<String> materials = [
    'Lead Alloy',
    'Pure Lead',
    'Lead Antimony Alloy',
  ];

  final List<String> vendors = [
    'Vendor A',
    'Vendor B',
    'Vendor C',
  ];

  @override
  void dispose() {
    targetController.dispose();
    remarksController.dispose();
    super.dispose();
  }

  String get department => 'Spine Casting';

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.year}';
  }

  String formatTime(TimeOfDay? time) {
    if (time == null) return 'Select start time';

    final hour = time.hourOfPeriod == 0
        ? 12
        : time.hourOfPeriod;

    final minute = time.minute.toString().padLeft(2, '0');

    if (is24Hour) {
      return '${time.hour.toString().padLeft(2, '0')}:$minute';
    }

    return '${hour.toString().padLeft(2, '0')}:$minute '
        '${time.period == DayPeriod.am ? 'AM' : 'PM'}';
  }

  // SELECT PRODUCTION DATE
  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: productionDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primary,
              onPrimary: white,
              surface: white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() {
        productionDate = selected;
      });
    }
  }

  // SELECT START TIME
  Future<void> _selectTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: startTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: is24Hour,
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: primary,
                onPrimary: white,
                surface: white,
              ),
            ),
            child: child!,
          ),
        );
      },
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() {
        startTime = selected;
      });
    }
  }

  // SAVE PRODUCTION
  void _saveProduction() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (startTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select production start time'),
        ),
      );
      return;
    }

    final productionData = {
      'castingType': 'Spine',
      'department': 'Spine Casting',
      'machine': machine,
      'part': part,
      'productionDate': formatDate(productionDate),
      'shift': shift,
      'operator': operatorName,
      'startTime': formatTime(startTime),
      'material': material,
      'vendor': vendor,
      'targetQuantity': int.parse(targetController.text.trim()),
      'remarks': remarksController.text.trim(),
    };

    Navigator.pop(context, productionData);

    // RETURN DATA TO PREVIOUS SCREEN
    Navigator.pop(context, productionData);
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('Building Create Grid Production form');

    return Scaffold(
      backgroundColor: scaffoldBackground,
      resizeToAvoidBottomInset: true,

      appBar: CommonAppBar(
        title: 'Create Spine',
        showBackButton: true,
        onBackPressed: () => Navigator.pop(context),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle(
                      'Production Setup',
                      Icons.factory_outlined,
                    ),
                    const SizedBox(height: 16),

                    _castingTypeField(),
                    const SizedBox(height: 15),

                    _departmentField(),
                    const SizedBox(height: 15),

                    _dropdownField(
                      'Machine',
                      machine,
                      machines,
                          (value) => setState(() => machine = value),
                    ),
                    const SizedBox(height: 15),

                    _dropdownField(
                      'Part',
                      part,
                      parts,
                          (value) => setState(() => part = value),
                    ),

                    const SizedBox(height: 25),

                    _sectionTitle(
                      'Shift and Operator',
                      Icons.groups_outlined,
                    ),
                    const SizedBox(height: 16),

                    _dateField(),
                    const SizedBox(height: 15),

                    _dropdownField(
                      'Shift',
                      shift,
                      shifts,
                          (value) => setState(() => shift = value),
                    ),
                    const SizedBox(height: 15),

                    _dropdownField(
                      'Operator',
                      operatorName,
                      operators,
                          (value) => setState(() => operatorName = value),
                    ),
                    const SizedBox(height: 15),

                    _timeField(),

                    const SizedBox(height: 25),

                    _sectionTitle(
                      'Material and Target',
                      Icons.inventory_2_outlined,
                    ),
                    const SizedBox(height: 16),

                    _dropdownField(
                      'Material / Alloy',
                      material,
                      materials,
                          (value) => setState(() => material = value),
                    ),
                    const SizedBox(height: 15),

                    _dropdownField(
                      'Vendor',
                      vendor,
                      vendors,
                          (value) => setState(() => vendor = value),
                      required: false,
                    ),
                    const SizedBox(height: 15),

                    _textField(
                      'Target Quantity',
                      controller: targetController,
                      hint: 'Enter target quantity',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 15),

                    _textField(
                      'Remarks',
                      controller: remarksController,
                      hint: 'Enter remarks',
                      required: false,
                      maxLines: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Divider(height: 1, color: borderColor),

          Container(
            width: double.infinity,
            color: white,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _saveProduction,
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  // RESPONSIVE TWO COLUMN LAYOUT
  Widget _responsivePair(
      double width,
      Widget first,
      Widget second,
      ) {
    if (width < 560) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          first,
          const SizedBox(height: 14),
          second,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        const SizedBox(width: 18),
        Expanded(child: second),
      ],
    );
  }

  // SECTION TITLE
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: lightPrimary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: darkPrimary,
            size: 18,
          ),
        ),
        const SizedBox(width: 9),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
      ],
    );
  }

  // FIELD LABEL
  Widget _fieldLabel(
      String title, {
        bool required = true,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (required)
              TextSpan(
                text: ' *',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: const Color(0xFFDC2626),
                  fontWeight: FontWeight.w700,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // CASTING TYPE
  Widget _castingTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Casting Type'),
        Container(
          height: 42,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: lightPrimary.withOpacity(0.25),
            border: Border.all(color: primary),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: darkPrimary,
                size: 17,
              ),
              const SizedBox(width: 9),
              Text(
                'Spine',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _typeButton(String type) {
    final selected = castingType == type;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            castingType = type;
            machine = null;
            part = null;
          });
        },
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? primary : backgroundColor,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? primary : borderColor,
            ),
          ),
          child: Text(
            type,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected ? white : textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  // DEPARTMENT
  Widget _departmentField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Department'),
        Container(
          height: 42,
          width: double.infinity,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            department,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // DROPDOWN FIELD
  Widget _dropdownField(
      String title,
      String? value,
      List<String> items,
      ValueChanged<String?> onChanged, {
        bool required = true,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(title, required: required),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: textSecondary,
          ),
          hint: Text(
            'Select ${title.toLowerCase()}',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: textLight,
            ),
          ),
          decoration: _inputDecoration(),
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: textPrimary,
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: onChanged,
          validator: required
              ? (value) => value == null
              ? 'Please select $title'
              : null
              : null,
        ),
      ],
    );
  }

  // DATE FIELD
  Widget _dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Production Date'),
        InkWell(
          onTap: _selectDate,
          borderRadius: BorderRadius.circular(9),
          child: InputDecorator(
            decoration: _inputDecoration(
              suffixIcon: const Icon(
                Icons.calendar_month_outlined,
                size: 19,
                color: textPrimary,
              ),
            ),
            child: Text(
              formatDate(productionDate),
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // START TIME FIELD
  Widget _timeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _fieldLabel('Start Time'),
            ),
            _timeModeButton('12h', false),
            const SizedBox(width: 4),
            _timeModeButton('24h', true),
          ],
        ),
        InkWell(
          onTap: _selectTime,
          borderRadius: BorderRadius.circular(9),
          child: InputDecorator(
            decoration: _inputDecoration(
              suffixIcon: const Icon(
                Icons.access_time_rounded,
                size: 19,
                color: textPrimary,
              ),
            ),
            child: Text(
              formatTime(startTime),
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: startTime == null
                    ? textLight
                    : textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // TIME FORMAT BUTTON
  Widget _timeModeButton(String label, bool mode24) {
    final selected = is24Hour == mode24;

    return InkWell(
      onTap: () {
        setState(() {
          is24Hour = mode24;
        });
      },
      borderRadius: BorderRadius.circular(5),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 7,
          vertical: 3,
        ),
        decoration: BoxDecoration(
          color: selected ? darkPrimary : backgroundColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 9,
            color: selected ? white : textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // TEXT FIELD
  Widget _textField(
      String title, {
        required TextEditingController controller,
        required String hint,
        bool required = true,
        int maxLines = 1,
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(title, required: required),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: textPrimary,
          ),
          decoration: _inputDecoration(
            hint: hint,
            alignLabelWithHint: maxLines > 1,
          ),
          validator: required
              ? (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $title';
            }

            if (keyboardType == TextInputType.number &&
                int.tryParse(value.trim()) == null) {
              return 'Enter a valid quantity';
            }

            if (keyboardType == TextInputType.number &&
                int.parse(value.trim()) <= 0) {
              return 'Quantity must be greater than zero';
            }

            return null;
          }
              : null,
        ),
      ],
    );
  }

  // COMMON INPUT DECORATION
  InputDecoration _inputDecoration({
    String? hint,
    Widget? suffixIcon,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(
        fontSize: 12,
        color: textLight,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: backgroundColor,
      alignLabelWithHint: alignLabelWithHint,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 11,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: primary,
          width: 1.3,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: Color(0xFFDC2626),
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: Color(0xFFDC2626),
        ),
      ),
    );
  }
}
