// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_details.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProfileDetailsAdapter extends TypeAdapter<ProfileDetails> {
  @override
  final typeId = 4;

  @override
  ProfileDetails read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0,
        field1,
        field2,
        field3,
        field4,
        field5,
        field6,
        field7,
        field8,
        field9,
        field10;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        case 7:
          field7 = reader.read();
        case 8:
          field8 = reader.read();
        case 9:
          field9 = reader.read();
        case 10:
          field10 = reader.read();
        default:
          reader.read();
      }
    }
    return ProfileDetails(
      profileId: field0 as String?,
      firstName: field1 == null ? '' : field1 as String,
      lastName: field2 == null ? '' : field2 as String,
      nickname: field3 as String?,
      emiratesId: field4 as String?,
      createdAt: field5 as DateTime?,
      updatedAt: field6 as DateTime?,
      emiratesIdDocPath: field7 as String?,
      passportDocPath: field8 as String?,
      visaDocPath: field9 as String?,
      inviteAcceptedAt: field10 as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ProfileDetails obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.profileId)
      ..writeByte(1)
      ..write(obj.firstName)
      ..writeByte(2)
      ..write(obj.lastName)
      ..writeByte(3)
      ..write(obj.nickname)
      ..writeByte(4)
      ..write(obj.emiratesId)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.updatedAt)
      ..writeByte(7)
      ..write(obj.emiratesIdDocPath)
      ..writeByte(8)
      ..write(obj.passportDocPath)
      ..writeByte(9)
      ..write(obj.visaDocPath)
      ..writeByte(10)
      ..write(obj.inviteAcceptedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProfileDetailsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileDetails _$ProfileDetailsFromJson(Map<String, dynamic> json) =>
    _ProfileDetails(
      profileId: json['profile_id'] as String?,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      nickname: json['nickname'] as String?,
      emiratesId: json['emirates_id'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      emiratesIdDocPath: json['emirates_id_doc_path'] as String?,
      passportDocPath: json['passport_doc_path'] as String?,
      visaDocPath: json['visa_doc_path'] as String?,
      inviteAcceptedAt: json['invite_accepted_at'] == null
          ? null
          : DateTime.parse(json['invite_accepted_at'] as String),
    );

Map<String, dynamic> _$ProfileDetailsToJson(_ProfileDetails instance) =>
    <String, dynamic>{
      'profile_id': instance.profileId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'nickname': instance.nickname,
      'emirates_id': instance.emiratesId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'emirates_id_doc_path': instance.emiratesIdDocPath,
      'passport_doc_path': instance.passportDocPath,
      'visa_doc_path': instance.visaDocPath,
      'invite_accepted_at': instance.inviteAcceptedAt?.toIso8601String(),
    };
