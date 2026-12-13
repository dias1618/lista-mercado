import 'dart:ffi';
import 'dart:io';

import 'package:sqlite3/open.dart';

/// Abre SQLite no Linux CI quando só existe `libsqlite3.so.0`.
Future<void> testExecutable(Future<void> Function() testMain) async {
  if (Platform.isLinux) {
    open.overrideFor(OperatingSystem.linux, () {
      return DynamicLibrary.open('libsqlite3.so.0');
    });
  }
  await testMain();
}