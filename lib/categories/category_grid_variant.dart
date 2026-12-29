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
  int selectedIndex = 0; // saylanan cepdaki

  @override
  Widget build(BuildContext context) {
    if (widget.categories.isEmpty) {
      return const Center(child: Text('Kategoritya tapylmady'));
    }

    final selected = widget.categories[selectedIndex];
    final rightList = selected.hasChildren ? selected.children : [selected];

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: ListView.builder(
            itemCount: widget.categories.length,
            itemBuilder: (context, index) {
              final cat = widget.categories[index];
              final isSelected = index == selectedIndex;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Card(
                  color: isSelected ? Colors.blueAccent : Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      cat.name,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Expanded(
          flex: 7,
          child: ListView.builder(
            itemCount: rightList.length,
            itemBuilder: (context, index) {
              final item = rightList[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryDetailPage(model: item),
                    ),
                  );
                },
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      item.name,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
