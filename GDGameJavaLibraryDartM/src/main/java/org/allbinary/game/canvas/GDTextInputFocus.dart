// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
class GDTextInputFocus {
    static const int KEY_NONE = 0;
    static const int KEY_BACKSPACE = 1;
    static const int KEY_DELETE = 2;
    static const int KEY_LEFT = 3;
    static const int KEY_RIGHT = 4;
    static const int KEY_HOME = 5;
    static const int KEY_END = 6;
    static const int KEY_ENTER = 7;
    static const int KEY_ESCAPE = 8;
    static GDTextInputFocus service = GDTextInputFocus();
    

    static void install(GDTextInputFocus service) {
        GDTextInputFocus.service = service;
    }
    

    static GDTextInputFocus getInstance() {
        return GDTextInputFocus.service;
    }
    

    void focus(dynamic layer) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }
    

    void click(GDGameLayer layer, bool inside) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }
    

    int submissions(GDGameLayer layer) {
        return 0;
    }
    

    void press(GDGameLayer layer, int x) {
    }
    

    bool key(int key, int character, bool isShift, bool isControl) {
        return false;
    }
    

    String copy(bool isCut) {
        return "";
    }
    

    bool paste(String text) {
        return false;
    }
}

