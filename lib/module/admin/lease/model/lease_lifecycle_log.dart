import 'package:freezed_annotation/freezed_annotation.dart';

part 'lease_lifecycle_log.freezed.dart';
part 'lease_lifecycle_log.g.dart';

@freezed
abstract class LeaseLifecycleLog with _$LeaseLifecycleLog {
  const factory LeaseLifecycleLog({
    required String id,
    @JsonKey(name: 'org_id') required String orgId,
    @JsonKey(name: 'lease_id') required String leaseId,
    @JsonKey(name: 'actor_id') String? actorId,
    required String action,
    @Default({}) Map<String, dynamic> details,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _LeaseLifecycleLog;

  factory LeaseLifecycleLog.fromJson(Map<String, dynamic> json) =>
      _$LeaseLifecycleLogFromJson(json);
}

extension LeaseLifecycleLogX on LeaseLifecycleLog {
  String get displayTitle {
    return action
        .split('_')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
