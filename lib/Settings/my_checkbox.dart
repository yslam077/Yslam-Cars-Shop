import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyCheckbox extends StatelessWidget {
  const MyCheckbox({
    super.key,
    required this.ontap,
    required this.title,
    required this.subtitle,
    required this.value,
  });
  final Function(bool value) ontap;
  final bool value;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      title: Text(title),
      subtitle: Text(subtitle),
      onChanged: ontap
    );
  }
}
