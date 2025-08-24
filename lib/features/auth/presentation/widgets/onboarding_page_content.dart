// lib/features/auth/presentation/widgets/onboarding_page_content.dart
import 'package:flutter/material.dart';

class OnboardingPageContent {
  final String title;
  final String description;
  // You can add image paths here later if needed

  OnboardingPageContent({
    required this.title,
    required this.description,
  });

  static List<OnboardingPageContent> pages = [
    OnboardingPageContent(
      title: "Gain total control of your money",
      description: "Become your own money manager and make every cent count",
    ),
    OnboardingPageContent(
      title: "Know where your money goes",
      description: "Track your transactions easily, with categories and financial reports",
    ),
    OnboardingPageContent(
      title: "Planning ahead with future transactions",
      description: "You can setup your budget for each category so you're always in control",
    ),
  ];
}







