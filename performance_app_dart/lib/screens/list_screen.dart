import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../utils/metric.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late final Future<List<Map<String, Object?>>> _future;

  @override
  void initState() {
    super.initState();
    _future = DatabaseService.fetchItems(limit: 150);
  }

  @override
  Widget build(BuildContext context) {
    final sw = Stopwatch()..start(); // Render-Zeit bis erster Frame
    return Scaffold(
      appBar: AppBar(title: const Text('Datenliste')),
      body: FutureBuilder<List<Map<String, Object?>>>(
        future: _future,
        builder: (context, snap) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (sw.isRunning) {
              sw.stop();
              Metric.log('list_first_build', sw.elapsedMilliseconds);
            }
          });

          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data!;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) {
              final item = items[i];
              return ListTile(
                title: Text(item['title'] as String),
                subtitle: Text(item['body'] as String),
                onTap: () async {
                  final nav = Stopwatch()..start();
                  await Navigator.pushNamed(context, '/detail', arguments: item);
                  nav.stop();
                  Metric.log('nav_list_to_detail', nav.elapsedMilliseconds);
                },
              );
            },
          );
        },
      ),
    );
  }
}
