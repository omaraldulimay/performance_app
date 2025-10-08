import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'utils/metric.dart';
import 'screens/login_screen.dart';
import 'screens/list_screen.dart';
import 'screens/detail_screen.dart';

void main() {
  final sw = Stopwatch()..start();
  runApp(const PerformanceApp());

  WidgetsBinding.instance.addPostFrameCallback((_) {
    sw.stop();
    Metric.log('first_frame', sw.elapsedMilliseconds);
  });
}

class PerformanceApp extends StatelessWidget {
  const PerformanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Performance Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginScreen(),
        '/list': (_) => const ListScreen(),
        '/detail': (_) => const DetailScreen(),
      },
    );
  }
}

