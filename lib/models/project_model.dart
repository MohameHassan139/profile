class ProjectModel {
  final String title;
  final String description;
  final List<String> techStack;
  final String? googlePlayLink;
  final String? appStoreLink;
  final String? githubLink;
  final String? webLink;
  final String category; // 'Featured', 'Marketplace', 'Utility', 'Architecture'
  final bool isLive;

  ProjectModel({
    required this.title,
    required this.description,
    required this.techStack,
    this.googlePlayLink,
    this.appStoreLink,
    this.githubLink,
    this.webLink,
    required this.category,
    this.isLive = false,
  });
}

final List<ProjectModel> projectsList = [
  ProjectModel(
    title: 'Saboba (سبوبة)',
    description: 'An OLX-style buy/sell marketplace app published on Google Play and Apple App Store. Reached 1,000+ installs with a 4.5-star rating. Features product listings, image uploads, real-time chat, user auth, and location-based search.',
    techStack: ['Flutter', 'Firebase', 'REST API', 'Bloc', 'GetX', 'Push Notifications', 'MVC'],
    googlePlayLink: 'https://play.google.com/store/apps/details?id=com.app.saboba&hl=en&pli=1',
    appStoreLink: 'https://apps.apple.com/eg/app/%D8%B3%D8%A8%D9%88%D8%B8%D8%A9-saboba/id6741691511',
    category: 'Featured',
    isLive: true,
  ),
  ProjectModel(
    title: 'AR Furniture Shopping App',
    description: 'An advanced furniture shopping app powered by Augmented Reality (AR) and 3D product visualization. Users can explore full 3D models (rotate, zoom) and place them in their room using ARCore/ARKit via the device camera.',
    techStack: ['Flutter', 'ARCore/ARKit', '3D GLB Viewer', 'REST API', 'Hive', 'GetX'],
    githubLink: 'https://github.com/mohamedhessan139/ar-furniture-app',
    category: 'Featured',
    isLive: false,
  ),
  ProjectModel(
    title: 'Al-Quran Al-Karim – Hafs Edition',
    description: 'A modern, lightweight Quran app allowing users to read, listen, and memorize. Features Surah & Juz indexes, bookmarking, Arabic Uthmani script, full audio controls, background audio support, and adjustment of playback speed.',
    techStack: ['Flutter', 'Dart', 'Audio Player', 'Background Playback', 'Uthmani Fonts', 'SQLite'],
    googlePlayLink: 'https://play.google.com/store/apps/details?id=com.brains404.quran',
    githubLink: 'https://github.com/MohameHassan139/Al_quran_Al_karim',
    category: 'Featured',
    isLive: true,
  ),
  ProjectModel(
    title: 'Bookly',
    description: 'Book discovery application built with clean architecture (MVVM pattern) and Google Books API. Utilizes service locator dependency injection, reactive BLoC state management, and Hive database for offline caching.',
    techStack: ['Flutter', 'Bloc/Cubit', 'MVVM', 'Dio', 'GetIt', 'Hive', 'Google Books API', 'SOLID'],
    githubLink: 'https://github.com/MohameHassan139/bookly',
    category: 'Architecture',
    isLive: false,
  ),
  ProjectModel(
    title: 'Social Media App',
    description: 'Real-time social media networking application featuring fully responsive feeds, Firestore integration, user authentication, customizable profile settings, and system-wide push notifications.',
    techStack: ['Flutter', 'Firebase', 'GetX', 'Firestore', 'MVC', 'Responsive UI'],
    githubLink: 'https://github.com/MohameHassan139',
    category: 'Utility',
    isLive: false,
  ),
  ProjectModel(
    title: 'Budget Planner',
    description: 'Salary and expense tracker application designed from scratch in Figma. Features real-time income allocations, customizable categories, detailed visual graphs/charts, and secure multi-device data syncing.',
    techStack: ['Flutter', 'GetX', 'REST API', 'MVC', 'Charts & Graphs', 'Figma'],
    githubLink: 'https://github.com/MohameHassan139',
    category: 'Utility',
    isLive: false,
  ),
  ProjectModel(
    title: 'News App',
    description: 'A live news aggregator app fetching trending worldwide topics. Implements Bloc architectural pattern, model serialization, robust API error handling, and lazy-loading lists with custom cached images.',
    techStack: ['Flutter', 'Bloc', 'Dio', 'REST API', 'CachedNetworkImage'],
    githubLink: 'https://github.com/MohameHassan139',
    category: 'Architecture',
    isLive: false,
  ),
  ProjectModel(
    title: 'Payment Module',
    description: 'A reusable and modular payment processing feature based on the Paymob payment gateway. Designed with clean MVC architecture to easily plug into any commercial Flutter project.',
    techStack: ['Flutter', 'Paymob Gateway', 'GetX', 'Dio', 'MVC'],
    githubLink: 'https://github.com/MohameHassan139',
    category: 'Architecture',
    isLive: false,
  ),
];
