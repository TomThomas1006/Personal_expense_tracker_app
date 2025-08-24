// lib/features/profile/presentation/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/core/theme/bloc/theme_bloc.dart';
import 'package:expense_tracker/core/theme/bloc/theme_event.dart';
import 'package:expense_tracker/core/theme/bloc/theme_state.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants

class SettingsScreen extends StatefulWidget { // Change to StatefulWidget
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with SingleTickerProviderStateMixin { // Add SingleTickerProviderStateMixin
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: kDefaultAnimationDuration,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SlideTransition(
        position: _slideAnimation,
        child: Padding(
          padding: const EdgeInsets.all(kDefaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, state) {
                  return SwitchListTile(
                    title: Text(
                      'Dark Mode',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    value: state.themeMode == ThemeMode.dark,
                    onChanged: (bool value) {
                      BlocProvider.of<ThemeBloc>(context).add(
                        ThemeChanged(themeMode: value ? ThemeMode.dark : ThemeMode.light),
                      );
                    },
                    activeColor: kPrimaryColor, // Apply theme color
                  );
                },
              ),
              const Divider(height: kDefaultPadding * 2), // Consistent spacing
              ListTile(
                title: Text(
                  'About',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                onTap: () {
                  // Show about dialog or navigate to about screen
                  showAboutDialog(
                    context: context,
                    applicationName: 'Expense Tracker',
                    applicationVersion: '1.0.0',
                    applicationLegalese: '© 2023 Expense Tracker. All rights reserved.',
                  );
                },
              ),
              // Other settings options can be added here
            ],
          ),
        ),
      ),
    );
  }
}
