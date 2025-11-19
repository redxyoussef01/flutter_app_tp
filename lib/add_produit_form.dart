import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import 'package:file_picker/file_picker.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'dao/produit_repository.dart';
import 'data/base.dart';
import 'utils/image_helper.dart';

class AddProduitForm extends StatefulWidget {
  final ProduitRepository produitDAO;

  const AddProduitForm({super.key, required this.produitDAO});

  @override
  State<AddProduitForm> createState() => _AddProduitFormState();
}

class _AddProduitFormState extends State<AddProduitForm> {
  final _formKey = GlobalKey<FormState>();
  final _libelleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _prixController = TextEditingController();
  final _photoController = TextEditingController();
  Uint8List? _pickedBytes;
  String? _pickedPath;

  Future<void> _pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result == null) return;
    final file = result.files.first;
    if (kIsWeb) {
      final bytes = file.bytes;
      if (bytes != null) {
        final mime =
            file.extension != null ? 'image/${file.extension}' : 'image/png';
        final dataUrl = 'data:$mime;base64,${base64Encode(bytes)}';
        setState(() {
          _pickedBytes = bytes;
          _photoController.text = dataUrl;
        });
      }
    } else {
      final path = file.path;
      if (path != null) {
        setState(() {
          _pickedPath = path;
          _photoController.text = path;
        });
      }
    }
  }

  @override
  void dispose() {
    _libelleController.dispose();
    _descriptionController.dispose();
    _prixController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  Future<void> _addProduit() async {
    if (_formKey.currentState!.validate()) {
      final produit = ProduitsTableCompanion(
        libelle: drift.Value(_libelleController.text),
        description: drift.Value(_descriptionController.text),
        prix: drift.Value(double.parse(_prixController.text)),
        photo: drift.Value(_photoController.text),
      );

      await widget.produitDAO.insertProduit(produit);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Produit ajouté avec succès'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _libelleController,
                decoration: const InputDecoration(
                  labelText: 'Libellé',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.label),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un libellé';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prixController,
                decoration: const InputDecoration(
                  labelText: 'Prix (DH)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un prix';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Veuillez entrer un nombre valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Preview
                  Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[200],
                    child: _pickedBytes != null
                        ? Image.memory(_pickedBytes!, fit: BoxFit.cover)
                        : (_photoController.text.isNotEmpty
                            ? (_photoController.text.startsWith('data:') ||
                                    _photoController.text.startsWith('http')
                                ? Image.network(_photoController.text,
                                    fit: BoxFit.cover)
                                : imageFromPath(_photoController.text,
                                    fit: BoxFit.cover))
                            : const Icon(Icons.image, size: 40)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _pickImage,
                          icon: const Icon(Icons.upload_file),
                          label: const Text('Choisir une image'),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _photoController,
                          decoration: const InputDecoration(
                            labelText: 'Photo (chemin ou data URL)',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Veuillez sélectionner une image';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: _addProduit,
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
