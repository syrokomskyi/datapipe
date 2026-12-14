import 'dart:io';

import '../../datapipe.dart';

/// Pumping [List<int>] to [File].
class ListIntToFilePump
    extends Pump<Pipe<List<int>, PipeOptions>, Pipe<File, PipeOptions>> {
  const ListIntToFilePump(super.a, super.b);

  @override
  Pipe<File, PipeOptions> run() => Pipe(
        b.data
          ..createSync(recursive: true)
          ..writeAsBytesSync(a.data),
        options: b.options,
      );
}
