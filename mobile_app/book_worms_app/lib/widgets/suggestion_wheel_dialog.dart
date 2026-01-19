import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';

class SuggestionWheelDialog extends StatefulWidget {
  final List<String> toReadBooks;

  const SuggestionWheelDialog({
    super.key,
    required this.toReadBooks,
  });

  @override
  State<SuggestionWheelDialog> createState() =>
      _SuggestionWheelDialogState();
}

class _SuggestionWheelDialogState extends State<SuggestionWheelDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController wheelController;

  double _targetRotation = 0.0;
  String? selectedBook;
  bool showResult = false;

  @override
  void initState() {
    super.initState();
    wheelController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void dispose() {
    wheelController.dispose();
    super.dispose();
  }

  Future<void> spinWheel() async {
    if (widget.toReadBooks.isEmpty) {
      setState(() {
        selectedBook = "No books available";
        showResult = true;
      });
      return;
    }

    if (widget.toReadBooks.length == 1) {
      setState(() {
        selectedBook = widget.toReadBooks.first;
        showResult = true;
      });
      return;
    }

    final random = Random();

    wheelController.reset();
    showResult = false;
    selectedBook = null;
    setState(() {});

    final totalBooks = widget.toReadBooks.length;
    final sliceAngle = 2 * pi / totalBooks;

    final fullSpins = random.nextInt(4) + 4;
    final randomSlice = random.nextInt(totalBooks);

    _targetRotation =
        (fullSpins * 2 * pi) + (randomSlice * sliceAngle);

    await wheelController.animateTo(
      1.0,
      curve: Curves.easeOutCubic,
    );

    final normalizedAngle =
        (_targetRotation + pi / 2) % (2 * pi);

    final landedIndex =
        (totalBooks -
                (normalizedAngle / sliceAngle).floor() -
                1) %
            totalBooks;

    setState(() {
      selectedBook = widget.toReadBooks[landedIndex];
      showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Suggested Read",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: 260,
              height: 260,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  AnimatedBuilder(
                    animation: wheelController,
                    builder: (_, __) {
                      return Transform.rotate(
                        angle:
                            wheelController.value * _targetRotation,
                        child: SizedBox(
                          width: 240,
                          height: 240,
                          child: CustomPaint(
                            painter:
                                _WheelPainter(widget.toReadBooks),
                          ),
                        ),
                      );
                    },
                  ),

                  Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.gold,
                    ),
                  ),

                  const Positioned(
                    top: -18,
                    child: Icon(
                      Icons.arrow_drop_down,
                      size: 42,
                      color: AppTheme.gold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: spinWheel,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.emerald,
                  foregroundColor: AppTheme.cream,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text("Spin Wheel"),
              ),
            ),

            const SizedBox(height: 20),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: showResult && selectedBook != null
                  ? Container(
                      key: ValueKey(selectedBook),
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.emerald.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppTheme.emerald.withOpacity(0.35),
                        ),
                      ),
                      child: Text(
                        selectedBook!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textDark,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  final List<String> books;

  _WheelPainter(this.books);

  final List<Color> colors = const [
    AppTheme.emerald,
    AppTheme.cream,
    Color(0xFF6B7F6A),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final sliceAngle = 2 * pi / books.length;

    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < books.length; i++) {
      final bgColor = colors[i % colors.length];
      paint.color = bgColor;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * sliceAngle,
        sliceAngle,
        true,
        paint,
      );

      final textColor =
          bgColor.computeLuminance() < 0.4
              ? Colors.white
              : AppTheme.textDark;

      final textPainter = TextPainter(
        text: TextSpan(
          text: books[i],
          style: TextStyle(fontSize: 11, color: textColor),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 2,
        ellipsis: "...",
      )..layout(maxWidth: radius * 0.75);

      final angle = i * sliceAngle + sliceAngle / 2;
      final offset = Offset(
        center.dx + cos(angle) * radius * 0.6,
        center.dy + sin(angle) * radius * 0.6,
      );

      canvas.save();
      canvas.translate(offset.dx, offset.dy);
      canvas.rotate(angle);
      textPainter.paint(
        canvas,
        Offset(
          -textPainter.width / 2,
          -textPainter.height / 2,
        ),
      );
      canvas.restore();
    }

    final borderPaint = Paint()
      ..color = AppTheme.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, borderPaint);
  }

  @override
  bool shouldRepaint(_) => true;
}