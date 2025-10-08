import 'package:flutter/material.dart';
import '../utils/metric.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final sw = Stopwatch()..start();
            await Navigator.pushReplacementNamed(context, '/list');
            sw.stop();
            Metric.log('nav_login_to_list', sw.elapsedMilliseconds);
          },
          child: const Text('Login (Dummy)'),
        ),
      ),
    );
  }
}
