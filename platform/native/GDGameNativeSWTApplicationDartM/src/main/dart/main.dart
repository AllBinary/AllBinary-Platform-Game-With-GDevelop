import 'dart:ffi' as ffi;
import 'package:allbinary/desktop_class_registry.dart';
import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/microemu/app/NativeBareMain.dart';

void main(List<String> args) {
  // Windows timer resolution 1 ms (like the JVM's sleep): Dart timers otherwise wait whole 15.6 ms ticks.
  ffi.DynamicLibrary.open('winmm.dll').lookupFunction<ffi.Uint32 Function(ffi.Uint32), int Function(int)>('timeBeginPeriod')(1);
  Thread.desktop = true;
  registerDesktopJavaTypes();
  NativeBareMain.main(args);
}
