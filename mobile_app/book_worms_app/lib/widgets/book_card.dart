import 'package:flutter/material.dart';
import '../theme.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String author;
  final String? rating;
  final String? startDate;
  final String? endDate;
  final VoidCallback? onDelete;
  final VoidCallback? onMarkRead;

  const BookCard({
    super.key,
    required this.title,
    required this.author,
    this.rating,
    this.startDate,
    this.endDate,
    this.onDelete,
    this.onMarkRead,
  });

  @override
  Widget build(BuildContext context) {
    final int parsedRating =
        rating != null ? int.tryParse(rating!) ?? 0 : 0;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.emerald.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.emerald.withOpacity(0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            "by $author",
            style: const TextStyle(color: AppTheme.textDark),
          ),

          // ⭐ Rating
          if (parsedRating > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  Icons.star,
                  size: 20,
                  color: index < parsedRating
                      ? AppTheme.gold
                      : AppTheme.emerald.withOpacity(0.25),
                );
              }),
            ),
          ],

          if (startDate != null) ...[
            const SizedBox(height: 6),
            Text("Started: $startDate"),
          ],
          if (endDate != null)
            Text("Finished: $endDate"),

          const SizedBox(height: 8), // 👈 tighter, intentional

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (onMarkRead != null)
                InkWell(
                  onTap: onMarkRead,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.check_circle,
                          color: AppTheme.emerald,
                          size: 22,
                        ),
                        SizedBox(width: 6),
                        Text(
                          "Mark as read",
                          style: TextStyle(
                            color: AppTheme.emerald,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (onDelete != null) ...[
                const SizedBox(width: 12),

                // 🗑️ Compact delete (no extra vertical padding)
                InkWell(
                  onTap: onDelete,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      Icons.delete,
                      size: 22,
                      color: AppTheme.emerald.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}