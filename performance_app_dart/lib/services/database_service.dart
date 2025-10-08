import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../utils/metric.dart';

class DatabaseService {
  static Database? _db;

  static Future<Database> _open() async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'perf.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('CREATE TABLE items(id INTEGER PRIMARY KEY, title TEXT, body TEXT)');
      final batch = db.batch();
      for (var i = 0; i < 200; i++) {
        batch.insert('items', {'id': i, 'title': 'Item $i', 'body': 'Beschreibung für Item $i'});
      }
      await batch.commit(noResult: true);
    });
    return _db!;
  }

  static Future<List<Map<String, Object?>>> fetchItems({int limit = 100}) async {
    final sw = Stopwatch()..start();
    final db = await _open();
    final rows = await db.query('items', limit: limit);
    sw.stop();
    Metric.log('list_load', sw.elapsedMilliseconds, {'count': rows.length});
    return rows;
  }
}
