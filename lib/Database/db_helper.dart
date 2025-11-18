import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';
import 'package:pas_mobile_11pplg1_22/Models/fakestore_model.dart';
// String title;
// double price;
// String description;
// Category category;
// String image;
// Rating rating;
// bool isDone;

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'store_list.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE stores(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            price REAL,
            description TEXT,
            category TEXT,
            image TEXT,
            rating TEXT,
            isDone BOOLEAN DEFAULT 0
          )
        ''');
      },
    );
  }

  Future<int> insertStore(FakeStore store) async {
    final client = await db;
    return await client.insert('stores', {
      'id': store.id,
      'title': store.title,
      'price': store.price,
      'description': store.description,
      'category': categoryValues.reverse[store.category],
      'image': store.image,
      'rating': json.encode(store.rating.toJson()),
      'isDone': store.isDone ? 1 : 0,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<FakeStore>> getStore() async {
    final client = await db;
    final maps = await client.query('stores', orderBy: 'id DESC');

    return maps
        .map(
          (map) => FakeStore(
            id: map['id'] as int,
            title: map['title'] as String,
            price: map['price'] as double,
            category: categoryValues.map[map['category']]!,
            description: map['description'] as String,
            image: map['image'] as String,
            rating: Rating.fromJson(json.decode(map['rating'] as String)),
            isDone: (map['isDone'] as int) == 1,
          ),
        )
        .toList();
  }

  Future<int> updateTodo(FakeStore store) async {
    final client = await db;
    return await client.update(
      'todos',
      {
        'title': store.title,
        'price': store.price,
        'description': store.description,
        'category': store.category,
        'image': store.image,
        'rating': store.rating,
        'isDone': store.isDone ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [store.id],
    );
  }

  Future<int> deleteStore(int id) async {
    final client = await db;
    return await client.delete('stores', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> closeDb() async {
    final client = await db;
    await client.close();
  }
}
