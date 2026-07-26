import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_content.freezed.dart';
part 'message_content.g.dart';

enum MessageContentType { text, image, video }

@freezed
class MessageContent with _$MessageContent {
  const factory MessageContent({
    required int id,
    required MessageContentType type,
  }) = _MessageContent;

  const MessageContent._();

  factory MessageContent.empty() {
    return MessageContent(id: 1, type: MessageContentType.text);
  }

  factory MessageContent.fromJson(Map<String, Object?> json) =>
      _$MessageContentFromJson(json);
}
