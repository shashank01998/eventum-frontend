import 'package:clipboard/clipboard.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';

class ClipboardHelper {
  static copy(String copyText) {
    FlutterClipboard.copy(copyText)
        .then((value) => SnackBarHelper().showSnackBar('copied'));
  }
}
