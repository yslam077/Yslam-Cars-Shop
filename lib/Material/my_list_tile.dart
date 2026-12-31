import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({
    super.key,
    required this.title,
    this.icon,
    this.trailingIcon,
    required this.onTap,
    this.image,
  });

  final String title;
  final IconData? icon;
  final IconData? trailingIcon;
  final VoidCallback onTap;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: image != null
          ? CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(image!),
            )
          : icon != null
              ? Icon(icon, color: const Color(0xFFD4AF37), size: 24)
              : null,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      trailing: trailingIcon != null
          ? Icon(
              trailingIcon,
              size: 24,
              color: const Color(0xFFD4AF37),
            )
          : null,
      onTap: onTap,
    );
  }
}