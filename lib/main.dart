import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'data/base.dart';
import 'dao/produit_repository.dart';
import 'produits_list.dart';

late final ProduitRepository produitRepository;

void main() {
  if (kIsWeb) {
    produitRepository = createProduitRepository();
  } else {
    final database = ProduitsDatabase();
    produitRepository = createProduitRepository(database: database);
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),
      home: ProduitsList(produitDAO: produitRepository),
    );
  }
}
