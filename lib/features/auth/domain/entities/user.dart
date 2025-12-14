import 'package:equatable/equatable.dart';

/// Minimal user snapshot shared across auth layers.
class User extends Equatable {
  final String username;

  final String firstName;
  final String lastName;

  const User({
    required this.username,

    required this.firstName,
    required this.lastName,
  });

  @override
  List<Object?> get props => [username];
}
