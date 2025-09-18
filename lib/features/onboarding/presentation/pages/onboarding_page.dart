import 'package:flutter/material.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/glassBox.dart';
import '../widgets/dot_indicator.dart';
import '../widgets/onboarding_content.dart';


/// Onboarding en 3 slides avec swipe.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingContentModel> _contents = [
    OnboardingContentModel(
      gradient: const [Color(0xFF667eea), Color(0xFF764ba2)],
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      imagePath: 'assets/images/onboarding1.png',
    ),
    OnboardingContentModel(
      gradient: const [Color(0xFFf093fb), Color(0xFFf5576c)],
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
      imagePath: 'assets/images/onboarding2.png',
    ),
    OnboardingContentModel(
      gradient: const [Color(0xFF4facfe), Color(0xFF00f2fe)],
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
      imagePath: 'assets/images/onboarding3.png',
    ),
  ];

  void _onNext() {
    if (_currentPage < _contents.length - 1) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _contents.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (_, i) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: AppColors.onboardingGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: GlassBox(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(_contents[i].imagePath, height: 200),
                        const SizedBox(height: 24),
                        Text(
                          _contents[i].title,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _contents[i].description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 120),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _contents.length,
                      (index) => DotIndicator(isActive: index == _currentPage),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: ElevatedButton(
                onPressed: _onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: Text(
                  _currentPage == _contents.length - 1 ? 'COMMENCER' : 'SUIVANT',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
