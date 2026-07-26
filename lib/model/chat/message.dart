import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';
part 'message.g.dart';

enum MessageRole { user, assistant }

@freezed
abstract class Message with _$Message {
  const factory Message({
    required int id,
    required MessageRole role,
    required List<String> contents,
  }) = _Message;

  const Message._();

  factory Message.empty() {
    return Message(id: 1, role: MessageRole.user, contents: ['질의']);
  }

  factory Message.fromJson(Map<String, Object?> json) =>
      _$MessageFromJson(json);
}
