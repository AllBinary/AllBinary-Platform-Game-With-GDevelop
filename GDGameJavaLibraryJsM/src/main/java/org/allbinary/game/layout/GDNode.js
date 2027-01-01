/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2011 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { RuntimeException } from '../../../../java/lang/RuntimeException.js';
import { GameKeyEvent } from '../../../../org/allbinary/game/input/event/GameKeyEvent.js';
//not GWT import const MotionGestureEvent
//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
//not plain js import { NullRunnable } 
const NullRunnable = globalThis.org.allbinary.thread.NullRunnable;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDNodeStatsFactory } from './GDNodeStatsFactory.js';
//sameFolderImports - not GWT import - same folder const GDObject
export class GDNode extends Object {
    constructor(name) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.nodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.currentRunnable = NullRunnable.getInstance();
        this.matchedForElse = false;
        this.name = name;
        this.init();
    }
    init() {
    }
    reset() {
        this.currentRunnable = NullRunnable.getInstance();
    }
    //@Throws(Exception.constructor)
    process() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    processExtensionParams(objecArray, intArray, longArray, floatArray) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    processStats() {
        this.nodeStatsFactory.push(2, this.name);
    }
    processStatsE() {
        this.nodeStatsFactory.push(3, this.name);
    }
    processReleased(...args) {
        if (args.length === 1 && args[0] instanceof GameKeyEvent)
            return this.processReleased$overload2(args[0]);
        if (args.length === 0)
            return this.processReleased$overload1();
        if (args.length === 1 && args[0] == null)
            return this.processReleased$overload2(args[0]);
        if (args.length === 1)
            return this.processReleased$overload3(args[0]);
        if (args.length === 1)
            return this.processReleased$overload2(args[0]);
        throw new TypeError('No matching overload: processReleased');
    }
    //@Throws(Exception.constructor)
    processReleased$overload1() {
        this.processReleasedStats$overload1();
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    processReleasedStats(...args) {
        if (args.length === 0)
            return this.processReleasedStats$overload1();
        if (args.length === 1)
            return this.processReleasedStats$overload2(args[0]);
        throw new TypeError('No matching overload: processReleasedStats');
    }
    processReleasedStats$overload1() {
        this.nodeStatsFactory.push(4, this.name);
    }
    //@Throws(Exception.constructor)
    processGameKey(gameKeyEvent) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processReleased$overload2(gameKeyEvent) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processKeyAsInteger(keyAsInteger) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processReleased$overload3(keyAsInteger) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processMotion(motionGestureEvent, lastMotionGestureInput) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processScrolling(motionGestureEvent, lastMotionGestureInput) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    processMotionStats(motionGestureEvent) {
        this.nodeStatsFactory.push(5, this.name);
    }
    //@Throws(Exception.constructor)
    processIndex(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processIndexStats(index) {
        this.nodeStatsFactory.push(6, this.name);
    }
    //@Throws(Exception.constructor)
    processEnd() {
    }
    //@Throws(Exception.constructor)
    processIndexEnd(index, createIndex) {
    }
    //@Throws(Exception.constructor)
    processEndStats() {
        this.nodeStatsFactory.push(7, this.name);
    }
    //@Throws(Exception.constructor)
    processCreate() {
        if (true)
            throw new RuntimeException();
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    processCreateWithGDObject(gdObject) {
        if (true)
            throw new RuntimeException();
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    processCreateByName(gdObject, createString, createIndex) {
        if (true)
            throw new RuntimeException();
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    processCreateGD(gameLayerArray) {
        if (true)
            throw new RuntimeException();
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    processCreateStats(gdObject) {
        this.nodeStatsFactory.push(10, this.name);
    }
    processReleasedStats$overload2(gdObject) {
        this.nodeStatsFactory.push(11, this.name);
    }
    //@Throws(Exception.constructor)
    processGD(gameLayerArray) {
        this.processGDStats(gameLayerArray);
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    processGDStats(gameLayerArray) {
        this.nodeStatsFactory.push(14, this.name);
    }
    processGDGameLayer(gameLayer, x, y) {
        throw new RuntimeException();
    }
    processGDObject(gdObject, x, y) {
        throw new RuntimeException();
    }
    //@Throws(Exception.constructor)
    processSub() {
        throw new RuntimeException();
    }
    //@Throws(Exception.constructor)
    processMotionSub(motionGestureEvent, lastMotionGestureInput) {
        throw new RuntimeException();
    }
    //@Throws(Exception.constructor)
    processArraySub(gameLayerArray) {
        throw new RuntimeException();
    }
    //@Throws(Exception.constructor)
    processC() {
        throw new RuntimeException();
    }
    getReturnValue() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return NullUtil.getInstance().NULL_OBJECT;
    }
    getName() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.name;
    }
}
