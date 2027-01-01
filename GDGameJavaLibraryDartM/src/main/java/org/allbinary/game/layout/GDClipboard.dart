// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
class GDClipboard {
    static GDClipboard instance = GDClipboard();
    

    static GDClipboard getInstance() {
        return GDClipboard.instance;
    }
    

    static void install(GDClipboard clipboard) {
        GDClipboard.instance = clipboard;
    }
    

    void watchPaste() {
    }
}

