import 'package:cloud_firestore/cloud_firestore.dart';

class PropertiesRecord {
  final DocumentReference? reference;
  final String? properttyid;
  final double price;
  final double seguro;
  final double? cleaningFee;
  final double taxRate;
  final int cuantoselacantidadpermitida;

  PropertiesRecord({
    this.reference,
    this.properttyid,
    this.price = 1000.0,
    this.seguro = 500.0,
    this.cleaningFee = 100.0,
    this.taxRate = 14.0,
    this.cuantoselacantidadpermitida = 6,
  });
}

class TripsRecord {
  final String? tripId;
  final DateTime? tripBeginDate;
  final DateTime? tripEndDate;
  final int guests;

  TripsRecord({
    this.tripId,
    this.tripBeginDate,
    this.tripEndDate,
    this.guests = 2,
  });
}

class NotificationsRecord {
  // Empty
}

class AdminRecord {
  final bool descuentosavilable;
  final List<String>? descuentos;

  AdminRecord({this.descuentosavilable = true, this.descuentos});
}

class AmenititiesRecord {
  // Empty
}

Stream<List<AdminRecord>> queryAdminRecord({bool singleRecord = false}) {
  return Stream.value([
    AdminRecord(descuentos: ['CODE123', 'WELCOME20'])
  ]);
}

Stream<List<AmenititiesRecord>> queryAmenititiesRecord({
  required Function(dynamic) queryBuilder,
  bool singleRecord = false,
}) {
  return Stream.value([AmenititiesRecord()]);
}
