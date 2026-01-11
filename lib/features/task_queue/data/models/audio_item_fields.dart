class PlayListFields {
  static const String tableName = 'play_list';
  static const String idType = 'TEXT PRIMARY KEY';
  static const String titleType = 'TEXT';
  static const String positionType = 'DOUBLE';
  static const String statusType = 'INTEGER';

  static const String id = '_id';
  static const String title = 'title';
  static const String status = 'status';
  static const String position = 'position';

  static const List<String> values = [id, title, position, status];
}
