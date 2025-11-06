import 'package:flutter/material.dart';

class GradesPage extends StatelessWidget {
  final List<Map<String, String>> _grades = [
    {'mata_kuliah': 'Algoritma & Struktur Data', 'nilai': 'A'},
    {'mata_kuliah': 'Pemrograman Mobile', 'nilai': 'A-'},
    {'mata_kuliah': 'Basis Data', 'nilai': 'B+'},
    {'mata_kuliah': 'Grafika Komputer', 'nilai': 'A'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nilai Saya')),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: _grades.length,
        separatorBuilder: (context, i) => SizedBox(height: 8),
        itemBuilder: (context, i) {
          final g = _grades[i];
          return Card(
            elevation: 2,
            child: ListTile(
              leading: Icon(Icons.book),
              title: Text(g['mata_kuliah']!),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(g['nilai']!, style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          );
        },
      ),
    );
  }
}
