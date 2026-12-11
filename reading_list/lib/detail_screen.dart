import 'package:flutter/material.dart';
import 'models/book.dart';

enum BookAction { toggleRead, delete }

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});
  final Book book;

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text("Delete '${book.title}'?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      Navigator.of(context).pop(BookAction.delete);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Book details')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
            ListTile(title: const Text('Author'), subtitle: Text(book.author)),
            ListTile(
                title: const Text('Pages'), subtitle: Text('${book.pages}')),
            ListTile(
                title: const Text('Year'),
                subtitle: Text(book.year?.toString() ?? 'Year unknown')),
            ListTile(
                title: const Text('Status'),
                subtitle: Text(book.read ? 'Read' : 'Unread')),
            FilledButton(
                onPressed: () =>
                    Navigator.of(context).pop(BookAction.toggleRead),
                child: Text(book.read ? 'Mark as unread' : 'Mark as read')),
            OutlinedButton(
                onPressed: () => _delete(context), child: const Text('Delete')),
          ],
        ),
      );
}
