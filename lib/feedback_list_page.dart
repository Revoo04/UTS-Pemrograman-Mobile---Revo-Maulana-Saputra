import 'package:flutter/material.dart';
import 'package:flutter_campus_feedback/feedback_detail_page.dart';
import 'package:flutter_campus_feedback/model/feedback_item.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> feedbackItems;
  final Function(FeedbackItem) onDelete;

  const FeedbackListPage({
    super.key,
    required this.feedbackItems,
    required this.onDelete,
  });

  IconData _getFeedbackIcon(String jenisFeedback) {
    switch (jenisFeedback) {
      case 'Apresiasi':
        return Icons.thumb_up_alt_rounded;
      case 'Saran':
        return Icons.lightbulb_rounded;
      case 'Keluhan':
        return Icons.warning_amber_rounded;
      default:
        return Icons.comment_rounded;
    }
  }

  Color _getFeedbackIconColor(String jenisFeedback, BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    switch (jenisFeedback) {
      case 'Apresiasi':
        return Colors.green;
      case 'Saran':
        return Colors.blue;
      case 'Keluhan':
        return colors.error;
      default:
        return colors.onSurface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Feedback Mahasiswa'),
      ),
      body: feedbackItems.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_rounded, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Belum Ada Feedback',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: feedbackItems.length,
        itemBuilder: (context, index) {
          final item = feedbackItems[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 10.0, horizontal: 16.0),
              leading: Icon(
                _getFeedbackIcon(item.jenisFeedback),
                color: _getFeedbackIconColor(item.jenisFeedback, context),
                size: 32,
              ),
              title: Text(
                item.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.fakultas),
                  Text('Nilai Kepuasan: ${item.nilaiKepuasan.round()} / 5'),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              isThreeLine: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FeedbackDetailPage(
                      item: item,
                      onDelete: onDelete,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}