import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String email,
    required String profile_image_url,
  }) = _User;

  const User._();

  factory User.empty() {
    return User(
      id: 1,
      name: '마카이브',
      email: 'marchive2026@gmail.com',
      profile_image_url: '',
    );
  }

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}
