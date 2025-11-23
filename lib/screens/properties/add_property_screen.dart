import 'package:flutter/material.dart';

class AddPropertyScreen extends StatelessWidget {
  const AddPropertyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Propiedad')),
      body: const Center(
        child: Text('Formulario multi-step para agregar propiedad'),
      ),
    );
  }
}
