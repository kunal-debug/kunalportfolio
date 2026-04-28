import 'package:flutter/material.dart';

import '../../domain/models/portfolio_models.dart';

class ExperienceTimeline extends StatelessWidget {
  const ExperienceTimeline({
    required this.items,
    super.key,
  });

  final List<ExperienceItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(items.length, (index) {
        final item = items[index];
        final isLast = index == items.length - 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 34,
              child: Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF64D4FF),
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 84,
                      color: const Color(0x555A708B),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0x33172133),
                  border: Border.all(color: const Color(0x4D9AA6BE)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.company,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(item.role, style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 4),
                    Text(
                      item.period,
                      style: const TextStyle(
                        color: Color(0xFF64D4FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
