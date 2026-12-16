# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `meta` `^1.19.0`, `path` `^1.9.1`.

## 1.1.1

### Changed

- Shortened the pubspec description to the PubDev-compatible length without changing the package API or behavior.

### CI/Infra

- Regenerated the Dart CI workflow from the Fresher template; the format gate now scans tracked Dart files instead of generated or ignored build output.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.5.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `meta` `>=1.19.0 <3.0.0`, `path` `>=1.9.1 <3.0.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.

## 0.1.4

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.1.3

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.1.2

### Docs

- Iterated on README presentation, badges, curated links, and contribution guidance.

### CI/Infra

- Upgraded dependencies.

## 0.1.1

### Docs

- Updated README.

## 0.1.0

### Added

- Initial release.
