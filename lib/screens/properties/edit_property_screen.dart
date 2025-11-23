import 'package:flutter/material.dart';

class EditPropertyScreen extends StatelessWidget {
  final String propertyId;
  const EditPropertyScreen({Key? key, required this.propertyId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Propiedad')),
      body: const Center(child: Text('Formulario de editar propiedad')),
    );
  }
}
