import 'package:flutter/material.dart';
import 'package:expense_tracker/core/theme/theme.dart';
import 'package:expense_tracker/core/theme/bloc/theme_bloc.dart';
import 'package:expense_tracker/core/theme/bloc/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:expense_tracker/features/transactions/presentation/screens/home_screen.dart';
import 'package:expense_tracker/features/profile/presentation/screens/profile_screen.dart';
import 'package:expense_tracker/features/summary/presentation/screens/summary_screen.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_event.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_bloc.dart'; // Import AuthBloc
import 'package:expense_tracker/features/auth/presentation/bloc/auth_event.dart'; // Import AuthEvent
import 'package:expense_tracker/features/auth/presentation/bloc/auth_state.dart'; // Import AuthState
import 'package:get_it/get_it.dart';
import 'package:expense_tracker/features/summary/presentation/bloc/summary_bloc.dart'; // Import SummaryBloc

final sl = GetIt.instance;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(
          create: (context) => sl<ThemeBloc>(),
        ),
        BlocProvider<HomePageBloc>(
          create: (context) => sl<HomePageBloc>(),
        ),
        BlocProvider<AuthBloc>(
          create: (context) => sl<AuthBloc>()..add(AppStarted()), // Provide AuthBloc and dispatch AppStarted
        ),
        BlocProvider<SummaryBloc>(
          create: (context) => sl<SummaryBloc>(), // Provide SummaryBloc
        ),
      ],
      // Move BlocListener logic inside MaterialApp, using BlocConsumer
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Montra',
            debugShowCheckedModeBanner: false, // Set to false to hide the debugger banner
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            home: const _AuthGate(), // Use _AuthGate as the home widget
            builder: (context, child) {
              return Theme( // Wrap with Theme to apply global transitions
                data: Theme.of(context).copyWith(
                  pageTransitionsTheme: AppTheme.lightTheme.pageTransitionsTheme, // Use defined page transitions
                ),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}

// New private widget to handle AuthBloc state and navigation
class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => __AuthGateState();
}

class __AuthGateState extends State<_AuthGate> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>( // Use BlocConsumer here
      listener: (context, authState) {
        print('MyApp - _AuthGate Listener: Current state is $authState');
        if (authState is Authenticated) {
          print('MyApp - _AuthGate Listener: Authenticated, dispatching GetHomePageData');
          // Only dispatch side effects here, the builder will handle navigation implicitly
          BlocProvider.of<HomePageBloc>(context).add(const GetHomePageData());
        } else if (authState is Unauthenticated) {
          print('MyApp - _AuthGate Listener: Unauthenticated');
        } else if (authState is AuthError) {
          print('MyApp - _AuthGate Listener: AuthError: ${authState.message}');
          // Optionally show a SnackBar or alert for AuthError here
        }
      },
      builder: (context, authState) {
        print('MyApp - _AuthGate Builder: Current state is $authState');
        if (authState is Authenticated) {
          print('MyApp - _AuthGate Builder: Authenticated, returning MainScreen');
          return const MainScreen(); // Directly return MainScreen
        } else if (authState is AuthInitial || authState is AuthLoading) {
          print('MyApp - _AuthGate Builder: Showing CircularProgressIndicator');
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else { // Covers Unauthenticated and AuthError
          print('MyApp - _AuthGate Builder: Unauthenticated/Error, returning OnboardingScreen');
          return const OnboardingScreen();
        }
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    SummaryScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Re-dispatch initial event for the Home Screen when MainScreen is first built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<HomePageBloc>(context).add(const GetHomePageData());
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) { // If Home tab is tapped
      // Dispatch GetHomePageData when Home tab is selected
      BlocProvider.of<HomePageBloc>(context).add(const GetHomePageData());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_graph),
            label: 'Summary',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.6), // Use theme color
        onTap: _onItemTapped,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface, // Use theme color
        type: BottomNavigationBarType.fixed, // Ensure all labels are visible
      ),
    );
  }
}
