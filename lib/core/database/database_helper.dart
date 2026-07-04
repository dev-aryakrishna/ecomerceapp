import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:ecomerceapp/core/constants/app_constants.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), AppConstants.dbName);
    return openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS cart(
            product_id INTEGER PRIMARY KEY,
            product_name TEXT,
            price REAL,
            product_image TEXT,
            quantity INTEGER
          )
        ''');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS orders(
            order_id TEXT PRIMARY KEY,
            products TEXT,
            total_amount REAL,
            order_date TEXT,
            order_status TEXT
          )
        ''');
      },
    );
  }
}