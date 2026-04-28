import '../domain/models/portfolio_models.dart';

class PortfolioContent {
  const PortfolioContent._();

  static const PortfolioData kunal = PortfolioData(
    hero: HeroContent(
      name: 'Kunal Pangare',
      title: 'Senior Flutter Developer',
      subtitle: 'Building scalable mobile apps with 100k+ users',
    ),
    about: AboutContent(
      summary:
          'Senior Flutter Developer with 3+ years of experience shipping '
          'high-performance mobile applications across domains.',
      highlights: [
        'Delivered 15+ production-grade applications.',
        'Specialized in Flutter, Firebase, and Clean Architecture.',
        'Built real-time systems, payment flows, and map-powered experiences.',
      ],
    ),
    skills: [
      SkillCategory(category: 'Languages', skills: ['Dart', 'Kotlin', 'Java']),
      SkillCategory(
        category: 'Frameworks',
        skills: ['Flutter', 'Jetpack Compose'],
      ),
      SkillCategory(
        category: 'State Management',
        skills: ['Provider', 'Riverpod', 'Bloc'],
      ),
      SkillCategory(
        category: 'Backend',
        skills: ['Firebase', 'REST APIs', 'GraphQL'],
      ),
      SkillCategory(
        category: 'Tools',
        skills: ['Git', 'Cursor IDE', 'Android Studio'],
      ),
    ],
    projects: [
      ProjectItem(
        name: 'AIG Jewellery',
        description:
            'A B2B jewellery platform for supplier onboarding, live catalog '
            'updates, and secure purchase flows.',
        techStack: ['Flutter', 'Firebase', 'Provider', 'Payment Gateway'],
        achievements: [
          'Scaled to 500+ suppliers.',
          'Delivered real-time inventory syncing.',
          'Integrated end-to-end payment flows.',
        ],
        imageUrl:
            'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338',
      ),
      ProjectItem(
        name: 'MK Ghare',
        description:
            'Commerce solution with large catalog support and advanced user '
            'discovery flow for quicker product navigation.',
        techStack: ['Flutter', 'REST APIs', 'Firebase Analytics'],
        achievements: [
          'Handled 10,000+ products.',
          'Built advanced filtering with optimized query paths.',
        ],
        imageUrl: 'https://images.unsplash.com/photo-1556740738-b6a63e27c4df',
      ),
      ProjectItem(
        name: 'TailTracker',
        description:
            'Government-oriented tracking system focused on reliability, '
            'location accuracy, and live visibility.',
        techStack: ['Flutter', 'Maps SDK', 'Realtime Database'],
        achievements: [
          'Delivered a government project.',
          'Implemented real-time GPS tracking pipelines.',
        ],
        imageUrl: 'https://images.unsplash.com/photo-1524661135-423995f22d0b',
      ),
      ProjectItem(
        name: 'Chat Platform',
        description:
            'Scalable real-time communication platform with channel-based '
            'messaging and low-latency updates.',
        techStack: ['Flutter', 'Pusher', 'Provider', 'REST APIs'],
        achievements: [
          'Served 5000+ active users.',
          'Integrated Pusher for real-time event delivery.',
        ],
        imageUrl:
            'https://images.unsplash.com/photo-1516321497487-e288fb19713f',
      ),
    ],
    experience: [
      ExperienceItem(
        company: 'Sublime Technocorp',
        period: '2025-Present',
        role: 'Senior Flutter Developer',
      ),
      ExperienceItem(
        company: 'Softonauts',
        period: '2024-2025',
        role: 'Flutter Developer',
      ),
      ExperienceItem(
        company: 'Studyleague',
        period: '2022-2024',
        role: 'Mobile App Developer',
      ),
      ExperienceItem(
        company: 'Mesbro',
        period: '2021-2022',
        role: 'Junior Mobile Developer',
      ),
    ],
    contact: ContactContent(
      email: 'kunalmotopangare@gmail.com',
      phone: '+919075796793',
      location: 'Maharashtra, India',
      resumeUrl:
          'https://drive.google.com/drive/folders/1A9PBzMZV7jLUyRb_vVAb5FIV8SI9G1OH',
      socialLinks: {
        'LinkedIn':
            'https://www.linkedin.com/in/kunal-pangare-a286a4215?utm_source=share_via&utm_content=profile&utm_medium=member_ios',
        'Twitter': 'https://x.com/kunalpang?s=21',
      },
    ),
  );
}
