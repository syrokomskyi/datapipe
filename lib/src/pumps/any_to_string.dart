import '../../datapipe.dart';

/// Pumping any type to [String].
class AnyToStringPump
    extends Pump<Pipe<dynamic, PipeOptions>, Pipe<String, PipeOptions>> {
  const AnyToStringPump(super.a, super.b);

  @override
  Pipe<String, PipeOptions> run() => Pipe('$a', options: b.options);
}
