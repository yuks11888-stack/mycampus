import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  final List<Map<String, String>> _schedule = [
    {'hari': 'Senin', 'keterangan': 'Pemrograman Mobile - 10:00'},
    {'hari': 'Rabu', 'keterangan': 'Basis Data - 13:00'},
    {'hari': 'Jumat', 'keterangan': 'Grafika Komputer - 08:00'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Jadwal Kuliah')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _schedule.length,
        itemBuilder: (context, i) {
          final s = _schedule[i];
          return Card(
            elevation: 2,
            child: ListTile(
              leading: Icon(Icons.calendar_today),
              title: Text(s['hari']!),
              subtitle: Text(s['keterangan']!),
            ),
          );
        },
      ),
    );
  }
}
