/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/KeyInterface.dart';
import 'package:allbinary/org/allbinary/game/input/event/DownGameKeyEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/input/event/DownKeyEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/input/event/RawKeyEventListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';

class GDFormInput implements KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface {
    

    @override
    void onEventRaw(int keyCode, int deviceId, bool repeated) {
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
    }
    

    void onPressGameKeyEvent(dynamic gameKeyEvent) {
    }
    

    @override
    void onDownGameKeyEvent(covariant GameKeyEvent gameKeyEvent) {
    }
    

    @override
    void onDownKeyEvent(dynamic keyInteger) {
    }
    

    @override
    void onDownKey(covariant int keyInteger) {
    }
    

    void onUpGameKeyEvent(GameKeyEvent gameKeyEvent) {
    }
    

    @override
    void onMotionGestureEvent(covariant MotionGestureEvent motionGestureEvent) {
    }
    

    @override
    void onScrolledMotionGestureEvent(covariant MotionGestureEvent motionGestureEvent) {
    }
    

    @override
    void keyPressed(int keyCode) {
    }
    

    @override
    void keyReleased(int keyCode) {
    }
    

    @override
    void keyPressedByDevice(int keyCode, int deviceId) {
    }
    

    @override
    void keyReleasedByDevice(int keyCode, int deviceId) {
    }
    

    void reset() {
    }
}

