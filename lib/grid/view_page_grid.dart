import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({
    super.key,
    required this.widget,
    required this.onTapType,
  });
  final Widget? widget;
  final VoidCallback onTapType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: widget!,);
  }
}
