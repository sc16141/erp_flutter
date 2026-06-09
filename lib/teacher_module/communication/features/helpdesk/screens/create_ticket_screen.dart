import 'package:edudibon_flutter_bloc/teacher_module/communication/features/helpdesk/screens/submission_success_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/screen_util_helper.dart';
import '../../../../../widgets/search_box_row.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  String? _selectedOption = 'Query';

  /// Controller for editable Request ID
  final TextEditingController _requestIdController =
  TextEditingController(text: "2025 2536 78");

  @override
  void dispose() {
    _requestIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(ScreenUtilHelper.scaleHeight(60)),
        child: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Colors.white,
          titleSpacing: 0,
          title: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.scaleWidth(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button + Logo
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        CupertinoIcons.back,
                        color: Colors.black87,
                        size: 24,
                      ),
                      onPressed: () => GoRouter.of(context).pop(),
                    ),
                    const SizedBox(width: 4),
                    Image.asset(
                      "assets/images/edudibon_logo.png",
                      height: ScreenUtilHelper.scaleHeight(28),
                    ),
                  ],
                ),
                // Bell icon
                const Icon(Icons.notifications_none,
                    color: Colors.black87, size: 26),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Reusable search box row
              const SearchBoxRow(),

              SizedBox(height: ScreenUtilHelper.scaleHeight(16)),

              // Ticket box
              Container(
                padding: EdgeInsets.all(ScreenUtilHelper.scaleWidth(16)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.silver, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Request ID row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Request ID",
                              style: TextStyle(
                                fontSize: ScreenUtilHelper.scaleText(14),
                                color: AppColors.stone,
                              ),
                            ),
                            // 🔹 Editable Request ID
                            SizedBox(
                              width: ScreenUtilHelper.scaleWidth(140),
                              child: TextField(
                                controller: _requestIdController,
                                decoration: const InputDecoration(
                                  isDense: true,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                style: TextStyle(
                                  fontSize: ScreenUtilHelper.scaleText(18),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "04/03/2025",
                          style: TextStyle(
                            fontSize: ScreenUtilHelper.scaleText(14),
                            color: AppColors.silver,
                          ),
                        ),
                      ],
                    ),

                    Divider(color: AppColors.silver, height: 32),

                    // Radio buttons
                    Row(
                      children: [
                        Row(
                          children: [
                            Radio<String>(
                              value: "Query",
                              groupValue: _selectedOption,
                              onChanged: (value) {
                                setState(() => _selectedOption = value);
                              },
                              activeColor: AppColors.primary,
                            ),
                            const Text("Query"),
                          ],
                        ),
                        const SizedBox(width: 24),
                        Row(
                          children: [
                            Radio<String>(
                              value: "Escalation",
                              groupValue: _selectedOption,
                              onChanged: (value) {
                                setState(() => _selectedOption = value);
                              },
                              activeColor: AppColors.primary,
                            ),
                            const Text("Escalation"),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenUtilHelper.scaleHeight(16)),

                    // Comment label
                    Text(
                      "Comment",
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.scaleText(16),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // 🔹 Comment box
                    TextField(
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText:
                        "I am facing some issues regarding xyz. I request you to please look into it and update me accordingly.",
                        hintStyle: TextStyle(
                          fontSize: ScreenUtilHelper.scaleText(12),
                          color: Colors.grey.shade500,
                        ),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                    ),

                    SizedBox(height: ScreenUtilHelper.scaleHeight(24)),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      height: ScreenUtilHelper.scaleHeight(48),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryMedium,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          String requestId = _requestIdController.text;
                          debugPrint("Submitted Request ID: $requestId");

                          // ✅ Confirmation Dialog
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              content: const Padding(
                                padding: EdgeInsets.only(top: 20.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Are you sure ?",
                                      style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 20.0),
                                  ],
                                ),
                              ),
                              actionsAlignment: MainAxisAlignment.center,
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(ctx).pop();
                                  },
                                  child: const Text("No"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    // Add your 'Yes' action here
                                    Navigator.of(ctx).pop();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.deepPurple,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  child: const Text("Yes"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Text(
                          "Submit",
                          style: TextStyle(
                            fontSize: ScreenUtilHelper.scaleText(16),
                            color: Colors.white,
                          ),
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
    );
  }
}
