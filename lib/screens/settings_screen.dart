import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushAlerts = true;
  bool biometrics = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Uygulama Ayarları'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: Text('Anlık Bildirimler'),
              subtitle: Text('Sipariş ve durum bildirimleri'),
              value: pushAlerts,
              onChanged: (v) => setState(() => pushAlerts = v),
            ),
            SwitchListTile(
              title: Text('Face ID / Parmak İzi'),
              subtitle: Text('Açılışta biyometrik doğrulama iste'),
              value: biometrics,
              onChanged: (v) => setState(() => biometrics = v),
            ),
            SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/'),
              child: Text('Ana Ekrana Dön'),
            ),
          ],
        ),
      ),
    );
  }
}
