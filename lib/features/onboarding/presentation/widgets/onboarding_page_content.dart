class OnboardingPageContent {
  const OnboardingPageContent({
    required this.heading,
    required this.title,
    this.description,
    this.imageAssetPath,
    this.heroMaxHeight,
  });

  final String heading;
  final String title;
  final String? description;
  final String? imageAssetPath;
  final double? heroMaxHeight;
}
