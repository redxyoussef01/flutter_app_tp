import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

List listProduits = [
  ["Produit 1", false],
  ["Produit 2", false],
  ["Produit 3", false],
  ["Produit 4", false],
];

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  late final TextEditingController nomController;
  void cancelSave() {
    nomController.clear();
    Navigator.of(context).pop();
  }

  void delProduit(int index) {
    // [cite: 248]
    setState(() {
      // [cite: 249]
      listProduits.removeAt(index); // [cite: 250]
    });
  }

  @override
  void initState() {
    super.initState();
    nomController = TextEditingController();
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }

  void onChanged(bool? valeur, int index) {
    setState(() {
      listProduits[index][1] = valeur;
    });
  }

  void saveProduits() {
    setState(() {
      listProduits.add([nomController.text, false]);
      nomController.clear();
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Produits')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddProduit(
                nomController: nomController,
                onAdd: saveProduits,
                onCancel: cancelSave,
              );
            },
          );
        },
        // Action pour ajouter un produit
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: listProduits.length,
        itemBuilder: (context, index) {
          return Card(
            child: ProduitBox(
              nomProduit: listProduits[index][0],
              selProduit: listProduits[index][1],
              onChanged: (valeur) => onChanged(valeur, index),
              delProduit: (context) => delProduit(index),
            ),
          );
        },
      ),
    );
  }
}
