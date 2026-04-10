import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FormProdukShopee(),
    );
  }
}

class FormProdukShopee extends StatefulWidget {
  const FormProdukShopee({super.key});

  @override
  State<FormProdukShopee> createState() => _FormProdukShopeeState();
}

class _FormProdukShopeeState extends State<FormProdukShopee> {
  final kodeController = TextEditingController();
  final namaController = TextEditingController();
  final hargaController = TextEditingController();

  void simpanProduk() {
    String kode = kodeController.text.trim();
    String nama = namaController.text.trim();
    String harga = hargaController.text.trim();

    if (kode.isEmpty || nama.isEmpty || harga.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field harus diisi!")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailProduk(
          kode: kode,
          nama: nama,
          harga: harga,
        ),
      ),
    );
  }

  @override
  void dispose() {
    kodeController.dispose();
    namaController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Produk"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: kodeController,
              decoration: const InputDecoration(labelText: "Kode Produk"),
            ),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Produk"),
            ),
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpanProduk,
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailProduk extends StatelessWidget {
  final String kode;
  final String nama;
  final String harga;

  const DetailProduk({
    super.key,
    required this.kode,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Kode: $kode"),
            Text("Nama: $nama"),
            Text("Harga: Rp $harga"),
          ],
        ),
      ),
    );
  }
}
