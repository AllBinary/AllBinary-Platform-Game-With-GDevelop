// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.form

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/event/DownKeyEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/input/event/RawKeyEventListener.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/game/layer/form/GDGameLayerItemStateListener.dart';

class GDForm implements RawKeyEventListener, DownKeyEventListenerInterface {
    

    GDForm() {
    }
    

    @override
    void onEventRaw(int keyCode, int deviceId, bool repeated) {
    }
    

    void submit() {
    }
    

    void open() {
    }
    

    void close() {
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
    }
    

    void onPressGameKeyEvent(dynamic gameKeyEvent) {
    }
    

    void onDownGameKeyEvent(GameKeyEvent gameKeyEvent) {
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
    void onEvent(covariant AllBinaryEventObject eventObject) {
    }
    

    int append(dynamic gameLayerAsItem) {
        return -1;
    }
    

    void delete(int itemNum) {
    }
    

    void deleteAll() {
    }
    

    GDGameLayer get(int itemNum) {
        throw JException('RuntimeException', '');
    }
    

    int getHeight() {
        return -1;
    }
    

    int getWidth() {
        return -1;
    }
    

    void insert(int itemNum, dynamic gameLayerAsItem) {
    }
    

    void set(int itemNum, dynamic gameLayerAsItem) {
    }
    

    void setItemStateListener(GDGameLayerItemStateListener iListener) {
    }
    

    int size() {
        return 0;
    }
    

    void fireItemStateListener([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            this.fireItemStateListener$1(p0);
            return;
        }
        if (identical(p0, jnone)) {
            this.fireItemStateListener$0();
            return;
        }
        throw JException('NoSuchMethodError', 'fireItemStateListener');
    }

    void fireItemStateListener$1(GDGameLayer gameLayerAsItem) {
    }
    

    void fireItemStateListener$0() {
    }
    

    void hideNotify() {
    }
    

    void keyPressed(int keyCode) {
    }
    

    void keyReleased(int keyCode) {
    }
    

    void keyRepeated(int keyCode) {
    }
    

    void keyPressedByDevice(int keyCode, int deviceId) {
    }
    

    void keyReleasedByDevice(int keyCode, int deviceId) {
    }
    

    void showNotify() {
    }
    

    int traverse(int keyCode, int top, int bottom) {
        return -1;
    }
    

    int getTopVisibleIndex(int top) {
        return -1;
    }
    

    int getBottomVisibleIndex(int bottom) {
        return -1;
    }
    

    int getHeightToItem(int itemIndex) {
        return -1;
    }
    

    void reset() {
    }
}

