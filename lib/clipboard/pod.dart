import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ClipboardPod extends ChangeNotifier {
  String clipboard;
  ClipboardPod({required this.clipboard});

  void setClipBoard(String value) {
    clipboard = value;
    notifyListeners();
  }
}

final clipboardPod = ChangeNotifierProvider<ClipboardPod>((ref) {
  return ClipboardPod(clipboard: '');
});
