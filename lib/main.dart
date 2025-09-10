import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_basic_examples/counter/counter_provider.dart';
import 'package:provider_basic_examples/counter/counter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: MaterialApp(
        title: 'Provider Basics',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          appBarTheme: AppBarTheme(backgroundColor: Colors.blue),
        ),
        home: const CounterScreen(),
      ),
    );
  }
}
