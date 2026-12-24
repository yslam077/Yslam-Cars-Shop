import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DeleteWidget extends StatelessWidget {
  const DeleteWidget({
    super.key,
    required this.title,
    required this.yes,
    required this.no,
  });
  final String title;
  final VoidCallback yes;
  final VoidCallback no;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      content: const Text('Pozmalymy?'),
      actions: [
        TextButton(onPressed: no, child: const Text('Ýok')),
        FilledButton(onPressed: yes, child: const Text('Howa')),
      ],
    );
  }
}
