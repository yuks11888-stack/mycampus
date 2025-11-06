import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'grades_page.dart';
import 'schedule_page.dart';
import '../widgets/menu_card.dart';

class DashboardPage extends StatefulWidget {
  final String name;
  final String nim;
  final String email;

  const DashboardPage({required this.name, required this.nim, required this.email});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNotif() {
    final snack = SnackBar(content: Text('Belum ada notifikasi, ${widget.name} 😄'));
    ScaffoldMessenger.of(context).showSnackBar(snack);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MyCampus'),
        actions: [
          IconButton(onPressed: _showNotif, icon: Icon(Icons.notifications)),
        ],
      ),
      body: FadeTransition(
        opacity: _fade,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(radius: 28, backgroundImage: AssetImage('lib/assets/avatar_student.jpg')),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Halo, ${widget.name}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        SizedBox(height: 4),
                        Text('${widget.email}', style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset('lib/assets/banner_campus.jpg', height: 140, width: double.infinity, fit: BoxFit.cover),
              ),

              SizedBox(height: 16),

              Text('Menu Cepat', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),

              // Grid menu dengan efek interaktif
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                  children: [
                    MenuCard(
                      icon: Icons.person,
                      label: 'Profil',
                      onTap: () {
                        Navigator.push(context, _createRoute(ProfilePage(name: widget.name, nim: widget.nim, email: widget.email)));
                      },
                    ),
                    MenuCard(
                      icon: Icons.school,
                      label: 'Nilai',
                      onTap: () {
                        Navigator.push(context, _createRoute(GradesPage()));
                      },
                    ),
                    MenuCard(
                      icon: Icons.calendar_today,
                      label: 'Jadwal',
                      onTap: () {
                        Navigator.push(context, _createRoute(SchedulePage()));
                      },
                    ),
                    MenuCard(icon: Icons.library_books, label: 'Perpustakaan', onTap: () {}),
                    MenuCard(icon: Icons.chat, label: 'Chat Dosen', onTap: () {}),
                    MenuCard(icon: Icons.settings, label: 'Pengaturan', onTap: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: Offset(0.0, 0.2), end: Offset.zero).chain(CurveTween(curve: Curves.ease));
        return SlideTransition(position: animation.drive(tween), child: FadeTransition(opacity: animation, child: child));
      },
    );
  }
}
