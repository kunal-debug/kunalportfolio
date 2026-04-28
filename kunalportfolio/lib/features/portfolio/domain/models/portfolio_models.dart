enum PortfolioSection { hero, about, skills, projects, experience, contact }

extension PortfolioSectionX on PortfolioSection {
  String get title => switch (this) {
        PortfolioSection.hero => 'Home',
        PortfolioSection.about => 'About',
        PortfolioSection.skills => 'Skills',
        PortfolioSection.projects => 'Projects',
        PortfolioSection.experience => 'Experience',
        PortfolioSection.contact => 'Contact',
      };
}

class HeroContent {
  const HeroContent({
    required this.name,
    required this.title,
    required this.subtitle,
  });

  final String name;
  final String title;
  final String subtitle;
}

class AboutContent {
  const AboutContent({
    required this.summary,
    required this.highlights,
  });

  final String summary;
  final List<String> highlights;
}

class SkillCategory {
  const SkillCategory({
    required this.category,
    required this.skills,
  });

  final String category;
  final List<String> skills;
}

class ProjectItem {
  const ProjectItem({
    required this.name,
    required this.description,
    required this.techStack,
    required this.achievements,
    required this.imageUrl,
  });

  final String name;
  final String description;
  final List<String> techStack;
  final List<String> achievements;
  final String imageUrl;
}

class ExperienceItem {
  const ExperienceItem({
    required this.company,
    required this.period,
    required this.role,
  });

  final String company;
  final String period;
  final String role;
}

class ContactContent {
  const ContactContent({
    required this.email,
    required this.phone,
    required this.location,
    required this.resumeUrl,
    required this.socialLinks,
  });

  final String email;
  final String phone;
  final String location;
  final String resumeUrl;
  final Map<String, String> socialLinks;
}

class PortfolioData {
  const PortfolioData({
    required this.hero,
    required this.about,
    required this.skills,
    required this.projects,
    required this.experience,
    required this.contact,
  });

  final HeroContent hero;
  final AboutContent about;
  final List<SkillCategory> skills;
  final List<ProjectItem> projects;
  final List<ExperienceItem> experience;
  final ContactContent contact;
}
