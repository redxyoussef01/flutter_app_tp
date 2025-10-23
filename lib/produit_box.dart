// Add this import at the top of the file
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter/material.dart'; // (You should already have this)

class ProduitBox extends StatelessWidget {
  final String nomProduit;
  final bool selProduit;
  final Function(bool?)? onChanged;

  // 1. Add the new delProduit attribute [cite: 198, 199]
  final Function(BuildContext context)? delProduit;

  // 2. Update the constructor to include delProduit [cite: 200, 205]
  const ProduitBox({
    super.key, // [cite: 201]
    required this.nomProduit, // [cite: 202]
    this.selProduit = false, // [cite: 203]
    this.onChanged, // [cite: 204]
    this.delProduit, // [cite: 205]
  });

  // 3. Replace the entire 'build' method with this new version [cite: 226]
  @override
  Widget build(BuildContext context) {
    return Padding(
      // [cite: 227]
      padding: const EdgeInsets.all(10.0), // [cite: 228]
      child: Slidable(
        // [cite: 197, 228]
        endActionPane: ActionPane(
          // [cite: 207, 211, 229]
          motion: const StretchMotion(), // [cite: 212, 231]
          children: [
            // [cite: 213, 232]
            SlidableAction(
              // [cite: 214, 233]
              onPressed: delProduit, // [cite: 215, 235]
              icon: Icons.delete, // [cite: 216, 236]
              backgroundColor: Colors.red, // [cite: 217, 237]
              borderRadius: BorderRadius.circular(45), // [cite: 238]
            ),
          ],
        ),
        child: Container(
          // [cite: 239]
          decoration: BoxDecoration(
            // [cite: 240]
            color: Colors.yellow, // [cite: 241]
            borderRadius: BorderRadius.circular(45), // [cite: 242]
          ),
          height: 120, // [cite: 243]
          child: Row(
            // [cite: 244]
            children: [
              // [cite: 245]
              Checkbox(value: selProduit, onChanged: onChanged), // [cite: 246]
              Text(nomProduit), // [cite: 246]
            ],
          ),
        ),
      ),
    );
  }
}
