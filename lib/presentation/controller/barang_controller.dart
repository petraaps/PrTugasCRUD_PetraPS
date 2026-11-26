import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pr_crud_103022400035/data/repo/barang_repo.dart';
import 'package:pr_crud_103022400035/model/Barang.dart';

class BarangController extends GetxController {
  final BarangRepo repo;

  BarangController({required this.repo});

  var listBarang = <Barang>[].obs;

  @override
  void onReady() {
    super.onReady();
    getBarang();
  }

  // READ
  Future<void> getBarang() async {
    try {
      listBarang.value = await repo.getAll();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error. $e",
        backgroundColor: Colors.red,
      );
    }
  }

  // CREATE
  Future<bool> tambahBarang(Barang barang) async {
    try {
      await repo.insert(barang);
      await getBarang();

      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil ditambahkan",
        backgroundColor: Colors.green,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error. $e",
        backgroundColor: Colors.red,
      );

      return false;
    }
  }

  // UPDATE
  Future<bool> updateBarang(Barang barang) async {
    try {
      final result = await repo.update(barang);

      if (result == 0) {
        Get.snackbar("Error", "Barang tidak ditemukan");
        return false;
      }

      await getBarang();

      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil diubah",
        backgroundColor: Colors.green,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error. $e",
        backgroundColor: Colors.red,
      );

      return false;
    }
  }

  // DELETE
  Future<void> hapusBarang(int id) async {
    try {
      final result = await repo.delete(id);

      if (result == 0) {
        Get.snackbar("Error", "Barang tidak ditemukan");
        return;
      }

      await getBarang();

      Get.snackbar(
        "Success",
        "Data barang berhasil dihapus",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error. $e",
        backgroundColor: Colors.red,
      );
    }
  }
}