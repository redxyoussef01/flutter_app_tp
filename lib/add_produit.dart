import 'package:flutter/material.dart';

class AddProduit extends StatelessWidget {
  // Contrôleurs pour tous les champs
  final TextEditingController libelleController;
  final TextEditingController descController;
  final TextEditingController prixController;
  final TextEditingController photoController;

  final void Function()? onAdd;
  final void Function()? onCancel;

  const AddProduit({
    super.key,
    required this.libelleController,
    required this.descController,
    required this.prixController,
    required this.photoController,
    required this.onAdd,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Ajouter un produit"),
      // Utilise SingleChildScrollView pour éviter les problèmes de débordement du clavier
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: libelleController,
              decoration: const InputDecoration(labelText: "Libellé"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            TextField(
              controller: prixController,
              decoration: const InputDecoration(labelText: "Prix"),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            TextField(
              controller: photoController,
              decoration: const InputDecoration(labelText: "URL Photo"),
            ),
          ],
        ),
      ),
      // Utilise 'actions' pour les boutons, c'est la convention
      actions: [
        MaterialButton(onPressed: onCancel, child: const Text("Cancel")),
        MaterialButton(onPressed: onAdd, child: const Text("Add")),
      ],
    );
  }
}
