import 'package:flutter/material.dart';

import '../../domain/models/categorie.dart';

class CategorieListeDefaultWidget extends StatefulWidget {
  ///
  const CategorieListeDefaultWidget({
    Key? key,
    this.defaultSelectedCategorie,
    required this.onSelectionChanged,
  }) : super(key: key);

  final ValueChanged<Categorie?> onSelectionChanged;
  final Categorie? defaultSelectedCategorie;

  @override
  CategorieListeDefaultWidgetState createState() =>
      CategorieListeDefaultWidgetState();
}

class CategorieListeDefaultWidgetState
    extends State<CategorieListeDefaultWidget> {
  ///
  Categorie? selectedCategorie;

  ///
  List<Map<String, dynamic>> categorieChoise = [];

  @override
  void initState() {
    super.initState();
    setState(() {
      selectedCategorie = widget.defaultSelectedCategorie;
      categorieChoise =
          Categorie.defaultListe.map<Map<String, dynamic>>((categorie) {
        return {
          "categorie": categorie,
          "isSelect": selectedCategorie == categorie ? true : false,
        };
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: categorieChoise.map<Widget>((categorie) {
          return CheckboxListTile(
            title: Text(
              "${categorie["categorie"].label}",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            value: true,
            onChanged: (bool? value) {},
          );
        }).toList(),
      ),
    );
  }
}
