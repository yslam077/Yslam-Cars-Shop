import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({
    super.key,
    required this.title,
    required this.icon,
    required this.trailingIcon,
    required this.onTap,
    this.image,
  });
  final String title;
  final IconData icon;
  final IconData trailingIcon;
  final VoidCallback onTap;
  final String? image;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: Icon(trailingIcon),
      leading: image != null ? Image.asset(image!) : Icon(icon),
      onTap: onTap,
    );
  }
}
