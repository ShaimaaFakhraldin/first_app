import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class SqlDatabaseManger {
  static late Database database;
  static String tableName = 'Test';
  static String columnOne = 'name';
  static String columnTwo = 'age';
  static String columnThree = 'job';

  // initialize database
  static void initDatabase() async {
    final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    final String path = "${appDocumentsDir.absolute.path}/my_database.db";
    // open the database
    database = await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute(
          'CREATE TABLE $tableName (id INTEGER PRIMARY KEY, $columnOne TEXT, $columnTwo INTEGER, $columnThree REAL)',
        );
      },
    );
  }

  /// create data
  static Future<void> insertData(Map<String , dynamic> map) async {

  await  database.insert(tableName, {
      columnOne: map[columnOne],
      columnTwo: map[columnTwo],
      columnThree: map[columnThree],
    });
  }

  /// read data
  Future<List<Map<String ,dynamic>>> readLineData(String id ) async {
    final line = await database.query(
      tableName,
      limit: 1,
      where: 'id= ?',
      whereArgs: [id],
    );

    final map = await database.rawQuery(
        "SELECT * FROM $tableName WHERE id = ?",[id]
    );
     return line ;

  }
  /// read data
  Future<List<Map<String ,dynamic>>> readAllData() async {
    final all = await database.query(
      tableName,
    );
    final map = await database.rawQuery(
        "SELECT * FROM $tableName "
    );
     return all;
  }

  /// update data
  void updateData(Map<String ,dynamic> newData) async {
      database.update(tableName,newData ,where:  'id = ?' , whereArgs: [newData['id']]);
  }

  /// delete data
  void deleteData(String id) async {
      database.delete(tableName , where: 'id = ?' , whereArgs: [id]);
  }
  void dropTable() async {
      database.delete(tableName);

  }
}
