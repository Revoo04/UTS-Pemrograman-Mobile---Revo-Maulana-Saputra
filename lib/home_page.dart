import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final int feedbackCount;
  final Function(BuildContext) onNavigateToForm;
  final Function(BuildContext) onNavigateToList;
  final Function(BuildContext) onNavigateToAbout;

  const HomePage({
    super.key,
    required this.feedbackCount,
    required this.onNavigateToForm,
    required this.onNavigateToList,
    required this.onNavigateToAbout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda Feedback Kampus'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo_uin.png',
                    height: 80,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Flutter Campus Feedback',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kuesioner Kepuasan Mahasiswa UIN STS Jambi',
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            ElevatedButton.icon(
              onPressed: () {
                onNavigateToForm(context);
              },
              icon: const Icon(Icons.edit_document),
              label: const Text('Isi Formulir Feedback'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: feedbackCount > 0
                  ? () {
                onNavigateToList(context);
              }
                  : null,
              icon: const Icon(Icons.list_alt),
              label: Text('Lihat Daftar Feedback ($feedbackCount)'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 16),

            OutlinedButton.icon(
              onPressed: () {
                onNavigateToAbout(context);
              },
              icon: const Icon(Icons.info_outline),
              label: const Text('Tentang Aplikasi'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                "Coding adalah seni memecahkan masalah dengan logika dan kreativitas.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}