import 'dart:async';

// import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

import 'package:mesook_mobile/providers/auth_provider.dart';
import 'package:mesook_mobile/providers/counter_provider.dart';
import 'package:mesook_mobile/screens/home_screen.dart';
import 'package:mesook_mobile/screens/login_screen.dart';

final logger = Logger();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Temporarily disabled Firebase until config is set up
  // try {
  //   await Firebase.initializeApp();
  //   logger.i('Firebase initialized successfully');
  // } catch (e) {
  //   logger.e('Firebase initialization failed', error: e);
  //   // Continue without Firebase - app will show login screen
  // }

  runZonedGuarded(
    () {
      runApp(const MyApp());
    },
    (error, stack) {
      logger.e('Uncaught error', error: error, stackTrace: stack);
    },
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthProvider _authProvider;

  @override
  void initState() {
    super.initState();
    _authProvider = AuthProvider();
    _authProvider.init();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => _authProvider),
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        // Provider(create: (_) => AuthService()), // No FirebaseAuth passed
      ],
      child: MaterialApp(
        title: 'Mesook Mobile',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        themeMode: ThemeMode.light,
        home: const RootScreen(),
      ),
    );
  }
}

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    logger.i('Auth status: ${auth.status}, user: ${auth.user?.email}');

    switch (auth.status) {
      case AuthStatus.loading:
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      case AuthStatus.authenticated:
        return const HomeScreen(title: 'Mesook Home');
      case AuthStatus.unauthenticated:
        return const LoginScreen();
      case AuthStatus.initial:
        return const Scaffold(body: Center(child: Text('Initializing...')));
      case AuthStatus.error:
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Authentication Error'),
                Text(auth.errorMessage ?? 'Unknown error'),
                ElevatedButton(
                  onPressed: () => context.read<AuthProvider>().init(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
    }
  }
}
