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
      return Text('categoirya tapylmady');
    }
    //cep tarapy
    final selected = widget.categories[selectedIndex];
    // childern children gorkezya yok bolsa categoriyan ozuni
    final rightSeleceted = selected.hasChildren
        ? selected.children
        : [selected];
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: ListView.builder(
            //categoriyan sanyny alyan ance sanakdygyny
            itemCount: widget.categories.length,
            itemBuilder: (BuildContext context, int index) {
              //categoriyalary alyar hemsini
              final cat = widget.categories[index];
              //saylanany aktiw edmek ucin
              final isSelected = index == selectedIndex;
              //basylanda sag tarapy tazelap gorkezyar
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Card(
                  color: isSelected ? Colors.blueAccent : Colors.white,
                  child: Padding(
                    padding: EdgeInsets.all(12),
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
            itemCount: rightSeleceted.length,
            itemBuilder: (BuildContext context, int index) {
              final item = rightSeleceted[index];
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
                    padding: EdgeInsets.all(12),
                    child: Text(item.name, style: TextStyle(fontSize: 16)),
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
