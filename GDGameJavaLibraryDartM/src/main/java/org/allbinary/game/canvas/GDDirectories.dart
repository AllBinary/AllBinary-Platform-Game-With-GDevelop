// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/io/file/FileSystem.dart';

// Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories {
    static const String OK = "ok";
    static const String ERROR = "error";
    static GDDirectories service = GDDirectories();
    

    static void install(GDDirectories service) {
        GDDirectories.service = service;
    }
    

    static GDDirectories getInstance() {
        return GDDirectories.service;
    }
    

    String desktopPath() {
        return FileSystem.DesktopPath();
    }
    

    String documentsPath() {
        return "";
    }
    

    bool makeDirectory(dynamic path) {
        return false;
    }
}

