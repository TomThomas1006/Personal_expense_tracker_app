// lib/features/profile/presentation/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_event.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_state.dart';
import 'package:expense_tracker/features/auth/presentation/screens/auth_gateway_screen.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants
// Removed imports for image_picker, path_provider, shared_preferences, dart:io

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  // Removed _imageFile, _picker, _nameController, _currentPasswordController, _newPasswordController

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
    // Removed _loadProfilePicture() and _nameController initialization
  }

  @override
  void dispose() {
    _animationController.dispose();
    // Removed _nameController, _currentPasswordController, _newPasswordController dispose
    super.dispose();
  }

  // Removed _loadProfilePicture, _pickImage, _updateDisplayName, _changePassword methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SlideTransition(
        position: _slideAnimation,
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is Unauthenticated) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const AuthGatewayScreen(),
                ),
                (route) => false,
              );
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}')),
              );
            } // Removed AuthSuccess handling
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is Authenticated) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.person, size: 80, color: kPrimaryColor), // Simple profile icon
                    const SizedBox(height: kDefaultPadding),
                    Text(
                      state.user.email ?? 'user.email@example.com',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onBackground.withOpacity(0.7)),
                    ),
                    const SizedBox(height: kDefaultPadding * 2),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.logout), // Logout icon
                      label: const Text('Logout'),
                      onPressed: () {
                        BlocProvider.of<AuthBloc>(context).add(SignOutEvent());
                      },
                    ),
                  ],
                ),
              );
            } else {
              return const Center(child: Text('Not Authenticated'));
            }
          },
        ),
      ),
    );
  }
  // Removed _showEditNameDialog and _showChangePasswordDialog
}
