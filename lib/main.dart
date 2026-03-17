import 'dart:async';

import 'package:flutter/material.dart';

import 'package:logger/logger.dart';

import 'package:provider/provider.dart';

import 'config/environment.dart';

import 'providers/counter_provider.dart';

import 'screens/home_screen.dart';

import 'services/api_service.dart';

final logger = Logger();

void main() {
  runZonedGuarded(() {
    runApp(const MyApp());
  }, (error, stack) {
    logger.e('Uncaught error', error: error, stackTrace: stack);
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        Provider(create: (_) => ApiService(baseUrl: Environment.apiUrl)),
      ],
      child: MaterialApp(
        title: 'Mesook Mobile',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(title: 'Mesook Home'),
      ),
    );
  }
}
