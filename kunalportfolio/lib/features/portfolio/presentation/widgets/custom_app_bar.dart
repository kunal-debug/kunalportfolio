import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/portfolio_models.dart';
import '../providers/portfolio_provider.dart';

class CustomPortfolioAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomPortfolioAppBar({
    required this.onNavigate,
    required this.onDownloadResume,
    super.key,
  });

  final ValueChanged<PortfolioSection> onNavigate;
  final VoidCallback onDownloadResume;

  @override
  Widget build(BuildContext context) {
    final activeSection = context.select((PortfolioProvider p) => p.activeSection);
    final isCompact = MediaQuery.of(context).size.width < 840;

    return AppBar(
      centerTitle: false,
      title: Text(
        'Kunal Pangare',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
      actions: [
        if (isCompact)
          PopupMenuButton<PortfolioSection>(
            color: const Color(0xFF121722),
            icon: const Icon(Icons.menu),
            onSelected: onNavigate,
            itemBuilder: (context) {
              return PortfolioSection.values
                  .map(
                    (section) => PopupMenuItem(
                      value: section,
                      child: Text(section.title),
                    ),
                  )
                  .toList();
            },
          )
        else
          ...PortfolioSection.values.map(
            (section) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: TextButton(
                onPressed: () => onNavigate(section),
                child: Text(
                  section.title,
                  style: TextStyle(
                    color: section == activeSection ? const Color(0xFF64D4FF) : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: FilledButton.icon(
            onPressed: onDownloadResume,
            icon: const Icon(Icons.download),
            label: const Text('Resume'),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
