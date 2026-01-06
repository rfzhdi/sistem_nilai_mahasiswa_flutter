import 'package:flutter/material.dart';

import 'matakuliah_page.dart';

class SemesterPage extends StatelessWidget {
  const SemesterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Semester'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SemesterCard(
              semester: 1,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MataKuliahPage(semester: 1),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            SemesterCard(
              semester: 2,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MataKuliahPage(semester: 2),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SemesterCard extends StatelessWidget {
  final int semester;
  final VoidCallback onTap;

  const SemesterCard({
    super.key,
    required this.semester,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Text(
                'Semester $semester',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }
}