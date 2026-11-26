import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pr_crud_103022400035/model/Barang.dart';
import 'package:pr_crud_103022400035/presentation/controller/barang_controller.dart';

class BarangPage extends StatefulWidget {
  const BarangPage({super.key});

  @override
  State<BarangPage> createState() => _BarangPageState();
}

class _BarangPageState extends State<BarangPage> {
  final controller = Get.find<BarangController>();

  final namaController = TextEditingController();
  final hargaController = TextEditingController();
  final stokController = TextEditingController();

  int? selectedId;
  bool isSaving = false;

  void resetForm() {
    namaController.clear();
    hargaController.clear();
    stokController.clear();

    setState(() {
      selectedId = null;
    });
  }

  Future<void> simpanBarang() async {
    final nama = namaController.text.trim();
    final harga = int.tryParse(hargaController.text);
    final stok = int.tryParse(stokController.text);

    if (nama.isEmpty ||
        harga == null ||
        stok == null ||
        harga < 0 ||
        stok < 0) {
      Get.snackbar(
        "Error",
        "Masukkan data barang dengan benar",
        backgroundColor: Colors.red,
      );

      return;
    }

    final barang = Barang(id: selectedId, nama: nama, harga: harga, stok: stok);

    setState(() {
      isSaving = true;
    });

    bool success;

    if (selectedId == null) {
      success = await controller.tambahBarang(barang);
    } else {
      success = await controller.updateBarang(barang);
    }

    if (!mounted) return;

    setState(() {
      isSaving = false;
    });

    if (success) {
      resetForm();
    }
  }

  void editBarang(Barang barang) {
    namaController.text = barang.nama;
    hargaController.text = barang.harga.toString();
    stokController.text = barang.stok.toString();

    setState(() {
      selectedId = barang.id;
    });
  }

  Future<void> konfirmasiHapus(Barang barang) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Hapus Barang"),
          content: Text("Apakah Anda yakin ingin menghapus ${barang.nama}?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Hapus"),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      await controller.hapusBarang(barang.id!);

      if (mounted && selectedId == barang.id) {
        resetForm();
      }
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    hargaController.dispose();
    stokController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Barang Home"),
        actions: [
          IconButton(
            onPressed: () => controller.getBarang(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              selectedId == null ? "Tambah Barang" : "Edit Barang",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Barang",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Harga Barang",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: stokController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Stok Barang",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: isSaving ? null : simpanBarang,
                    child: Text(
                      selectedId == null ? "Tambah Barang" : "Update Barang",
                    ),
                  ),
                ),

                if (selectedId != null)
                  TextButton(
                    onPressed: isSaving ? null : resetForm,
                    child: const Text("Batal"),
                  ),
              ],
            ),

            const Divider(),

            const Text(
              "Daftar Barang",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: Obx(() {
                if (controller.listBarang.isEmpty) {
                  return const Center(child: Text("Belum ada data"));
                }

                return ListView.builder(
                  itemCount: controller.listBarang.length,
                  itemBuilder: (context, index) {
                    final barang = controller.listBarang[index];

                    return Card(
                      child: ListTile(
                        title: Text(barang.nama),
                        subtitle: Text(
                          "Harga: Rp ${barang.harga}\n"
                          "Stok: ${barang.stok}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: isSaving
                                  ? null
                                  : () => editBarang(barang),
                              icon: const Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              onPressed: isSaving
                                  ? null
                                  : () => konfirmasiHapus(barang),
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
