import 'package:flutter/material.dart';
import '../socket_service.dart';
import '../theme.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final titleController = TextEditingController();
  final authorController = TextEditingController();

  int selectedRating = 0;
  DateTime? startDate;
  DateTime? endDate;

  String shelf = "TO_READ";
  String output = "";

  Future<void> _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  Future<void> submitBook() async {
    try {
      if (titleController.text.isEmpty ||
          authorController.text.isEmpty) {
        setState(() => output = "Title and Author required");
        return;
      }

      String response;

      if (shelf == "TO_READ") {
        response = await SocketService.sendMessage(
          "ADD_TO_READ|${titleController.text}|${authorController.text}",
        );
      } else {
        if (selectedRating == 0 ||
            startDate == null ||
            endDate == null) {
          setState(() => output = "All fields required for Read");
          return;
        }

        response = await SocketService.sendMessage(
          "ADD_READ|${titleController.text}|${authorController.text}|$selectedRating|${startDate!.toIso8601String()}|${endDate!.toIso8601String()}",
        );
      }

      setState(() => output = response);
    } catch (e) {
      setState(() => output = "Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Book")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.emerald.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.emerald.withOpacity(0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _inputField("Title", titleController),
                const SizedBox(height: 14),
                _inputField("Author", authorController),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: shelf,
                  items: const [
                    DropdownMenuItem(value: "TO_READ", child: Text("To Read")),
                    DropdownMenuItem(value: "READ", child: Text("Read")),
                  ],
                  onChanged: (v) => setState(() => shelf = v!),
                  decoration: const InputDecoration(labelText: "Shelf"),
                ),

                if (shelf == "READ") ...[
                  const SizedBox(height: 24),

                  const Text(
                    "Rating",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: List.generate(5, (index) {
                      return IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(
                          Icons.star,
                          size: 32,
                          color: index < selectedRating
                              ? AppTheme.gold
                              : AppTheme.emerald.withOpacity(0.3),
                        ),
                        onPressed: () {
                          setState(() {
                            selectedRating = index + 1;
                          });
                        },
                      );
                    }),
                  ),

                  const SizedBox(height: 20),

                  _dateTile(
                    label: "Start Date",
                    date: startDate,
                    onTap: () => _pickDate(true),
                  ),

                  const SizedBox(height: 12),

                  _dateTile(
                    label: "End Date",
                    date: endDate,
                    onTap: () => _pickDate(false),
                  ),
                ],

                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitBook,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.emerald,
                      foregroundColor: AppTheme.cream,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text("Save Book"),
                  ),
                ),

                if (output.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    output,
                    style: const TextStyle(color: AppTheme.textDark),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _dateTile({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.emerald.withOpacity(0.35),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text(
              date == null
                  ? "Select"
                  : date.toLocal().toString().split(" ").first,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}