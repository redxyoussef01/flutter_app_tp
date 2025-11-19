import 'package:flutter/material.dart';
import 'dao/produit_repository.dart';
import 'data/base.dart';
import 'produit_box.dart';
import 'add_produit_form.dart';

class ProduitsList extends StatelessWidget {
  final ProduitRepository produitDAO;

  const ProduitsList({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Produits'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AddProduitForm(produitDAO: produitDAO);
            },
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<ProduitsTableData>>(
        stream: produitDAO.watchAllProduits(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }

          final produits = snapshot.data ?? [];

          if (produits.isEmpty) {
            return const Center(
              child: Text(
                'Aucun produit disponible',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              return ProduitBox(
                produit: produits[index],
                produitDAO: produitDAO,
              );
            },
          );
        },
      ),
    );
  }
}
