import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/database_helper.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_fields.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_model.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';
import 'package:sqflite/sqflite.dart';

@injectable
class AudioItemHelper {
  final DatabaseHelper _instance = DatabaseHelper.instance;

  Future<AudioItem> insertAudioItem(AudioItemModel audioItem) async {
    final db = await _instance.database;
    await db.insert(PlayListFields.tableName, audioItem.toMap());
    return audioItem;
  }

  Future<void> insertAudioItems(List<AudioItemModel> audioItems) async {
    final db = await _instance.database;
    final batch = db.batch();

    for (var audioItem in audioItems) {
      batch.insert(
        PlayListFields.tableName,
        audioItem.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<AudioItemModel> read(int id) async {
    final db = await _instance.database;
    final maps = await db.query(
      PlayListFields.tableName,
      columns: PlayListFields.values,
      where: '${PlayListFields.id} = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return AudioItemModel.fromMap(maps.first);
    } else {
      throw Exception('ID $id not found');
    }
  }

  Future<List<AudioItemModel>> readAll() async {
    final db = await _instance.database;
    const orderBy = '${PlayListFields.position} ASC';
    final result = await db.query(PlayListFields.tableName, orderBy: orderBy);
    return result.map((json) => AudioItemModel.fromMap(json)).toList();
  }

  Future<int> update(AudioItemModel model) async {
    final db = await _instance.database;
    log("item position ${model.position}");
    return db.update(
      PlayListFields.tableName,
      model.toMap(),
      where: '${PlayListFields.id} = ?',
      whereArgs: [model.id],
    );
  }

  Future<int> delete(String id) async {
    final db = await _instance.database;
    return await db.delete(
      PlayListFields.tableName,
      where: '${PlayListFields.id} = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteAll() async {
    final db = await _instance.database;
    return await db.delete(PlayListFields.tableName);
  }

  Future close() async {
    final db = await _instance.database;
    db.close();
  }
}
