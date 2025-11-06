import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String name;
  final String nim;
  final String email;

  const ProfilePage({required this.name, required this.nim, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil Mahasiswa')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(tag: 'avatar-hero', child: CircleAvatar(radius: 60, backgroundImage: AssetImage('lib/assets/avatar_student.jpg'))),
            SizedBox(height: 18),
            Text(name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('NIM: $nim'),
            SizedBox(height: 6),
            Text('Email: $email'),

            SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(label: Text('Prodi: Informatika')),
                SizedBox(width: 10),
                Chip(label: Text('Semester: 5')),
              ],
            ),

            SizedBox(height: 22),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('No. HP'),
                      subtitle: Text('+62 812 3456 7890'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.location_on),
                      title: Text('Alamat'),
                      subtitle: Text('Pati, Jawa Tengah'),
                    ),
                  ],
                ),
              ),
            ),

            Spacer(),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back),
                    label: Text('Kembali ke Dashboard'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
