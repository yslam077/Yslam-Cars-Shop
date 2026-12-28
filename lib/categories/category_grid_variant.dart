import 'package:flutter/material.dart';
import 'package:project2/categories/category_detail_page.dart';
import 'package:project2/data/category_model.dart';

class CategoryGridVariant extends StatefulWidget {
  const CategoryGridVariant({super.key, required this.categories});
  final List<CategoryModel> categories;

  @override
  State<CategoryGridVariant> createState() => _CategoryGridVariantState();
}

class _CategoryGridVariantState extends State<CategoryGridVariant> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.categories.isEmpty) {
      return const Center(child: Text('Нет категорий'));
    }

    final selected = widget.categories[selectedIndex];
    final rightList = selected.hasChildren ? selected.children : [selected];

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: ListView(
            children: [
              for (int i = 0; i < widget.categories.length; i++)
                ListTile(
                  title: Text(widget.categories[i].name),
                  selected: i == selectedIndex,
                  onTap: () => setState(() => selectedIndex = i),
                ),
            ],
          ),
        ),
        Expanded(
          flex: 7,
          child: ListView(
            children: [
              for (final item in rightList)
                ListTile(
                  title: Text(item.name),
                  onTap: () {
                    debugPrint('нажал: ${item.name}');
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CategoryDetailPage(model: item),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }
}