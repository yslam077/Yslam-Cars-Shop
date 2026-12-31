import 'package:flutter/material.dart';

class MyCheckbox extends StatelessWidget {
  const MyCheckbox({
    super.key,
    required this.ontap,
    required this.title,
    this.subtitle,
    required this.value,
    this.image,
    this.icon,
  });

  final ValueChanged<bool> ontap;
  final bool value;
  final String title;
  final String? subtitle;
  final String? image;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD4AF37);

    return SwitchListTile(
      value: value,
      onChanged: ontap,
      //islenende renki
      activeThumbColor: gold,
      //actiw bolanda we withvalues prozracny bolmagy ucin
      activeTrackColor: gold.withValues(alpha: 0.35),
      //border we togalagyn renki ocika
      inactiveThumbColor: Colors.white54,
      //ici ocika renki
      inactiveTrackColor: Colors.white12,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      //secondary munda leading bolup gidyar
      secondary: image != null
          ? CircleAvatar(radius: 20, backgroundImage: AssetImage(image!))
          : icon != null
          ? Icon(icon, color: gold, size: 24)
          : null,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            )
          : null,
    );
  }
}
