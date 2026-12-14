import 'dart:async';
import 'dart:io';

import 'package:test/test.dart';

String createTestOutputPath() {
  final directory = Directory.systemTemp.createTempSync('datapipe_test_');
  tearDownAll(() async {
    for (var attempt = 0; attempt < 20; attempt++) {
      if (!await directory.exists()) {
        return;
      }
      try {
        await directory.delete(recursive: true);
        return;
      } on FileSystemException {
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }

    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  });

  return '${directory.path}/output';
}
