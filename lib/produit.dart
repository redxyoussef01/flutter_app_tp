// lib/produit.dart

class Produit {
  String libelle;
  String description;
  double prix;
  String photo; // Ceci sera une URL vers une image
  bool estSelectionne;

  // 1. Votre constructeur principal (inchangé)
  Produit({
    required this.libelle,
    required this.description,
    required this.prix,
    required this.photo,
    this.estSelectionne = false, // Par défaut, un produit n'est pas sélectionné
  });

  // 2. NOUVEAU: Un constructeur nommé pour créer un produit "vide"
  // Inspiré par Name.empty() de votre PDF
  Produit.empty()
    : libelle = '',
      description = '',
      prix = 0.0,
      photo = '', // Ou une URL d'image par défaut
      estSelectionne = false;

  // 3. NOUVEAU: Une méthode pour "créer" une copie
  // Permet de copier un produit en modifiant certaines valeurs
  Produit copyWith({
    String? libelle,
    String? description,
    double? prix,
    String? photo,
    bool? estSelectionne,
  }) {
    return Produit(
      libelle: libelle ?? this.libelle,
      description: description ?? this.description,
      prix: prix ?? this.prix,
      photo: photo ?? this.photo,
      estSelectionne: estSelectionne ?? this.estSelectionne,
    );
  }
}
