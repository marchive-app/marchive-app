import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/core/template_controller.dart';
import 'package:marchive/model/chat/message.dart';
import 'package:marchive/repository/user_repository.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchPageController extends TemplateController {
  final _userRepo = Get.find<UserRepository>();

  TextEditingController searchController = TextEditingController();
  final messageList = <Message>[].obs;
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

  @override
  Future<void> onInit() async {
    super.onInit();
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

  Future<void> signOut() async {
    isLoading = true;
    final result = await auth.handleSignOut();
    if (result) {
      router.toLoginOffAll();
      // router.toSplashOffAll();
    }
    isLoading = false;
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
    messageList.value = [
      Message(id: 1, role: MessageRole.user, contents: [searchText]),
    ];
    searchController.text = "";
    isSearching.value = true;
    await Future.delayed(const Duration(seconds: 3));
    messageList.add(
      Message(
        id: 2,
        role: MessageRole.assistant,
        contents: [
          // demoContent,
          r'''
## 일본 여행 북마크

일본 여행을 계획할 때 참고할 수 있는 다양한 북마크를 소개합니다.

1. 도쿄 맛집 리스트
2. 오사카 숙소 추천
3. 교토 단풍 명소

[8, 9월 일본 여행 주의](https://www.instagram.com/p/DaP2XLTzvQ0/)
      ''',
        ],
      ),
    );
    isSearching.value = false;
  }
}
