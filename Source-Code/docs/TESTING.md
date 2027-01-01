# Testing Guide

Run static analysis, formatting checks, and tests from `Source-Code/`:

```bash
flutter analyze --no-pub
dart format --output=none --set-exit-if-changed lib test
flutter test --no-pub
```
