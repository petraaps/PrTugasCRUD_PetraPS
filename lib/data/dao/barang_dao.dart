import 'package:pr_crud_103022400035/data/database/db_helper.dart';
import 'package:pr_crud_103022400035/model/Barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required DbHelper dbHelper}) : _dbHelper = dbHelper;

  static const _table = DbHelper.tableBarang;

  // CREATE
  Future<int> insert(Barang barang) async {
    final db = await _dbHelper.database;

    final data = barang.toMap();
    data.remove('id');

    return db.insert(_table, data);
  }

  // READ ALL
  Future<List<Barang>> getAll() async {
    final db = await _dbHelper.database;

    final barang = await db.query(_table, orderBy: 'nama DESC');

    return barang.map(Barang.fromMap).toList();
  }

  // READ BY ID
  Future<Barang?> getById(int id) async {
    final db = await _dbHelper.database;

    final result = await db.query(_table, where: 'id = ?', whereArgs: [id]);

    if (result.isEmpty) {
      return null;
    }

    return Barang.fromMap(result.first);
  }

  // UPDATE
  Future<int> update(Barang barang) async {
    final db = await _dbHelper.database;

    final data = barang.toMap();
    data.remove('id');

    return db.update(_table, data, where: 'id = ?', whereArgs: [barang.id]);
  }

  // DELETE
  Future<int> delete(int id) async {
    final db = await _dbHelper.database;

    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
