import 'dart:io';

import '../../datapipe.dart';

/// Pumping [File] to [List<int>].
class FileToListIntPump
    extends Pump<Pipe<File, PipeOptions>, Pipe<List<int>, PipeOptions>> {
  const FileToListIntPump(super.a, super.b);

  @override
  Pipe<List<int>, PipeOptions> run() =>
      Pipe(a.data.readAsBytesSync().toList(), options: b.options);
}
