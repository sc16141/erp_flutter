import 'package:flutter/material.dart';

class ExamTimetableUi extends StatefulWidget {
  const ExamTimetableUi({super.key});

  @override
  State<ExamTimetableUi> createState() => _ExamTimetableUiState();
}

class _ExamTimetableUiState extends State<ExamTimetableUi> {
  String? _selectedClass;
  String? _selectedTerm;

  bool get _showTimetable => _selectedClass != null && _selectedTerm != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Top Dropdowns
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      _buildDropdown(
                        'Class X',
                        ['Class X', 'Class XI', 'Class XII'],
                        _selectedClass,
                            (newValue) {
                          setState(() {
                            _selectedClass = newValue;
                          });
                        },
                      ),
                      const SizedBox(width: 16),
                      _buildDropdown(
                        '1st Term',
                        ['1st Term', '2nd Term'],
                        _selectedTerm,
                            (newValue) {
                          setState(() {
                            _selectedTerm = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Timetable and Download button, only visible when selections are made
                if (_showTimetable) ...[
                  // Timetable Container
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white, // Changed background color to white
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // Title
                        Text(
                          '1st Term Exam Timetable',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1A237E), // Dark blue
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Date Range
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Exam Date ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF757575), // Grey text
                              ),
                            ),
                            Text(
                              '1-Jan-2025 ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const Text(
                              'To ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF757575), // Grey text
                              ),
                            ),
                            Text(
                              '8-Jan-2025',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Timetable Grid
                        _buildTimetableGrid(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Download Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A237E), // Dark blue
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'Download',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
      String hint,
      List<String> items,
      String? value,
      Function(String?) onChanged,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF1A237E)), // Dark blue border
          borderRadius: BorderRadius.circular(8),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            hint: Text(
              hint,
              style: const TextStyle(
                color: Color(0xFF1A237E),
                fontSize: 16,
              ),
            ),
            value: value,
            icon: const Icon(
              Icons.arrow_drop_down,
              color: Color(0xFF1A237E), // Dark blue icon
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1A237E),
            ),
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Widget _buildTimetableGrid() {
    final List<String> headers = ['Date', 'Time', 'Subject', 'Room'];
    final List<List<String>> data = [
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
      ['1 Jan 2025', '8:00 AM to\n9:00 AM', 'Math', 'Room No 1'],
    ];

    return Column(
      children: [
        // Header Row
        Row(
          children: headers.map((header) => _buildGridHeader(header)).toList(),
        ),
        // Data Rows
        ...data.map((row) => _buildGridRow(row)).toList(),
      ],
    );
  }

  Widget _buildGridHeader(String text) {
    return Expanded(
      child: Container(
        height: 60, // Fixed height for consistent sizing
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          color: Color(0xFFDCDAF4),
          border: Border(
            top: BorderSide(color: Colors.white, width: 1),
            left: BorderSide(color: Colors.white, width: 1),
            right: BorderSide(color: Colors.white, width: 1),
            bottom: BorderSide(color: Colors.white, width: 1),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Color(0xFF1A237E), // Dark blue
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGridRow(List<String> rowData) {
    return Row(
      children: rowData.map((data) => _buildGridCell(data)).toList(),
    );
  }

  Widget _buildGridCell(String text) {
    return Expanded(
      child: Container(
        height: 60, // Fixed height for consistent sizing
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE0E0E0), width: 1), // Light grey border
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10),
          ),
        ),
      ),
    );
  }
}
