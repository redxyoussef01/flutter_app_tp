// lib/produits_list.dart

import 'package:flutter/material.dart';
import 'add_produit.dart'; // Modifié
import 'produit.dart';
import 'produit_box.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  // Contrôleurs pour le dialogue d'ajout
  final _libelleController = TextEditingController();
  final _descController = TextEditingController();
  final _prixController = TextEditingController();
  final _photoController = TextEditingController();

  // Liste d'objets de type Produit
  List<Produit> listeProduits = [
    Produit(
      libelle: "1 Produit",
      description: "Description du produit 1",
      prix: 10.99,
      photo: "https://via.placeholder.com/150/FF0000/FFFFFF?Text=Produit1",
    ),
    Produit(
      libelle: "2 Produit",
      description: "Description du produit 2",
      prix: 12.50,
      photo: "https://via.placeholder.com/150/00FF00/FFFFFF?Text=Produit2",
      estSelectionne: true,
    ), // L'ancien 'true' [cite: 61]
    Produit(
      libelle: "3 Produit",
      description: "Description du produit 3",
      prix: 8.75,
      photo: "https://via.placeholder.com/150/0000FF/FFFFFF?Text=Produit3",
    ),
  ];

  // Met à jour la sélection du produit
  void onChanged(bool? value, int index) {
    setState(() {
      listeProduits[index].estSelectionne = value ?? false;
    });
  }

  // Supprime un produit de la liste
  void delProduit(int index) {
    setState(() {
      listeProduits.removeAt(index);
    });
  }

  // Ouvre le dialogue d'ajout de produit
  void addProduit() {
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          libelleController: _libelleController,
          descController: _descController,
          prixController: _prixController,
          photoController: _photoController,
          onAdd: saveProduit,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // Enregistre le nouveau produit
  void saveProduit() {
    setState(() {
      // Crée un nouvel objet Produit
      listeProduits.add(
        Produit(
          libelle: _libelleController.text,
          description: _descController.text,
          prix:
              double.tryParse(_prixController.text) ??
              0.0, // Gère les erreurs de saisie
          photo: _photoController.text.isNotEmpty
              ? _photoController.text
              : "https://via.placeholder.com/150/CCCCCC/FFFFFF?Text=Nouveau", // Image par défaut
        ),
      );

      // Vide les contrôleurs
      _libelleController.clear();
      _descController.clear();
      _prixController.clear();
      _photoController.clear();
    });
    Navigator.of(context).pop(); // Ferme le dialogue
  }

  // N'oubliez pas de disposer les contrôleurs
  @override
  void dispose() {
    _libelleController.dispose();
    _descController.dispose();
    _prixController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produits")),
      // Bouton flottant pour ajouter
      floatingActionButton: FloatingActionButton(
        onPressed: addProduit,
        child: const Icon(Icons.add),
      ),
      // Corps avec la ListView
      body: ListView.builder(
        itemCount: listeProduits.length,
        itemBuilder: (context, index) {
          final produit = listeProduits[index]; // Récupère l'objet produit
          return ProduitBox(
            produit: produit, // Passe l'objet Produit entier
            onChanged: (value) => onChanged(value, index),
            delProduit: (context) => delProduit(index),
          );
        },
      ),
    );
  }
}
