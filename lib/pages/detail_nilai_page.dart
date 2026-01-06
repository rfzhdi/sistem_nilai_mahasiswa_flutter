import 'package:flutter/material.dart';
import '../models/nilai_matakuliah.dart';

class DetailNilaiPage extends StatelessWidget {
  final NilaiMatakuliah nilai;

  const DetailNilaiPage({super.key, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Database'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _nilaiItem('Tugas 1', nilai.tugas1),
                _nilaiItem('Tugas 2', nilai.tugas2),
                _nilaiItem('Tugas 3', nilai.tugas3),
                _nilaiItem('Kuis', nilai.kuis),
                _nilaiItem('UTS', nilai.uts),
                _nilaiItem('UAS', nilai.uas),

                const Divider(height: 24),

                _nilaiItem(
                  'Rata-rata',
                  nilai.rataRata.toStringAsFixed(2),
                  isBold: true,
                ),
                _nilaiItem(
                  'Nilai Huruf',
                  nilai.nilaiHuruf,
                  isBold: true,
                ),
                _nilaiItem(
                  'Angka Mutu',
                  nilai.angkaMutu,
                  isBold: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _nilaiItem(String label, dynamic value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value.toString(),
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
