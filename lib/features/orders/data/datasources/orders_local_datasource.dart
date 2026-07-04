import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:ecomerceapp/core/constants/app_constants.dart';
import 'package:ecomerceapp/features/orders/data/model/order_model.dart';
import 'package:ecomerceapp/core/database/database_helper.dart';


abstract class OrdersLocalDataSource {
  Future<void> createOrder(OrderModel order);
  Future<List<OrderModel>> getOrders();
}

class OrdersLocalDataSourceImpl implements OrdersLocalDataSource {
  static Database? _database;
   Future<Database> get database async => DatabaseHelper.database;


  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), AppConstants.dbName);
    return openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: (db, version) async {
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

  @override
  Future<void> createOrder(OrderModel order) async {
    final db = await database;
    await db.insert(
      'orders',
      order.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    final db = await database;
    final maps = await db.query(
      'orders',
      orderBy: 'order_date DESC',
    );
    return maps.map((e) => OrderModel.fromMap(e)).toList();
  }
}