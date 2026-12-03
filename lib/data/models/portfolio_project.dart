class PortfolioProject {
  const PortfolioProject({
    required this.title,
    required this.description,
    required this.technologies,
    required this.accent,
    this.githubUrl = '',
    this.demoUrl = '',
    this.isFeatured = false,
  });

  final String title;
  final String description;
  final List<String> technologies;
  final int accent;
  final String githubUrl;
  final String demoUrl;
  final bool isFeatured;
}
