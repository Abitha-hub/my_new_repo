import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../models/customer_model.dart';

class DBHelper {
  static Database? _db;

Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

    Future<Database> initDb() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "app.db");

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }


void _onCreate(Database db, int version) {
    db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        dob TEXT,
        nationality TEXT,
        photo TEXT
      )
    ''');
  }

   Future<int> insertCustomer(Customer customer) async {
    final dbClient = await db;
    return await dbClient.insert('customers', customer.toMap());
   }

 Future<List<Customer>> getCustomers() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('customers');
    return maps.map((e) => Customer.fromMap(e)).toList();
  }

Future<int> updateCustomer(Customer customer) async {
    final dbClient = await db;
    return await dbClient.update(
      'customers',
      customer.toMap(),
      where: 'id = ?',
      whereArgs: [customer.id],
    );
  }

   Future<int> deleteCustomer(int id) async {
    final dbClient = await db;
    return await dbClient.delete('customers', where: 'id = ?', whereArgs: [id]);
  }
}

