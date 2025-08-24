// lib/features/auth/presentation/screens/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:expense_tracker/features/auth/presentation/widgets/onboarding_page_content.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:expense_tracker/features/auth/presentation/screens/auth_gateway_screen.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const AuthGatewayScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward_ios, size: 16), // Skip icon
                  label: const Text('Skip'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kDefaultBorderRadius),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding, vertical: kSmallBorderRadius), // Adjust padding
                    elevation: 5, // Apply elevation
                    shadowColor: kPrimaryColor.withOpacity(0.3),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: OnboardingPageContent.pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(kDefaultPadding * 2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          OnboardingPageContent.pages[index].title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: kDefaultPadding),
                        Text(
                          OnboardingPageContent.pages[index].description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(kDefaultPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: OnboardingPageContent.pages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: kPrimaryColor,
                      dotColor: kHintTextColor,
                      dotHeight: 8,
                      dotWidth: 8,
                      spacing: 4,
                    ),
                  ),
                  if (_currentPage == OnboardingPageContent.pages.length - 1)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const AuthGatewayScreen(),
                          ),
                        );
                      },
                      child: const Text('Sign Up'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () {
                        _pageController.nextPage(
                          duration: kDefaultAnimationDuration,
                          curve: Curves.easeIn,
                        );
                      },
                      icon: const Icon(Icons.arrow_forward_ios), // Next icon
                      label: const Text('Next'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
