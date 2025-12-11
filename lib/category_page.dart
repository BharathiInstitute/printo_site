import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = const [
      _CategoryCard(
        title: 'For Startups',
        imagePath: 'assets/startups.jpg',
      ),
      _CategoryCard(
        title: 'Events & Promotions',
        imagePath: 'assets/events.jpg',
      ),
      _CategoryCard(
        title: 'Cafe And Restaurant Essentials',
        imagePath: 'assets/cafe.jpg',
      ),
      _CategoryCard(
        title: 'Employee Engagement',
        imagePath: 'assets/employee.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop By Business Needs'),
        backgroundColor: const Color(0xFF6A1B9A),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const _SectionTitle('Shop By Business Needs'),
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final crossAxisCount = width >= 1000
                          ? 4
                          : width >= 760
                              ? 3
                              : width >= 520
                                  ? 2
                                  : 1;
                      return GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1,
                        children: cards,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final String imagePath;
  const _CategoryCard({required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigate to details or filter page later.
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFFEDEFF2),
                  alignment: Alignment.center,
                  child: Text(imagePath,
                      style: const TextStyle(color: Colors.black54)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$title >',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6A1B9A),
            ),
          ),
        ],
      ),
    );
  }
}
