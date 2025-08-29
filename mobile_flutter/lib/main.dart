import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppStore Mini',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String _role = 'client';

  Future<void> _login() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('role', _role);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(role: _role)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("AppStore Mini", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 40),
            TextField(controller: _usernameController, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Role: "),
                Radio(value: 'client', groupValue: _role, onChanged: (v) => setState(() => _role = v!)),
                Text("Client"),
                SizedBox(width: 20),
                Radio(value: 'admin', groupValue: _role, onChanged: (v) => setState(() => _role = v!)),
                Text("Admin"),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: Text("Login"),
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String role;

  HomeScreen({required this.role});

  final apps = [
    {'name': 'Free Fire', 'category': 'Game', 'rating': 4.5, 'size': '370 MB', 'image': 'https://via.placeholder.com/100'},
    {'name': 'Roblox', 'category': 'Game', 'rating': 4.7, 'size': '120 MB', 'image': 'https://via.placeholder.com/100'},
    {'name': 'Duolingo', 'category': 'Aplikasi', 'rating': 4.8, 'size': '80 MB', 'image': 'https://via.placeholder.com/100'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AppStore Mini")),
      body: ListView.builder(
        itemCount: apps.length,
        itemBuilder: (ctx, i) {
          var app = apps[i];
          return ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(app['image']!)),
            title: Text(app['name']!),
            subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("${app['category']} • ${app['size']}"),
              Row(children: [Icon(Icons.star, size: 14, color: Colors.amber), Text("${app['rating']}")]),
            ]),
            trailing: ElevatedButton(onPressed: () {}, child: Text("Instal")),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(app: app))),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.videogame_asset), label: "Game"),
          BottomNavigationBarItem(icon: Icon(Icons.phone_android), label: "Aplikasi"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Telusuri"),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Penawaran"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Map app;

  DetailScreen({required this.app});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(app['name'])),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 40, backgroundImage: NetworkImage(app['image'])),
                SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(app['name'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("Developer: Garena International"),
                    Text("Pembelian dalam aplikasi"),
                  ]),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text("⭐ ${app['rating']} • ${app['size']} • 100 jt+ unduhan"),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Download dimulai..."))),
              child: Text("Instal"),
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
            ),
            SizedBox(height: 20),
            Text("Deskripsi: Game battle royale seru dengan grafis HD dan mode tim 4 orang."),
          ],
        ),
      ),
    );
  }
}
