import 'package:pr_crud_103022400035/data/dao/barang_dao.dart';
import 'package:pr_crud_103022400035/model/Barang.dart';

abstract class BarangRepo {
  Future<List<Barang>> getAll();

  Future<Barang?> getById(int id);

  Future<int> insert(Barang barang);

  Future<int> update(Barang barang);

  Future<int> delete(int id);
}

class BarangRepoImpl implements BarangRepo {
  final BarangDao dao;

  BarangRepoImpl({required this.dao});

  @override
  Future<List<Barang>> getAll() {
    return dao.getAll();
  }

  @override
  Future<Barang?> getById(int id) {
    return dao.getById(id);
  }

  @override
  Future<int> insert(Barang barang) {
    return dao.insert(barang);
  }

  @override
  Future<int> update(Barang barang) {
    return dao.update(barang);
  }

  @override
  Future<int> delete(int id) {
    return dao.delete(id);
  }
}
