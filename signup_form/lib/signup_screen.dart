import 'package:flutter/material.dart';

import 'summary_card.dart';

// Demo practice slots; 16:00–16:50 is the student's actual slot.
const groups = [
  '12:00–12:50',
  '13:00–13:50',
  '14:00–14:50',
  '15:00–15:50',
  '16:00–16:50',
];

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _date = TextEditingController();
  final _emailFocus = FocusNode();
  String? _group;
  DateTime? _birth;
  bool _agreed = false;
  bool _done = false;

  @override
  void dispose() {
    for (final controller in [_name, _email, _password, _confirm, _date]) {
      controller.dispose();
    }
    _emailFocus.dispose();
    super.dispose();
  }

  void _unfocus(PointerDownEvent event) =>
      FocusManager.instance.primaryFocus?.unfocus();

  String? _validateEmail(String? value) {
    final text = (value ?? '').trim();
    final at = text.indexOf('@');
    final dot = text.indexOf('.', at + 1);
    return at > 0 && dot > at + 1 && dot < text.length - 1
        ? null
        : 'Email looks wrong';
  }

  Future<void> _pickBirth() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birth ?? DateTime(now.year - 20, 1, 1),
      firstDate: DateTime(1950),
      lastDate: now,
    );
    if (picked == null || mounted == false) return;
    setState(() {
      _birth = picked;
      _date.text =
          '${picked.day.toString().padLeft(2, '0')}.${picked.month.toString().padLeft(2, '0')}.${picked.year}';
    });
  }

  void _submit() {
    if (_formKey.currentState?.validate() == true) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() => _done = true);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Account created')));
    }
  }

  void _startOver() {
    setState(() {
      for (final controller in [_name, _email, _password, _confirm, _date]) {
        controller.clear();
      }
      _group = null;
      _birth = null;
      _agreed = false;
      _done = false;
    });
  }

  Widget _form() => Form(
    key: _formKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          key: const Key('name'),
          controller: _name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: (v) =>
              (v ?? '').trim().length < 2 ? 'Name is too short' : null,
          textInputAction: TextInputAction.next,
          onFieldSubmitted: (_) => _emailFocus.requestFocus(),
          onTapOutside: _unfocus,
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('email'),
          controller: _email,
          focusNode: _emailFocus,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'name@kbtu.kz',
          ),
          validator: _validateEmail,
          keyboardType: TextInputType.emailAddress,
          autocorrect: false,
          textInputAction: TextInputAction.next,
          onTapOutside: _unfocus,
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('password'),
          controller: _password,
          decoration: const InputDecoration(
            labelText: 'Password',
            helperText: 'At least 8 characters',
          ),
          obscureText: true,
          textInputAction: TextInputAction.next,
          validator: (v) =>
              (v ?? '').length < 8 ? 'Password is too short' : null,
          onChanged: (_) => setState(() {}),
          onTapOutside: _unfocus,
        ),
        Text('${_password.text.length} of 8'),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('confirm'),
          controller: _confirm,
          decoration: const InputDecoration(labelText: 'Confirm password'),
          obscureText: true,
          textInputAction: TextInputAction.done,
          validator: (v) => (v ?? '').isEmpty || v != _password.text
              ? 'Passwords do not match'
              : null,
          onFieldSubmitted: (_) {
            if (_agreed) _submit();
          },
          onTapOutside: _unfocus,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          key: const Key('group'),
          initialValue: _group,
          decoration: const InputDecoration(labelText: 'Group'),
          items: [
            for (final group in groups)
              DropdownMenuItem(value: group, child: Text(group)),
          ],
          onChanged: (value) => setState(() => _group = value),
          validator: (g) => g == null ? 'Choose a group' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('birth'),
          controller: _date,
          readOnly: true,
          decoration: const InputDecoration(
            labelText: 'Date of birth',
            suffixIcon: Icon(Icons.calendar_today),
          ),
          onTap: _pickBirth,
          onTapOutside: _unfocus,
          validator: (_) => _birth == null ? 'Choose a date' : null,
        ),
        CheckboxListTile(
          title: const Text('I agree to the rules'),
          value: _agreed,
          onChanged: (value) => setState(() => _agreed = value ?? false),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _agreed ? _submit : null,
          child: const Text('Sign up'),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sign up')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _done
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SummaryCard(
                  name: _name.text.trim(),
                  email: _email.text.trim(),
                  group: _group ?? '',
                  birthDate: _date.text,
                ),
                TextButton(
                  onPressed: _startOver,
                  child: const Text('Start over'),
                ),
              ],
            )
          : _form(),
    ),
  );
}
