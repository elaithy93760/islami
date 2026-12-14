class OnboardingDataModel {
  final String image;
  final String title;
  final String? description;

  const OnboardingDataModel({
    required this.image,
    required this.title,
    this.description,
  });
  static const List<OnboardingDataModel> onboardingPages = [
    OnboardingDataModel(
      image: "assets/images/welcome_onboarding.png",
      title: "Welcome To Islami App",
      description: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
    OnboardingDataModel(
      image: "assets/images/kabba_onboarding.png",
      title: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingDataModel(
      image: "assets/images/quran_onboarding.png",
      title: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    OnboardingDataModel(
      image: "assets/images/bearish_onboarding.png",
      title: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    OnboardingDataModel(
      image: "assets/images/radio_onboarding.png",
      title: "Holy Quran Radio",
      description: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),

  ];
}
