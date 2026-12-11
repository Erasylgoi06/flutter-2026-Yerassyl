import 'package:flutter/material.dart';
import 'models/book.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});
  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _pages = TextEditingController();
  final _year = TextEditingController();

  @override
  void dispose() {
    for (final controller in [_title, _author, _pages, _year]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _save() {
    // The form is mounted while its Save button is available.
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop(Book(
        title: _title.text.trim(),
        author: _author.text.trim(),
        pages: int.parse(_pages.text.trim()),
        year: int.tryParse(_year.text.trim()),
      ));
    }
  }

  String? _validatePages(String? value) {
    final n = int.tryParse((value ?? '').trim());
    return n == null || n <= 0 ? 'A whole number above 0' : null;
  }

  String? _validateYear(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) return null;
    final n = int.tryParse(raw);
    return n == null || n < 1450 || n > DateTime.now().year
        ? 'Enter a year from 1450 to ${DateTime.now().year}'
        : null;
  }

  Widget _field(String label, TextEditingController controller,
          String? Function(String?) validator,
          {bool number = false, bool last = false}) =>
      TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        validator: validator,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        textInputAction: last ? TextInputAction.done : TextInputAction.next,
        onFieldSubmitted: last ? (_) => _save() : null,
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Add book')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _field(
                    'Title',
                    _title,
                    (v) => (v ?? '').trim().length < 2
                        ? 'Title is too short'
                        : null),
                _field('Author', _author,
                    (v) => (v ?? '').trim().isEmpty ? 'Enter an author' : null),
                _field('Pages', _pages, _validatePages, number: true),
                _field('Year (optional)', _year, _validateYear,
                    number: true, last: true),
                const SizedBox(height: 24),
                FilledButton(onPressed: _save, child: const Text('Save')),
              ],
            ),
          ),
        ),
      );
}
