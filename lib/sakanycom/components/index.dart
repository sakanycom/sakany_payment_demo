import 'package:flutter/material.dart';
import '../../backend/backend.dart';

class DescuentoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Text('Descuento Widget Placeholder'));
  }
}

class InstapayWidget extends StatelessWidget {
  final TripsRecord tripref;
  final PropertiesRecord propertyref;
  const InstapayWidget({required this.tripref, required this.propertyref});

  @override
  Widget build(BuildContext context) {
    return Container(height: 200, color: Colors.white, child: Center(child: Text('Instapay Payment')));
  }
}

class PaymentcardWidget extends StatelessWidget {
  final TripsRecord tripref;
  final PropertiesRecord propertyref;
  const PaymentcardWidget({required this.tripref, required this.propertyref});

  @override
  Widget build(BuildContext context) {
    return Container(height: 200, color: Colors.white, child: Center(child: Text('Card Payment')));
  }
}

class VodafoneWidget extends StatelessWidget {
  final TripsRecord tripref;
  final PropertiesRecord propertyref;
  const VodafoneWidget({required this.tripref, required this.propertyref});

  @override
  Widget build(BuildContext context) {
    return Container(height: 200, color: Colors.white, child: Center(child: Text('Vodafone Cash Payment')));
  }
}
