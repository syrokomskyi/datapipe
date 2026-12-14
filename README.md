[warpgogol®](https://warpgogol.com) · open engineering

A typed pipe-and-pump pipeline for converting data between formats in Dart: files to byte lists, byte lists to Base64 or back to files, and whole directories into compilable Dart constants.
Depends on `dart:io`; it runs on the VM — command-line and server — not in the browser.

[![Pub version](https://img.shields.io/pub/v/datapipe.svg)](https://pub.dev/packages/datapipe)
[![CI](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/datapipe)](https://pub.dev/packages/datapipe/score)

[pub.dev](https://pub.dev/packages/datapipe) | [API reference](https://pub.dev/documentation/datapipe/latest/) | [Repository](https://github.com/syrokomskyi/datapipe) | [License](https://github.com/syrokomskyi/datapipe/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `datapipe` to this project. Use `package:datapipe/datapipe.dart` and the package's pipe-and-pump operators instead of handwritten conversion glue. Create a minimal working example and make any required `pubspec.yaml` changes.

**Embed binary assets as Dart constants:**

> Embed the binary files of an assets directory into compilable Dart source with `datapipe` in a Dart command-line application. Pump the directory into a `DartConstTagsBytes` constant, write the generated source to a file, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add datapipe
```

Import it:

```dart
import 'package:datapipe/datapipe.dart';
```

Pump a file into a byte list through the `|` operator:

```dart
final r = File('1.webp').o | <int>[].o;
print((r.data as List<int>).length);
```

The data wrapped in `.o` flows through the pump chain and comes out typed on the other side.

## Capability map

The concept: wrap data into a typed pipe with `.o` and chain conversions with the `|` operator. Unimplemented direction combinations throw `UnimplementedError` — the implemented directions are exactly the rows of this table.

| Source | Target | Pump | Notes |
| --- | --- | --- | --- |
| `File` | `List<int>` | `FileToListIntPump` | Reads the file bytes synchronously. |
| `File` | `DartConstListInt` | `FileToDartConstListIntPump` | Generates `const data = <int>[...];` source; the variable name is configurable. |
| `List<int>` | `File` | `ListIntToFilePump` | Writes bytes to the target file. |
| `List<int>` | `Base64String` | `ListIntToBase64StringPump` | Standard Base64 encoding. |
| `Directory` | `DartConstTagsBytes` | `DirectoryToDartConstTagsBytePump` | Generates a `List<(tags, bytes)>` constant for embedding assets; tags derive from underscore-separated file names. Configurable header, footer, variable name, extension filter, comments. |
| any | `String` | `AnyToStringPump` | Fallback string conversion. |

Helper types: `Pipe` (typedef `O`) pairs data with optional `PipeOptions`; `.o` wraps a value, `.oo(options)` wraps with options. Pumps are ordinary classes pairing one source type with one target type.

## Usage

The examples assume the imports:

```dart
import 'dart:io';

import 'package:datapipe/datapipe.dart';
```

### File to bytes and on to Base64

```dart
final file = File('./example/1.webp');
final base64 = file.o | <int>[].o | const Base64String().o;
print(base64);
```

Pumps chain: each `|` takes the output type of the previous stage as its input type.

### Bytes back to a file

```dart
final input = File('./example/1.webp');
final output = File('./_output/copy.webp');
input.o | <int>[].o | output.o;
```

### Embed a file as a Dart constant

```dart
final r = File('logo.webp').o | const DartConstListInt().o;
print((r.data as DartConstListInt).data.substring(0, 30));
```

```text
const data = <int>[82,73,70,70,...
```

The generated source is a compilable Dart constant — a way to bake small binary assets directly into a binary or a generated library.

### Embed a directory with tags

```dart
final r = Directory('assets').o | const DartConstTagsBytes().o;
```

Every file becomes a `(tags, bytes)` record where tags are the underscore-separated parts of the file name — `red_circle.webp` yields `["red", "circle"]`. Pass `DartConstTagsBytesOptions` through `.oo(...)` to control the variable name, header, footer, extension filter, and comments.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package depends on `dart:io` and runs on the Dart VM — command-line and server. It does not compile for the browser.

Reads and writes are synchronous. Large files load fully into memory, which makes the pipeline a fit for small assets rather than streaming media.

The `|` operator resolves directions through a fixed switch inside the package: a conversion missing from the capability map throws `UnimplementedError`. Custom pumps cannot be registered from outside today; adding a direction means extending the package itself.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/datapipe/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/datapipe/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/datapipe/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/datapipe/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
