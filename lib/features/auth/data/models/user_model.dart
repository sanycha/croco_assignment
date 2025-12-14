import '../../domain/entities/user.dart';

// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

/// JSON-serializable implementation of the User entity.
@JsonSerializable()
class UserModel extends User {
  const UserModel({
    required super.username,

    required super.firstName,
    required super.lastName,
  });

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
