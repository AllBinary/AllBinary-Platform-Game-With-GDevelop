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
// package org.allbinary.game.layout

::GDNode <- class(::JObject) {
    static jclassname = "GDNode";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    nodeStatsFactory = null;
    currentRunnable = null;
    matchedForElse = false;
    name = 0;

    function initFields_GDNode() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.currentRunnable = ::NullRunnable.getInstance_0();
        ;
        ;
    }
    

    function jinit_GDNode_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDNode();
        this.name = name;
        this.init_0();
        return this;
    }
    

    function init_0() {
    }
    

    function reset_0() {
        this.currentRunnable = ::NullRunnable.getInstance_0();
    }
    

    function process_0() {
        return true;
    }
    

    function processExtensionParams_4(objecArray, intArray, longArray, floatArray) {
        return true;
    }
    

    function processStats_0() {
        this.nodeStatsFactory.push_2(2, this.name);
    }
    

    function processStatsE_0() {
        this.nodeStatsFactory.push_2(3, this.name);
    }
    

    function processReleased_0() {
        this.processReleasedStats_0();
        return true;
    }
    

    function processReleasedStats_0() {
        this.nodeStatsFactory.push_2(4, this.name);
    }
    

    function processGameKey_1(gameKeyEvent) {
        return false;
    }
    

    // jquirrel overload: GameKeyEvent
    function processReleased_1(gameKeyEvent) {
        return false;
    }
    

    function processKeyAsInteger_1(keyAsInteger) {
        return false;
    }
    

    // jquirrel overload: Integer
    // Quirrel: processReleased_1 (keyAsInteger) left out: Java overloads with the same arity and the same body as the processReleased_1 above (Quirrel rejects a duplicate class member)
    

    function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
        return false;
    }
    

    function processScrolling_2(motionGestureEvent, lastMotionGestureInput) {
        return false;
    }
    

    function processMotionStats_1(motionGestureEvent) {
        this.nodeStatsFactory.push_2(5, this.name);
    }
    

    function processIndex_1(index) {
        return false;
    }
    

    function processIndexStats_1(index) {
        this.nodeStatsFactory.push_2(6, this.name);
    }
    

    function processEnd_0() {
    }
    

    function processIndexEnd_2(index, createIndex) {
    }
    

    function processEndStats_0() {
        this.nodeStatsFactory.push_2(7, this.name);
    }
    

    function processCreate_0() {
        if (true) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        return true;
    }
    

    function processCreateWithGDObject_1(gdObject) {
        if (true) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        return true;
    }
    

    function processCreateByName_3(gdObject, createString, createIndex) {
        if (true) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        return true;
    }
    

    function processCreateGD_1(gameLayerArray) {
        if (true) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        return true;
    }
    

    function processCreateStats_1(gdObject) {
        this.nodeStatsFactory.push_2(10, this.name);
    }
    

    function processReleasedStats_1(gdObject) {
        this.nodeStatsFactory.push_2(11, this.name);
    }
    

    function processGD_1(gameLayerArray) {
        this.processGDStats_1(gameLayerArray);
        return false;
    }
    

    function processGDStats_1(gameLayerArray) {
        this.nodeStatsFactory.push_2(14, this.name);
    }
    

    function processGDGameLayer_3(gameLayer, x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processGDObject_3(gdObject, x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processSub_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processMotionSub_2(motionGestureEvent, lastMotionGestureInput) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processArraySub_1(gameLayerArray) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processC_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getReturnValue_0() {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function getName_0() {
        return this.name;
    }
}


