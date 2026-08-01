// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bookmark _$BookmarkFromJson(Map<String, dynamic> json) => _Bookmark(
  id: (json['id'] as num).toInt(),
  thumbnailUrl: json['thumbnailUrl'] as String,
  contentUrl: json['contentUrl'] as String,
);

Map<String, dynamic> _$BookmarkToJson(_Bookmark instance) => <String, dynamic>{
  'id': instance.id,
  'thumbnailUrl': instance.thumbnailUrl,
  'contentUrl': instance.contentUrl,
};
