import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Mahasiswa {
  String nama;
  int umur;
  String jurusan;

  Mahasiswa({
    required this.nama,
    required this.umur,
    required this.jurusan,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Data Mahasiswa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MahasiswaPage(),
    );
  }
}

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  final List<Mahasiswa> daftarMahasiswa = [];

  // Controller input
  final TextEditingController namaController = TextEditingController();
  final TextEditingController umurController = TextEditingController();
  final TextEditingController jurusanController = TextEditingController();

  void tambahMahasiswa() {
    String nama = namaController.text;
    String umurText = umurController.text;
    String jurusan = jurusanController.text;

    if (nama.isNotEmpty && umurText.isNotEmpty && jurusan.isNotEmpty) {
      setState(() {
        daftarMahasiswa.add(
          Mahasiswa(
            nama: nama,
            umur: int.tryParse(umurText) ?? 0,
            jurusan: jurusan,
          ),
        );
      });

      // Kosongkan input setelah simpan
      namaController.clear();
      umurController.clear();
      jurusanController.clear();
    }
  }

  void hapusMahasiswa(int index) {
    setState(() {
      daftarMahasiswa.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manajemen Data Mahasiswa"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input Form
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Mahasiswa",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: umurController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Umur",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: jurusanController,
              decoration: const InputDecoration(
                labelText: "Jurusan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: tambahMahasiswa,
              child: const Text("Tambah Mahasiswa"),
            ),
            const SizedBox(height: 20),

            // Daftar Mahasiswa
            Expanded(
              child: daftarMahasiswa.isEmpty
                  ? const Center(
                      child: Text("Belum ada data mahasiswa."),
                    )
                  : ListView.builder(
                      itemCount: daftarMahasiswa.length,
                      itemBuilder: (context, index) {
                        final mhs = daftarMahasiswa[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.person),
                            title: Text(mhs.nama),
                            subtitle:
                                Text("Umur: ${mhs.umur}, Jurusan: ${mhs.jurusan}"),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => hapusMahasiswa(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
