import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../shared/widgets/glass_container.dart';
import '../../domain/models/portfolio_models.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({
    required this.project,
    required this.delay,
    super.key,
  });

  final ProjectItem project;
  final Duration delay;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        child: GlassContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  height: 165,
                  width: double.infinity,
                  child: Image.network(
                    project.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const ColoredBox(
                        color: Color(0x33222D42),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                project.name,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 10),
              Text(project.description, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.techStack
                    .map(
                      (tech) => Chip(
                        label: Text(tech),
                        backgroundColor: const Color(0x333E4B6A),
                        side: const BorderSide(color: Color(0x5564D4FF)),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 14),
              ...project.achievements.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Icon(Icons.circle, size: 6, color: Color(0xFF64D4FF)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ).animate(delay: widget.delay).fadeIn(duration: 500.ms).slideY(begin: 0.1),
      ),
    );
  }
}
