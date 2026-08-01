import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:marchive/model/chat/chat.dart';
import 'package:marchive/model/chat/message.dart';
import 'package:marchive/repository/core/i_connection.dart';

class ChatRepository {
  final _connection = Get.find<IConnection>();

  Future<Either<String, List<Chat>>> getChatList({required int cursor}) async {
    try {
      final res = await _connection.get('/api/chat?cursor=$cursor');
      final chatList = (res.data["chatList"] as List)
          .map((e) => Chat.fromJson(e))
          .toList();
      return right(chatList);
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, List<Message>>> getMessageList({
    required int chatId,
    int? cursor,
  }) async {
    try {
      final res = await _connection.get(
        '/api/chat/$chatId?cursor=${cursor ?? ""}',
      );
      final messageList = (res.data["messageList"] as List)
          .map((e) => Message.fromJson(e))
          .toList();
      return right(messageList);
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, Message>> search({
    required String searchText,
    required int chatId,
  }) async {
    try {
      //       // TODO: 아래 제거
      //       final Message newMessage = Message(
      //         id: 2,
      //         role: MessageRole.assistant,
      //         contents: r'''
      // ## 일본 여행 북마크
      //
      // 일본 여행을 계획할 때 참고할 수 있는 다양한 북마크를 소개합니다.
      //
      // 1. 도쿄 맛집 리스트
      // 2. 오사카 숙소 추천
      // 3. 교토 단풍 명소
      //
      // [8, 9월 일본 여행 주의](https://www.instagram.com/p/DaP2XLTzvQ0/)
      //       ''',
      //         bookmarkList: List.generate(3, (index) => Bookmark.empty()),
      //       );
      final data = {"searchText": searchText};
      final res = await _connection.post('/api/search/$chatId', data: data);
      final newMessage = Message.fromJson(res.data["message"]);
      return right(newMessage);
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, (Chat, Message)>> searchNewChat({
    required String searchText,
  }) async {
    try {
      //       // TODO: 아래 제거
      //       final Chat newChat = Chat(
      //         id: DateTime.now().microsecondsSinceEpoch,
      //         title: searchText,
      //         initialMessageList: [],
      //       );
      //       final Message newMessage = Message(
      //         id: 2,
      //         role: MessageRole.assistant,
      //         contents: r'''
      // ## 일본 여행 북마크
      //
      // 일본 여행을 계획할 때 참고할 수 있는 다양한 북마크를 소개합니다.
      //
      // 1. 도쿄 맛집 리스트
      // 2. 오사카 숙소 추천
      // 3. 교토 단풍 명소
      //
      // [8, 9월 일본 여행 주의](https://www.instagram.com/p/DaP2XLTzvQ0/)
      //       ''',
      //         bookmarkList: List.generate(
      //           3,
      //           (index) => Bookmark(
      //             id: 1,
      //             thumbnailUrl:
      //                 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK4_aoipvzj-4LsUx-FAtPmRnkgtOOMbRAQOfBceT5UQ&s=10',
      //             contentUrl: 'https://www.instagram.com/p/DaP2XLTzvQ0/',
      //           ),
      //         ),
      //       );
      final data = {"searchText": searchText};
      final res = await _connection.post('/api/search', data: data);
      final newChat = Chat.fromJson(res.data["chat"]);
      final newMessage = Message.fromJson(res.data["message"]);
      return right((newChat, newMessage));
    } catch (e) {
      return left(e.toString());
    }
  }
}
