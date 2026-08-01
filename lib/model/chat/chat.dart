import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:marchive/model/chat/message.dart';

part 'chat.freezed.dart';
part 'chat.g.dart';

@freezed
abstract class Chat with _$Chat {
  const factory Chat({
    required int id,
    required String title,
    required List<Message> initialMessageList,
  }) = _Chat;

  const Chat._();

  factory Chat.empty() {
    return Chat(id: 1, title: '일본 여행', initialMessageList: []);
  }

  factory Chat.fromJson(Map<String, Object?> json) => _$ChatFromJson(json);
}
