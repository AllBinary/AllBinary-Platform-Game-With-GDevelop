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
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/thread/NullRunnable.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodeStatsFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/BaseGDNodeStats.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';

class GDNode {
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late BaseGDNodeStats nodeStatsFactory;
    late Runnable currentRunnable;
    bool matchedForElse = false;
    int name = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDNode() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.currentRunnable = NullRunnable.getInstance();
    this.matchedForElse = false;
    
    }
    

    GDNode(int name) {
        this.initFieldsGDNode();
        this.name = name;
        this.init();
    }
    

    void init() {
    }
    

    void reset() {
        this.currentRunnable = NullRunnable.getInstance();
    }
    

    bool process() {
        return true;
    }
    

    bool processExtensionParams(List<Object?> objecArray, List<int> intArray, List<int> longArray, List<double> floatArray) {
        return true;
    }
    

    void processStats() {
        this.nodeStatsFactory.push(2, this.name);
    }
    

    void processStatsE() {
        this.nodeStatsFactory.push(3, this.name);
    }
    

    bool processReleased([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            return this.processReleased$0();
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<GameKeyEvent>(p0)) {
            return this.processReleased$1$GameKeyEvent(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.processReleased$1$I(p0);
        }
        throw JException('NoSuchMethodError', 'processReleased');
    }

    bool processReleased$0() {
        this.processReleasedStats();
        return true;
    }
    

    void processReleasedStats([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            this.processReleasedStats$0();
            return;
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<GDObject>(p0)) {
            this.processReleasedStats$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'processReleasedStats');
    }

    void processReleasedStats$0() {
        this.nodeStatsFactory.push(4, this.name);
    }
    

    bool processGameKey(GameKeyEvent gameKeyEvent) {
        return false;
    }
    

    bool processReleased$1$GameKeyEvent(GameKeyEvent gameKeyEvent) {
        return false;
    }
    

    bool processKeyAsInteger(int keyAsInteger) {
        return false;
    }
    

    bool processReleased$1$I(int keyAsInteger) {
        return false;
    }
    

    bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput) {
        return false;
    }
    

    bool processScrolling(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput) {
        return false;
    }
    

    void processMotionStats(MotionGestureEvent motionGestureEvent) {
        this.nodeStatsFactory.push(5, this.name);
    }
    

    bool processIndex(int index) {
        return false;
    }
    

    void processIndexStats(int index) {
        this.nodeStatsFactory.push(6, this.name);
    }
    

    void processEnd() {
    }
    

    void processIndexEnd(int index, int createIndex) {
    }
    

    void processEndStats() {
        this.nodeStatsFactory.push(7, this.name);
    }
    

    bool processCreate() {
        if (true) {
            throw JException('RuntimeException', '');
        }
        return true;
    }
    

    bool processCreateWithGDObject(GDObject gdObject) {
        if (true) {
            throw JException('RuntimeException', '');
        }
        return true;
    }
    

    bool processCreateByName(GDObject gdObject, String createString, int createIndex) {
        if (true) {
            throw JException('RuntimeException', '');
        }
        return true;
    }
    

    bool processCreateGD(List<GDGameLayer?> gameLayerArray) {
        if (true) {
            throw JException('RuntimeException', '');
        }
        return true;
    }
    

    void processCreateStats(GDObject gdObject) {
        this.nodeStatsFactory.push(10, this.name);
    }
    

    void processReleasedStats$1(GDObject gdObject) {
        this.nodeStatsFactory.push(11, this.name);
    }
    

    bool processGD(List<GDGameLayer?> gameLayerArray) {
        this.processGDStats(gameLayerArray);
        return false;
    }
    

    void processGDStats(List<GDGameLayer?> gameLayerArray) {
        this.nodeStatsFactory.push(14, this.name);
    }
    

    void processGDGameLayer(GDGameLayer gameLayer, int x, int y) {
        throw JException('RuntimeException', '');
    }
    

    void processGDObject(GDObject gdObject, int x, int y) {
        throw JException('RuntimeException', '');
    }
    

    void processSub() {
        throw JException('RuntimeException', '');
    }
    

    void processMotionSub(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput) {
        throw JException('RuntimeException', '');
    }
    

    void processArraySub(List<GDGameLayer?> gameLayerArray) {
        throw JException('RuntimeException', '');
    }
    

    bool processC() {
        throw JException('RuntimeException', '');
    }
    

    Object getReturnValue() {
        return NullUtil.getInstance().NULL_OBJECT;
    }
    

    int getName() {
        return this.name;
    }
}

