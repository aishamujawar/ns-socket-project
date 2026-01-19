import 'package:flutter/material.dart';
import '../socket_service.dart';
import '../widgets/book_card.dart';
import '../theme.dart';
import '../widgets/suggestion_wheel_dialog.dart';

class ToReadPage extends StatefulWidget {
  const ToReadPage({super.key});

  @override
  State<ToReadPage> createState() => _ToReadPageState();
}

class _ToReadPageState extends State<ToReadPage> {
  List<List<String>> books = [];

  Future<void> loadBooks() async {
    final response = await SocketService.sendMessage("GET_BOOKS");
    books = response
        .split("\n")
        .map((e) => e.split("|"))
        .where((b) => b[3] == "TO_READ")
        .toList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  void showMarkReadSheet(List<String> book) {
    int selectedRating = 0;
    DateTime? startDate;
    DateTime? endDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets.add(
                    const EdgeInsets.all(20),
                  ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Mark as Read",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text("Rating",
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),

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
                          setSheetState(() {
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
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                        initialDate: DateTime.now(),
                      );
                      if (picked != null) {
                        setSheetState(() => startDate = picked);
                      }
                    },
                  ),

                  const SizedBox(height: 12),

                  _dateTile(
                    label: "End Date",
                    date: endDate,
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                        initialDate: DateTime.now(),
                      );
                      if (picked != null) {
                        setSheetState(() => endDate = picked);
                      }
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedRating == 0 ||
                              startDate == null ||
                              endDate == null
                          ? null
                          : () async {
                              await SocketService.sendMessage(
                                "MARK_READ|${book[0]}|$selectedRating|${startDate!.toIso8601String()}|${endDate!.toIso8601String()}",
                              );
                              Navigator.pop(context);
                              loadBooks();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.emerald,
                        foregroundColor: AppTheme.cream,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text("Confirm"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget _dateTile({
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
          border: Border.all(color: AppTheme.emerald.withOpacity(0.35)),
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

  @override
  Widget build(BuildContext context) {
    final bookTitles = books.map((b) => b[1]).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("To Read")),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.emerald,
        foregroundColor: AppTheme.cream,
        icon: const Icon(Icons.shuffle),
        label: const Text("Suggest"),
        onPressed: () {
          showDialog(
            context: context,
            barrierDismissible: true,
            builder: (_) => SuggestionWheelDialog(
              toReadBooks: bookTitles,
            ),
          );
        },
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: books.length,
        itemBuilder: (_, i) {
          final b = books[i];
          return BookCard(
            title: b[1],
            author: b[2],
            onMarkRead: () => showMarkReadSheet(b),
            onDelete: () async {
              await SocketService.sendMessage("DELETE|${b[0]}");
              loadBooks();
            },
          );
        },
      ),
    );
  }
}