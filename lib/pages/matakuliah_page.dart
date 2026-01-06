import 'package:flutter/material.dart';
import '../models/nilai_matakuliah.dart';
import 'package:sistem_nilai_mahasiswa/pages/detail_nilai_page.dart';

class MataKuliahPage extends StatelessWidget {
  final int semester;

  const MataKuliahPage({super.key, required this.semester});

  List<NilaiMatakuliah> getNilaiSemester() {
    if (semester == 1) {
      return [
        NilaiMatakuliah(
          namaMatkul: 'Algoritma dan Pemrograman',
          tugas1: 80,
          tugas2: 85,
          tugas3: 90,
          kuis: 75,
          uts: 88,
          uas: 92,
        ),
        NilaiMatakuliah(
          namaMatkul: 'Matematika Diskrit',
          tugas1: 78,
          tugas2: 80,
          tugas3: 82,
          kuis: 70,
          uts: 75,
          uas: 80,
        ),
      ];
    } else {
      return [
        NilaiMatakuliah(
          namaMatkul: 'Struktur Data',
          tugas1: 85,
          tugas2: 88,
          tugas3: 90,
          kuis: 80,
          uts: 86,
          uas: 89,
        ),
        NilaiMatakuliah(
          namaMatkul: 'Basis Data',
          tugas1: 90,
          tugas2: 92,
          tugas3: 88,
          kuis: 85,
          uts: 90,
          uas: 94,
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final nilaiList = getNilaiSemester();

    return Scaffold(
      appBar: AppBar(
        title: Text('Mata Kuliah Semester $semester'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: nilaiList.length,
        itemBuilder: (context, index) {
          final nilai = nilaiList[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                nilai.namaMatkul,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Rata-rata: ${nilai.rataRata.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 14),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailNilaiPage(nilai: nilai)));
              },
            ),
          );
        },
      ),
    );
  }
}
