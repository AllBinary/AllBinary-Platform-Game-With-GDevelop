/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.input.motion.gesture.observer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/ABToGBUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/math/RectangleCollisionUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';

class GDGameMotionGestureListener implements MotionGestureEventListener {
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late RectangleCollisionUtil rectangleCollisionUtil;
    late BasicArrayList gameLayerDraggedList;

    // Java field initializers run after the base constructor
    void initFieldsGDGameMotionGestureListener() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.gameLayerDraggedList = BasicArrayListD();
    }
    

    GDGameMotionGestureListener() {
        this.initFieldsGDGameMotionGestureListener();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    @override
    void onUpMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onDownMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onLeftMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onRightMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onDiagonalDownRightMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onDiagonalDownLeftMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onDiagonalUpRightMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onDiagonalUpLeftMotionGestureEvent(covariant MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    @override
    void onScrolledMotionGestureEvent(covariant MotionGestureEvent motionGestureEvent) {
    }
    

    @override
    void onPressedMotionGestureEvent(covariant MotionGestureEvent ev) {
        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        final GPoint point = ev.getCurrentPoint();
        final int size = allBinaryGameLayerManager.getSize();
        late CollidableDestroyableDamageableLayer draggableGameLayer;
        for (int index = 0; index < size; index++) {
            if (!((allBinaryGameLayerManager.getLayerAt(index) is CollidableDestroyableDamageableLayer))) {
                continue;
            }
            draggableGameLayer = jJavaCast<CollidableDestroyableDamageableLayer>(allBinaryGameLayerManager.getLayerAt(index));
            if (this.gameLayerDraggedList.size() == 0) {
                if (draggableGameLayer.isDraggable) {
                    if (this.rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY())) {
                        draggableGameLayer.isDropped = false;
                        draggableGameLayer.isDragged = true;
                        this.gameLayerDraggedList.add(draggableGameLayer);
                    }
                }
            }
        }
    }
    

    @override
    void released(covariant MotionGestureEvent ev) {
        try {
            final int size = this.gameLayerDraggedList.size();
            late CollidableDestroyableDamageableLayer draggableGameLayer;
            for (int index = 0; index < size; index++) {
                draggableGameLayer = jJavaCast<CollidableDestroyableDamageableLayer>(this.gameLayerDraggedList.get(index));
                draggableGameLayer.isDragged = false;
                draggableGameLayer.isDropped = true;
            }
            this.gameLayerDraggedList.clear();
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString1(ev.getMotionGesture()));
            this.logUtil.put(jToString(stringBuffer), this, "release", e);
            }
        }
    }
    

    @override
    void onMotionGestureEvent(covariant MotionGestureEvent ev) {
        try {
            final MotionGestureInput motionGestureInput = ev.getMotionGesture();
            if (identical(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED)) {
                this.onPressedMotionGestureEvent(ev);
            } else if (identical(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED)) {
                this.released(ev);
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            final StringMaker stringBuffer = StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString1(ev.getMotionGesture()));
            this.logUtil.put(jToString(stringBuffer), this, "onMotionGestureEvent", e);
            }
        }
    }
}

