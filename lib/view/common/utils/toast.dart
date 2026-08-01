import 'package:fluttertoast/fluttertoast.dart';

void showToast({required String message}) {
  if (!Fluttertoast.isCurrentlyShowingToast) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      fontAsset: 'assets/fonts/Pretendard/Pretendard-Regular.ttf',
      fontSize: 16,
    );
  }
}
