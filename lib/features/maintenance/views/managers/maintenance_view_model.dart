import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/equipment_item.dart';
import '../../data/models/maintenance_log.dart';
import '../../data/repositories/maintenance_repository.dart';

final equipmentListProvider =
    StreamProvider.autoDispose<List<EquipmentItem>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(maintenanceRepositoryProvider).watchEquipment();
});

final equipmentLogsProvider =
    StreamProvider.autoDispose.family<List<MaintenanceLog>, String>(
        (ref, equipmentId) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref
      .watch(maintenanceRepositoryProvider)
      .watchLogsForEquipment(equipmentId);
});

sealed class MaintenanceActionState {
  const MaintenanceActionState();
}

final class MaintenanceIdle extends MaintenanceActionState {
  const MaintenanceIdle();
}

final class MaintenanceSubmitting extends MaintenanceActionState {
  const MaintenanceSubmitting();
}

final class MaintenanceSuccess extends MaintenanceActionState {
  const MaintenanceSuccess();
}

final class MaintenanceError extends MaintenanceActionState {
  const MaintenanceError(this.error);
  final AppException error;
}

class MaintenanceViewModel extends Notifier<MaintenanceActionState> {
  @override
  MaintenanceActionState build() => const MaintenanceIdle();

  Future<bool> addEquipment({
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    state = const MaintenanceSubmitting();
    try {
      await ref.read(maintenanceRepositoryProvider).addEquipment(
            name: name,
            brand: brand,
            status: status,
            nextServiceDate: nextServiceDate,
            notes: notes,
          );
      state = const MaintenanceSuccess();
      return true;
    } on AppException catch (e) {
      state = MaintenanceError(e);
      return false;
    } catch (e) {
      state = MaintenanceError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<bool> updateEquipment({
    required EquipmentItem existing,
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    state = const MaintenanceSubmitting();
    try {
      await ref.read(maintenanceRepositoryProvider).updateEquipment(
            existing: existing,
            name: name,
            brand: brand,
            status: status,
            nextServiceDate: nextServiceDate,
            notes: notes,
          );
      state = const MaintenanceSuccess();
      return true;
    } on AppException catch (e) {
      state = MaintenanceError(e);
      return false;
    } catch (e) {
      state = MaintenanceError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<bool> logMaintenance({
    required EquipmentItem equipment,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    required EquipmentStatus newStatus,
  }) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const MaintenanceError(PermissionFailure());
      return false;
    }

    state = const MaintenanceSubmitting();
    try {
      await ref.read(maintenanceRepositoryProvider).logMaintenance(
            equipment: equipment,
            description: description,
            cost: cost,
            performedAt: performedAt,
            nextServiceDate: nextServiceDate,
            newStatus: newStatus,
            recordedBy: admin.uid,
          );
      state = const MaintenanceSuccess();
      return true;
    } on AppException catch (e) {
      state = MaintenanceError(e);
      return false;
    } catch (e) {
      state = MaintenanceError(UnknownFailure(e.toString()));
      return false;
    }
  }
}

final maintenanceViewModelProvider =
    NotifierProvider<MaintenanceViewModel, MaintenanceActionState>(
  MaintenanceViewModel.new,
);
