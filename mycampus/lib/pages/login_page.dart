import 'package:flutter/material.dart';
import '../pages/dashboard_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _errorNim;
  String? _errorPass;
  late AnimationController _animController;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: Duration(milliseconds: 800));
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _nimController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    setState(() {
      _errorNim = _nimController.text.isEmpty ? 'NIM tidak boleh kosong' : null;
      _errorPass = _passwordController.text.isEmpty ? 'Password tidak boleh kosong' : null;
    });

    if (_errorNim == null && _errorPass == null) {
      // Simulasi login sukses -> pindah ke Dashboard
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        transitionDuration: Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: DashboardPage(
            name: 'Fadli Anwar',
            nim: _nimController.text.isEmpty ? '215520000' : _nimController.text,
            email: (_nimController.text.isEmpty ? '215520000' : _nimController.text) + '@student.upgris.ac.id',
          ),
        ),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: FadeTransition(
            opacity: _fadeIn,
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Hero(
                      tag: 'logo-hero',
                      child: Image.asset('lib/assets/logo_campus.jpg', height: 100),
                    ),
                    SizedBox(height: 18),
                    Text('Selamat Datang di MyCampus', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),
                    Text('Aplikasi informasi kampus untuk mahasiswa Informatika', textAlign: TextAlign.center),

                    SizedBox(height: 28),

                    TextField(
                      controller: _nimController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'NIM / Username',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: Colors.white,
                        errorText: _errorNim,
                      ),
                    ),

                    SizedBox(height: 12),

                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: Colors.white,
                        errorText: _errorPass,
                      ),
                    ),

                    SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _login,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 14.0),
                              child: Text('Login', style: TextStyle(fontSize: 16)),
                            ),
                            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _nimController.text = '215520123';
                          _passwordController.text = 'password123';
                        });
                      },
                      child: Text('Isi contoh akun demo'),
                    ),

                    SizedBox(height: 6),
                    Text('MyCampus • by Fadli Anwar', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
