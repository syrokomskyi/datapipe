# Example

This example demonstrates `datapipe` in a single-file Dart program: a WebP file is pumped to a byte list, chained into Base64, and round-tripped back into a file under `_output/`.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example expects its input file at `example/1.webp` and writes into `_output/`; inspect both after running. The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
