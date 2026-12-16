// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/GameKey.dart';
import 'package:allbinary/org/allbinary/game/input/GameKeyFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';

class GDItemAnimationBehavior extends GDAnimationBehaviorBase {
    late GameKeyFactory gameKeyFactory;
    bool hasFocus_jfield = false;

    // Java field initializers run after the base constructor
    void initFieldsGDItemAnimationBehavior() {
    this.gameKeyFactory = GameKeyFactory.getInstance();
    this.hasFocus_jfield = false;
    }

    GDItemAnimationBehavior() {
        this.initFieldsGDItemAnimationBehavior();
    }
    

    int select(GameKey gameKey, int keyCode) {
        return 0;
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
    }
    

    void keyPressed(int keyCode) {
    }
    

    bool isFocusable() {
        return true;
    }
    

    void setFocus(bool hasFocus) {
        this.hasFocus_jfield = hasFocus;
    }
    

    bool hasFocus() {
        return this.hasFocus_jfield;
    }
    

    int traverse(int gameKeyCode, int top, int bottom, bool action) {
        return 0;
    }
}

