import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../shared/widgets/glass_container.dart';
import '../../domain/models/portfolio_models.dart';
import '../providers/portfolio_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/experience_timeline.dart';
import '../widgets/project_card.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/skill_chip.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  late final Map<PortfolioSection, GlobalKey> _sectionKeys;

  @override
  void initState() {
    super.initState();
    _sectionKeys = {
      for (final section in PortfolioSection.values) section: GlobalKey(),
    };
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final provider = context.read<PortfolioProvider>();
    final screenHeight = MediaQuery.of(context).size.height;
    final trigger = screenHeight * 0.35;

    for (final entry in _sectionKeys.entries) {
      final sectionContext = entry.value.currentContext;
      if (sectionContext == null) continue;
      final box = sectionContext.findRenderObject()! as RenderBox;
      final offset = box.localToGlobal(Offset.zero).dy;
      final height = box.size.height;
      if (offset <= trigger && offset + height > trigger) {
        provider.setActiveSection(entry.key);
        break;
      }
    }
  }

  Future<void> _scrollToSection(PortfolioSection section) async {
    final sectionContext = _sectionKeys[section]?.currentContext;
    if (sectionContext == null) return;
    await Scrollable.ensureVisible(
      sectionContext,
      duration: 600.ms,
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = context.read<PortfolioProvider>().data;
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < AppBreakpoints.mobile;
    final projectColumns = width >= AppBreakpoints.tablet
        ? 2
        : width >= AppBreakpoints.mobile
            ? 2
            : 1;
    final skillsColumns = width >= AppBreakpoints.tablet ? 3 : (isMobile ? 1 : 2);

    return Scaffold(
      appBar: CustomPortfolioAppBar(
        onNavigate: _scrollToSection,
        onDownloadResume: () => _openUrl(data.contact.resumeUrl),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Center(
          child: Column(
            children: [
              Container(
                key: _sectionKeys[PortfolioSection.hero],
                constraints: const BoxConstraints(maxWidth: 1200),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
                child: GlassContainer(
                  padding: const EdgeInsets.all(28),
                  child: Wrap(
                    runSpacing: 24,
                    spacing: 28,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: isMobile ? double.infinity : 650,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.hero.name,
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              data.hero.title,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: const Color(0xFF64D4FF),
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              data.hero.subtitle,
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium?.copyWith(color: Colors.white70),
                            ),
                            const SizedBox(height: 24),
                            Wrap(
                              spacing: 14,
                              runSpacing: 12,
                              children: [
                                FilledButton(
                                  onPressed: () => _scrollToSection(PortfolioSection.projects),
                                  child: const Text('View Projects'),
                                ),
                                OutlinedButton(
                                  onPressed: () => _scrollToSection(PortfolioSection.contact),
                                  child: const Text('Contact Me'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 18,
                              runSpacing: 8,
                              children: const [
                                _Metric(label: 'Experience', value: '3+ Years'),
                                _Metric(label: 'Apps Delivered', value: '15+'),
                                _Metric(label: 'Downloads', value: '100,000+'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      ClipOval(
                        child: SizedBox(
                          width: 180,
                          height: 180,
                          child: Image.network(
                            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e',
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
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08, end: 0),
              SectionWrapper(
                sectionKey: _sectionKeys[PortfolioSection.about]!,
                title: 'About Me',
                subtitle: 'Architecture-driven development with product impact in mind.',
                child: GlassContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.about.summary,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                      ),
                      const SizedBox(height: 16),
                      ...data.about.highlights.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle, color: Color(0xFF64D4FF), size: 18),
                              const SizedBox(width: 10),
                              Expanded(child: Text(item)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08, end: 0),
              SectionWrapper(
                sectionKey: _sectionKeys[PortfolioSection.skills]!,
                title: 'Skills',
                subtitle: 'Cross-functional stack for building performant mobile platforms.',
                child: GridView.builder(
                  itemCount: data.skills.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: skillsColumns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 210,
                  ),
                  itemBuilder: (context, index) {
                    final category = data.skills[index];
                    return GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            category.category,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: category.skills
                                .map((skill) => SkillChip(label: skill))
                                .toList(),
                          ),
                        ],
                      ),
                    ).animate(delay: (120 * index).ms).fadeIn(duration: 450.ms);
                  },
                ),
              ),
              SectionWrapper(
                sectionKey: _sectionKeys[PortfolioSection.projects]!,
                title: 'Projects',
                subtitle: 'A selection of products built for scale, reliability, and growth.',
                child: GridView.builder(
                  itemCount: data.projects.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: projectColumns,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                    mainAxisExtent: 470,
                  ),
                  itemBuilder: (context, index) {
                    return ProjectCard(
                      project: data.projects[index],
                      delay: (120 * index).ms,
                    );
                  },
                ),
              ),
              SectionWrapper(
                sectionKey: _sectionKeys[PortfolioSection.experience]!,
                title: 'Experience',
                subtitle: 'Consistent growth through product-focused engineering roles.',
                child: GlassContainer(
                  child: ExperienceTimeline(items: data.experience),
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08, end: 0),
              SectionWrapper(
                sectionKey: _sectionKeys[PortfolioSection.contact]!,
                title: 'Contact',
                subtitle: 'Open to senior Flutter opportunities and architecture discussions.',
                child: GlassContainer(
                  child: Wrap(
                    spacing: 24,
                    runSpacing: 24,
                    children: [
                      SizedBox(
                        width: isMobile ? double.infinity : 500,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ContactRow(
                              icon: Icons.email_outlined,
                              text: data.contact.email,
                              onTap: () => _openUrl('mailto:${data.contact.email}'),
                            ),
                            _ContactRow(
                              icon: Icons.phone_outlined,
                              text: data.contact.phone,
                              onTap: () => _openUrl('tel:${data.contact.phone}'),
                            ),
                            _ContactRow(
                              icon: Icons.location_on_outlined,
                              text: data.contact.location,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: isMobile ? double.infinity : 480,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Social Links',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: data.contact.socialLinks.entries
                                  .map(
                                    (entry) => OutlinedButton(
                                      onPressed: () => _openUrl(entry.value),
                                      child: Text(entry.key),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 20),
                            FilledButton.icon(
                              onPressed: () => _openUrl(data.contact.resumeUrl),
                              icon: const Icon(Icons.download),
                              label: const Text('Download Resume'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0x33233249),
        border: Border.all(color: const Color(0x5583A0BE)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF64D4FF),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.text,
    this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF64D4FF), size: 20),
            const SizedBox(width: 10),
            Text(text),
          ],
        ),
      ),
    );
  }
}
