import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmark.freezed.dart';
part 'bookmark.g.dart';

@freezed
abstract class Bookmark with _$Bookmark {
  const factory Bookmark({
    required int id,
    required String thumbnailUrl,
    required String contentUrl,
  }) = _Bookmark;

  const Bookmark._();

  factory Bookmark.empty() {
    return Bookmark(id: 1, thumbnailUrl: '', contentUrl: '');
  }

  factory Bookmark.fromJson(Map<String, Object?> json) =>
      _$BookmarkFromJson(json);
}
