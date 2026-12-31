import 'package:flutter/material.dart';

class Appbar extends StatefulWidget {
  const Appbar({
    super.key,
    required this.icon,
    required this.title,
    required this.onBack,
  });
  final IconData icon;
  final String title;
  final VoidCallback? onBack;

  @override
  State<Appbar> createState() => _AppbarState();
}

class _AppbarState extends State<Appbar> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
