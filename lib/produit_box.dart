// lib/produit_box.dart

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'produit.dart';
import 'produit_detail.dart'; // Importe le nouvel écran de détail

class ProduitBox extends StatelessWidget {
  final Produit produit; // Accepte un objet Produit
  final Function(bool?)? onChanged;
  final Function(BuildContext)? delProduit;

  const ProduitBox({
    super.key,
    required this.produit, // Changé
    this.onChanged,
    this.delProduit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Slidable(
        // ... (ActionPane pour la suppression, comme dans l'atelier 1)
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: delProduit,
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(45),
            ),
          ],
        ),
        // Le GestureDetector gère le clic pour les détails
        child: GestureDetector(
          onTap: () {
            // Navigation vers la page de détail
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProduitDetailScreen(produit: produit),
              ),
            );
          },
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.yellow, // Garde le style de l'atelier 1
              borderRadius: BorderRadius.circular(45),
            ),
            child: Row(
              children: [
                // Affiche la photo
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  // ClipRRect pour arrondir les coins de l'image
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(35.0),
                    child: Image.network(
                      produit.photo,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      // Gestion des erreurs de chargement d'image
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 100,
                        height: 100,
                        color: Colors.grey,
                        child: Icon(Icons.broken_image, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                // Expanded pour que le texte prenne la place restante
                Expanded(
                  child: Text(
                    produit.libelle, // Affiche le libellé
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                // Checkbox pour la sélection
                Checkbox(
                  value:
                      produit.estSelectionne, // Utilise la propriété de l'objet
                  onChanged: onChanged,
                ),
                const SizedBox(width: 10), // Un peu d'espace
              ],
            ),
          ),
        ),
      ),
    );
  }
}
