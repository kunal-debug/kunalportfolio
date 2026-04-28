import 'package:flutter/material.dart';

class SkillChip extends StatefulWidget {
  const SkillChip({
    required this.label,
    super.key,
  });

  final String label;

  @override
  State<SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<SkillChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: _hovered ? const Color(0x664B7BFF) : const Color(0x33222D42),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hovered ? const Color(0xAA64D4FF) : const Color(0x5599A0B5),
          ),
        ),
        child: Text(widget.label),
      ),
    );
  }
}
