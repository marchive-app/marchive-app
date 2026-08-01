import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:marchive/core/template_controller.dart';
import 'package:marchive/model/chat/chat.dart';
import 'package:marchive/model/chat/message.dart';
import 'package:marchive/repository/chat_repository.dart';
import 'package:marchive/repository/user_repository.dart';
import 'package:marchive/view/common/utils/toast.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchPageController extends TemplateController {
  final _userRepo = Get.find<UserRepository>();
  final _chatRepo = Get.find<ChatRepository>();

  // for search page
  late final PagingController<int, Message> messagePagingController;
  TextEditingController searchController = TextEditingController();
  final demoContent = r'''
# GPT Markdown Demo

**Bold**, *italic*, ~~strikethrough~~, and `inline code` all work out of the box.

[Visit pub.dev](https://pub.dev/packages/gpt_markdown)

> Block quotes are great for AI-generated citations.

---

### Unordered list

- Flutter
- Dart
- gpt_markdown

### Ordered list

1. Install the package
2. Pass your markdown string
3. Done ✅

### LaTeX

Inline: \(E = mc^2\) and display:

\[
\int_0^\infty e^{-x^2}\,dx = \frac{\sqrt{\pi}}{2}
\]

### Table

| Feature     | Supported |
|-------------|-----------|
| Markdown    | ✅        |
| LaTeX       | ✅        |
| Code blocks | ✅        |
| Tables      | ✅        |
| Links       | ✅        |

### Task list

- [x] Install gpt_markdown
- [x] Render AI responses beautifully
- [ ] Ship to production

#### Code
```python
print("Hello World")
```

''';
  final isSearching = false.obs;
  final currentChat = Rxn<Chat>();

  List<Message> get initialMessageList =>
      currentChat.value?.initialMessageList ?? [];

  // for drawer
  // <int(페이지네이션 커서), Chat(아이템 타입)
  late final PagingController<int, Chat> chatPagingController;

  @override
  Future<void> onInit() async {
    super.onInit();
    messagePagingController = PagingController(
      getNextPageKey: (state) {
        // 가장 마지막 아이템의 id
        if (state.lastPageIsEmpty) {
          return null;
        }
        final items = state.items ?? [];
        if (items.isNotEmpty) {
          return items.last.id;
        }
        return 0;
      },
      fetchPage: (cursor) => _getMessageList(cursor),
      value: PagingState<int, Message>(
        keys: [],
        pages: [],
        hasNextPage: false,
        isLoading: false,
      ),
    );
    chatPagingController = PagingController(
      getNextPageKey: (state) {
        // 가장 마지막 아이템의 id
        if (state.lastPageIsEmpty) {
          return null;
        }
        final items = state.items ?? [];
        if (items.isNotEmpty) {
          return items.last.id;
        }
        return 0;
      },
      fetchPage: (cursor) => _getChatList(cursor),
      value: PagingState<int, Chat>(keys: [], pages: []),
    );
  }

  Future<List<Chat>> _getChatList(int cursor) async {
    try {
      final res = await _chatRepo.getChatList(cursor: cursor);
      return res.fold((l) {
        // throw l;
        // TODO: 하단 코드 삭제
        return [];
        // 예시 데이터 생성
        return List.generate(
          10,
          (index) => Chat(
            id: (cursor * 10) + index,
            title: 'GetX 아이템 ${(cursor * 10) + index}',
            initialMessageList: [
              Message(id: 2, role: MessageRole.assistant, contents: '검색 결과 예시'),
              Message(id: 1, role: MessageRole.user, contents: '검색 질의 예시'),
            ],
          ),
        );
      }, (r) => r);
    } catch (e) {
      showToast(message: '데이터를 불러오는 중 오류가 발생했습니다: $e');
      rethrow; // 에러를 다시 던져 PagingController가 에러 상태를 가지게 합니다.
    }
  }

  Future<List<Message>> _getMessageList(int cursor) async {
    try {
      if (currentChat.value == null) return [];
      final res = await _chatRepo.getMessageList(
        chatId: currentChat.value!.id,
        cursor: cursor,
      );
      return res.fold((l) {
        // throw l;
        // TODO: 하단 코드 삭제
        return [];
        // 예시 데이터 생성
        return [
          Message(
            id: (cursor * 2),
            role: MessageRole.user,
            contents: '채팅 아이템 ${(cursor * 2)}',
          ),
          Message(
            id: (cursor * 2) + 1,
            role: MessageRole.assistant,
            contents: '채팅 아이템 ${(cursor * 2) + 1}',
          ),
        ];
      }, (r) => r);
    } catch (e) {
      showToast(message: '데이터를 불러오는 중 오류가 발생했습니다: $e');
      rethrow; // 에러를 다시 던져 PagingController가 에러 상태를 가지게 합니다.
    }
  }

  // TODO: TEST 지우기
  Future<void> test() async {
    final res = await _userRepo.test();
    res.fold(
      (l) {
        print("l: $l");
      },
      (r) {
        print("리프레시 성공!");
      },
    );
  }

  Future<void> launchExternalBrowser(String url) async {
    final Uri uri = Uri.parse(url);

    // TODO: instagram 아니면 경고 메시지
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw Exception('해당 링크를 열 수 없습니다: $url');
    }
  }

  Future<void> handleSearch() async {
    final String searchText = searchController.text.trim();
    if (searchText == "") return;
    _addNewMessageToChat(
      // TODO: 임시 말고 ID 변경
      Message(id: 1, role: MessageRole.user, contents: searchText),
    );
    searchController.text = "";
    isSearching.value = true;

    await Future.delayed(const Duration(seconds: 2));
    if (currentChat.value == null) {
      // 새 채팅 생성 후 메시지 추가
      final res = await _chatRepo.searchNewChat(searchText: searchText);
      res.fold(
        (l) {
          showToast(message: '채팅 생성에 실패했습니다: $l');
        },
        (r) {
          final (newChat, newMessage) = r;
          if (currentChat.value == null) {
            currentChat.value = newChat;
            _addNewChatToChatList(newChat);
            _addNewMessageToChat(newMessage);
          }
        },
      );
    } else {
      // 기존 채팅에 메시지 추가
      final searchedChatId = currentChat.value!.id;
      final res = await _chatRepo.search(
        searchText: searchText,
        chatId: searchedChatId,
      );
      res.fold(
        (l) {
          showToast(message: '채팅 생성에 실패했습니다: $l');
        },
        (r) {
          if (currentChat.value?.id == searchedChatId) _addNewMessageToChat(r);
        },
      );
    }
    isSearching.value = false;
  }

  Future<void> changeCurrentChat(Chat? newChat) async {
    if (currentChat.value?.id == newChat?.id) {
      Get.back();
      return;
    }
    isSearching.value = false;
    if (newChat == null) {
      currentChat.value = null;
      messagePagingController.value = PagingState<int, Message>(
        keys: [],
        pages: [],
      );
      Get.back();
    } else {
      final res = await _chatRepo.getMessageList(chatId: newChat.id ?? 0);
      res.fold(
        (l) {
          showToast(message: l);
        },
        (r) {
          currentChat.value = newChat;
          messagePagingController.value = PagingState<int, Message>(
            keys: [0],
            pages: [r],
          );
          Get.back();
        },
      );
    }
  }

  void _addNewChatToChatList(Chat newChat) {
    final currentState = chatPagingController.value;
    final currentChatPageList = currentState.pages ?? [];

    if (currentChatPageList.isNotEmpty) {
      // 이미 채팅 리스트가 있다면, 첫 번째 페이지(가장 최신 데이터 묶음)의 맨 앞에 새 채팅 추가
      final List<Chat> firstPage = currentChatPageList.first;

      final updatedFirstPage = [newChat, ...firstPage];

      final updatedPages = List<List<Chat>>.from(currentChatPageList);
      updatedPages[0] = updatedFirstPage;

      // copyWith로 상태를 갱신하면 PagingListener가 이를 감지하고 화면을 다시 그립니다.
      chatPagingController.value = currentState.copyWith(pages: updatedPages);
    } else {
      // 아예 데이터가 없었던 첫 대화인 경우
      chatPagingController.value = currentState.copyWith(
        pages: [
          [newChat],
        ],
        keys: [0], // 첫 번째 키 부여
      );
    }
  }

  void _addNewMessageToChat(Message newMessage) {
    final currentState = messagePagingController.value;
    final currentChatPageList = currentState.pages ?? [];

    if (currentChatPageList.isNotEmpty) {
      // 이미 채팅 리스트가 있다면, 첫 번째 페이지(가장 최신 데이터 묶음)의 맨 앞에 새 채팅 추가
      final List<Message> firstPage = currentChatPageList.first;

      final updatedFirstPage = [newMessage, ...firstPage];

      final updatedPages = List<List<Message>>.from(currentChatPageList);
      updatedPages[0] = updatedFirstPage;

      // copyWith로 상태를 갱신하면 PagingListener가 이를 감지하고 화면을 다시 그립니다.
      messagePagingController.value = currentState.copyWith(
        pages: updatedPages,
      );
    } else {
      // 아예 데이터가 없었던 첫 대화인 경우
      messagePagingController.value = currentState.copyWith(
        pages: [
          [newMessage],
        ],
        keys: [0], // 첫 번째 키 부여
      );
    }
  }
}
