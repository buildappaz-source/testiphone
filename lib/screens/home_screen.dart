import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tapCount = 3;
  bool syncEnabled = true;
  String noteText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CrossPlatform · Flutter'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Flutter Material 3 Başlangıç', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  SizedBox(height: 6),
                  SizedBox(height: 12),
                  Text('Etkileşim Sayacı: $tapCount', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(width: 8),
                    ],
                  ),
                  SizedBox(height: 8),
                ],
              ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(color: Color(0xFFE0F2FE), borderRadius: BorderRadius.circular(12)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kapsayıcı Alan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF0369A1))),
                ],
              ),
            ),
            FilledButton(
              onPressed: () {
                setState(() => tapCount++);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Sayaç artırıldı!')),
                            );
              },
              child: Text('Artır (+1)'),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/settings');
              },
              child: Text('Ayarlara Git'),
            ),
            SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                labelText: 'Hızlı Not Ekle',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 8),
            SwitchListTile(
              title: Text('Bulut Senkronizasyonu durumunu guncelle'),
              subtitle: Text('Değişiklikleri iOS ve Android arasında eşitle'),
              value: syncEnabled,
              onChanged: (v) {},
            ),
            Text('Tek kod tabanından Android ve iOS için yerel performanslı arayüzler geliştirin.', style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Ana Sayfa'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Ayarlar'),
        ],
      ),
    );
  }
}
