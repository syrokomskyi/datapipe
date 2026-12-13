import 'dart:convert';

import '../../datapipe.dart';

/// Pumping [List<int>] to [Base64String].
class ListIntToBase64StringPump
    extends Pump<Pipe<List<int>, PipeOptions>, Pipe<Base64String, PipeOptions>> {
  const ListIntToBase64StringPump(super.a, super.b);

  @override
  Pipe<Base64String, PipeOptions> run() =>
      Pipe(Base64String(base64Encode(a.data)), options: b.options);
}

class Base64String extends OwnTypeString {
  const Base64String([super.data = '']);
}
