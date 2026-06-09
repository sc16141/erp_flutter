import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Assuming this import is available for the SearchBoxRow widget.
import 'package:edudibon_flutter_bloc/widgets/search_box_row.dart';

class VisitorManagement extends StatefulWidget {
  const VisitorManagement({super.key});

  @override
  State<VisitorManagement> createState() => _VisitorManagementState();
}

class _VisitorManagementState extends State<VisitorManagement> {
  // Use a nullable String to handle the initial 'Select by' state
  String? _selectedOption;
  DateTime? _fromDate;
  DateTime? _toDate;

  // Asynchronous function to show the date picker and update the state
  Future<void> _selectDate(BuildContext context, {required bool isFromDate}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isFromDate) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            context.go('/admin'); // Navigates to the admin dashboard
          },
        ),
        title: const Text(
          'Visitors Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            SearchBoxRow(),
            const SizedBox(height: 24.0),

            // Visitors Management Title
            const Text(
              'Visitors Management',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16.0),

            // Select by dropdown
            // Refactored to use MenuAnchor for custom dropdown behavior
            MenuAnchor(
              builder: (BuildContext context, MenuController controller, Widget? child) {
                return GestureDetector(
                  onTap: () {
                    if (controller.isOpen) {
                      controller.close();
                    } else {
                      controller.open();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(color: Colors.grey),
                    ),
                    height: 48, // A common height for form fields
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _selectedOption ?? 'Select by',
                          style: TextStyle(
                            color: _selectedOption == null ? Colors.grey[700] : Colors.black,
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),
                );
              },
              menuChildren: <Widget>[
                for (String option in [
                  'Visitor ID',
                  'Name',
                  'Date',
                  'Mobile No',
                  'Meeting No',
                  'Remark'
                ])
                  MenuItemButton(
                    onPressed: () {
                      setState(() {
                        _selectedOption = option;
                      });
                    },
                    child: Text(option),
                  ),
              ],
            ),
            const SizedBox(height: 16.0),

            // Date range selection
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('From:'),
                      const SizedBox(height: 8.0),
                      GestureDetector(
                        onTap: () => _selectDate(context, isFromDate: true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 12.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month, color: Colors.grey),
                              const SizedBox(width: 8.0),
                              Text(
                                _fromDate != null
                                    ? '${_fromDate!.day}/${_fromDate!.month}/${_fromDate!.year}'
                                    : '22/03/2025',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('To:'),
                      const SizedBox(height: 8.0),
                      GestureDetector(
                        onTap: () => _selectDate(context, isFromDate: false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 12.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month, color: Colors.grey),
                              const SizedBox(width: 8.0),
                              Text(
                                _toDate != null
                                    ? '${_toDate!.day}/${_toDate!.month}/${_toDate!.year}'
                                    : '22/03/2025',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}