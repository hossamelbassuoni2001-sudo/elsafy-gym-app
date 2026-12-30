import 'package:freezed_annotation/freezed_annotation.dart';

part 'upgrade_request.freezed.dart';
part 'upgrade_request.g.dart';

@JsonEnum(valueField: 'value')
enum UpgradeType {
  remainingDays('remaining_days'),
  renewAsVip('renew_as_vip');

  const UpgradeType(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum UpgradeRequestStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected'),
  cancelled('cancelled');

  const UpgradeRequestStatus(this.value);
  final String value;
}

/// Firestore model for `upgrade_requests/{reqId}`.
@freezed
abstract class UpgradeRequest with _$UpgradeRequest {
  const factory UpgradeRequest({
    required String id,
    required String requestCode,
    required String traineeId,
    required String traineeName,
    required UpgradeType type,
    @Default(1) int durationMonths,
    required double estimatedAmount,
    double? confirmedAmount,
    required UpgradeRequestStatus status,
    DateTime? requestedAt,
    String? reviewedBy,
    DateTime? reviewedAt,
  }) = _UpgradeRequest;

  factory UpgradeRequest.fromJson(Map<String, dynamic> json) =>
      _$UpgradeRequestFromJson(json);
}
