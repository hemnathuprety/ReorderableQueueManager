import 'dart:async';

import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_fields.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = '$databasePath/play_list_item.db';
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
      onUpgrade: _onUpgrade,
    );
  }

  FutureOr<void> _onUpgrade(db, oldVersion, newVersion) async {}

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
        CREATE TABLE ${PlayListFields.tableName} (
          ${PlayListFields.id} ${PlayListFields.idType},
          ${PlayListFields.title} ${PlayListFields.titleType},
          ${PlayListFields.status} ${PlayListFields.statusType},
          ${PlayListFields.position} ${PlayListFields.positionType}
        )
      ''');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
