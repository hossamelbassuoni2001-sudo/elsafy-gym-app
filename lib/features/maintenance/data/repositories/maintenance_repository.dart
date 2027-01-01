import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../expenses/data/models/expense.dart';
import '../models/equipment_item.dart';
import '../models/maintenance_log.dart';

abstract class MaintenanceRepository {
  Stream<List<EquipmentItem>> watchEquipment();
  Stream<List<MaintenanceLog>> watchLogsForEquipment(String equipmentId);

  Future<void> addEquipment({
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  });

  Future<void> updateEquipment({
    required EquipmentItem existing,
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  });

  Future<void> logMaintenance({
    required EquipmentItem equipment,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    required EquipmentStatus newStatus,
    required String recordedBy,
  });
}

class FirebaseMaintenanceRepository implements MaintenanceRepository {
  FirebaseMaintenanceRepository(this._firestore);

  final FirebaseFirestore _firestore;

  EquipmentItem _equipmentFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['nextServiceDate', 'updatedAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return EquipmentItem.fromJson(data);
  }

  MaintenanceLog _logFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['performedAt', 'nextServiceDate', 'createdAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return MaintenanceLog.fromJson(data);
  }

  @override
  Stream<List<EquipmentItem>> watchEquipment() {
    return _firestore
        .collection(FirestoreCollections.equipment)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_equipmentFromDoc).toList();
      list.sort((a, b) => a.name.compareTo(b.name));
      return list;
    });
  }

  @override
  Stream<List<MaintenanceLog>> watchLogsForEquipment(String equipmentId) {
    return _firestore
        .collection(FirestoreCollections.maintenanceLogs)
        .where('equipmentId', isEqualTo: equipmentId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_logFromDoc).toList();
      list.sort((a, b) => b.performedAt.compareTo(a.performedAt));
      return list;
    });
  }

  @override
  Future<void> addEquipment({
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationFailure('Equipment name is required.');
    }
    final ref = _firestore.collection(FirestoreCollections.equipment).doc();
    await ref.set({
      'id': ref.id,
      'name': name.trim(),
      'brand': brand.trim(),
      'status': status.value,
      'nextServiceDate':
          nextServiceDate != null ? Timestamp.fromDate(nextServiceDate) : null,
      'notes': notes.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateEquipment({
    required EquipmentItem existing,
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationFailure('Equipment name is required.');
    }
    await _firestore
        .collection(FirestoreCollections.equipment)
        .doc(existing.id)
        .update({
      'name': name.trim(),
      'brand': brand.trim(),
      'status': status.value,
      'nextServiceDate':
          nextServiceDate != null ? Timestamp.fromDate(nextServiceDate) : null,
      'notes': notes.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> logMaintenance({
    required EquipmentItem equipment,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    required EquipmentStatus newStatus,
    required String recordedBy,
  }) async {
    if (cost < 0) {
      throw const ValidationFailure('Cost cannot be negative.');
    }

    final batch = _firestore.batch();
    final logRef =
        _firestore.collection(FirestoreCollections.maintenanceLogs).doc();
    String? linkedExpenseId;

    if (cost > 0) {
      final expRef = _firestore.collection(FirestoreCollections.expenses).doc();
      linkedExpenseId = expRef.id;
      batch.set(expRef, {
        'id': expRef.id,
        'category': ExpenseCategory.maintenance.value,
        'amount': cost,
        'date': Timestamp.fromDate(performedAt),
        'note': '${equipment.name}: ${description.trim()}',
        'linkedMaintenanceId': logRef.id,
        'createdBy': recordedBy,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }

    batch.set(logRef, {
      'id': logRef.id,
      'equipmentId': equipment.id,
      'equipmentName': equipment.name,
      'description': description.trim(),
      'cost': cost,
      'performedAt': Timestamp.fromDate(performedAt),
      'nextServiceDate':
          nextServiceDate != null ? Timestamp.fromDate(nextServiceDate) : null,
      'linkedExpenseId': linkedExpenseId,
      'recordedBy': recordedBy,
      'createdAt': FieldValue.serverTimestamp(),
    });

    final eqRef =
        _firestore.collection(FirestoreCollections.equipment).doc(equipment.id);
    batch.update(eqRef, {
      'status': newStatus.value,
      'nextServiceDate':
          nextServiceDate != null ? Timestamp.fromDate(nextServiceDate) : null,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }
}

class UnconfiguredMaintenanceRepository implements MaintenanceRepository {
  @override
  Stream<List<EquipmentItem>> watchEquipment() => Stream.value(const []);

  @override
  Stream<List<MaintenanceLog>> watchLogsForEquipment(String equipmentId) =>
      Stream.value(const []);

  @override
  Future<void> addEquipment({
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> updateEquipment({
    required EquipmentItem existing,
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> logMaintenance({
    required EquipmentItem equipment,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    required EquipmentStatus newStatus,
    required String recordedBy,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }
}

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredMaintenanceRepository();
  }
  return FirebaseMaintenanceRepository(FirebaseFirestore.instance);
});
