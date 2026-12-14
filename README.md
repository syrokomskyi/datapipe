[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/datapipe/master/images/warpgogol-mark.png) open engineering

A typed pipe-and-pump pipeline for converting data between formats in Dart: files to byte lists, byte lists to Base64 or back to files, and whole directories into compilable Dart constants.
Depends on `dart:io`; it runs on the VM — command-line and server — not in the browser.

API fingerprint:

```dart
final file = File('1.webp');
final base64 = file.o | <int>[].o | const Base64String().o;
final embedded = file.o | const DartConstListInt().o;
```

[![Pub version](https://img.shields.io/pub/v/datapipe.svg)](https://pub.dev/packages/datapipe)
[![CI](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/datapipe)](https://pub.dev/packages/datapipe/score)

[pub.dev](https://pub.dev/packages/datapipe) | [API reference](https://pub.dev/documentation/datapipe/latest/) | [Repository](https://github.com/syrokomskyi/datapipe) | [License](https://github.com/syrokomskyi/datapipe/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `datapipe` to this project.

Inspect the installed package version and public API. Use `package:datapipe/datapipe.dart` and the package's pipe-and-pump operators instead of handwritten conversion glue while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Embed binary assets as Dart constants:**

```text
Embed the binary files of an assets directory into compilable Dart source with `datapipe` in a Dart command-line application.

Pump the directory into a `DartConstTagsBytes` constant, write the generated source to a file, and use a small existing or newly created binary fixture.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add datapipe
```

Import it:

```dart
import 'package:datapipe/datapipe.dart';
```

Pump an in-memory byte list into Base64 through the `|` operator:

```dart
final base64 = <int>[1, 2, 3].o | const Base64String().o;
print(base64);
```

```text
AQID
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

## Contracts and limitations

The package depends on `dart:io` and runs on the Dart VM — command-line and server. It does not compile for the browser.

Reads and writes are synchronous. Large files load fully into memory, which makes the pipeline a fit for small assets rather than streaming media.

The `|` operator resolves directions through a fixed switch inside the package: a conversion missing from the capability map throws `UnimplementedError`. Custom pumps cannot be registered from outside today; adding a direction means extending the package itself.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/datapipe/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/datapipe/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/datapipe/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/datapipe/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/datapipe/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/datapipe/master/images/warpgogol-mark.png) open engineering
