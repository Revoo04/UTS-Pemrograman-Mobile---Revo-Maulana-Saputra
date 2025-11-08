import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final Function(bool) onToggleTheme;
  final bool isDarkMode;

  const AboutPage({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  Widget _buildProfileItem(BuildContext context, IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Card(
                elevation: 0,
                color: Theme.of(context).colorScheme.surfaceVariant,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/logo_uin.png',
                        height: 100,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'UIN Sulthan Thaha Saifuddin Jambi',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'Program Studi Sistem Informasi',
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            _buildProfileItem(
              context,
              Icons.book_rounded,
              'Mata Kuliah',
              'Pemrograman Mobile (Mobile Programming)',
            ),
            _buildProfileItem(
              context,
              Icons.person_rounded,
              'Dosen Pengampu',
              'Ahmad Nasukha, S.Hum., M.S.I',
            ),
            _buildProfileItem(
              context,
              Icons.code_rounded,
              'Pengembang',
              'Revo Maulana Saputra (701230002)',
            ),
            _buildProfileItem(
              context,
              Icons.calendar_today_rounded,
              'Tahun Akademik',
              '2025/2026 Ganjil',
            ),

            const Divider(height: 32),

            SwitchListTile(
              title: const Text('Mode Gelap', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Ubah tema aplikasi'),
              value: isDarkMode,
              onChanged: onToggleTheme,
              secondary: Icon(
                isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}