import 'package:flutter/material.dart';
import '../theme.dart';

class HomePage extends StatefulWidget {
  final Function(int) onNavigate;

  const HomePage({
    super.key,
    required this.onNavigate,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "BookWorms",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              "A quiet place to track reading",
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 28),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _featureCard(
                  "To Read",
                  Icons.bookmark,
                  () => widget.onNavigate(1),
                ),
                _featureCard(
                  "Read",
                  Icons.menu_book,
                  () => widget.onNavigate(2),
                ),
                _featureCard(
                  "Add Book",
                  Icons.add,
                  () => widget.onNavigate(3),
                ),
                _featureCard(
                  "Suggest",
                  Icons.shuffle,
                  () => widget.onNavigate(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureCard(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppTheme.emerald.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.emerald.withOpacity(0.35),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: AppTheme.emerald),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}