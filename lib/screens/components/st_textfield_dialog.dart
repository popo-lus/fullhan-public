import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class StTextfieldDialog extends ConsumerWidget {
  StTextfieldDialog({
    required this.topText,
    required this.labelText,
    required this.hintText,
    required this.regExp,
    required this.onSubmitted,
    this.initialValue,
    super.key,
  });

  final String topText;
  final String labelText;
  final String hintText;
  final String regExp;
  final String? initialValue;
  final Function(String?) onSubmitted;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? inputText;
    return AlertDialog(
      title: Text(
        topText,
        style: const TextStyle(fontSize: 18),
      ),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: TextFormField(
          initialValue: initialValue,
          validator: (value) {
            final RegExp icsRegex = RegExp(regExp);
            if (!icsRegex.hasMatch(value!)) {
              return '有効なURLを入力してください';
            }
            return null;
          },
          onChanged: (value) {
            inputText = value;
          },
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: labelText,
            hintText: hintText,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context); // dialog閉じる
          },
          child: const Text('キャンセル'),
        ),
        TextButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              onSubmitted(inputText);
            }
          },
          child: const Text('決定'),
        ),
      ],
    );
  }
}
