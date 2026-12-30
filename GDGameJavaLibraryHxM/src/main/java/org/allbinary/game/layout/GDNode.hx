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
package org.allbinary.game.layout;

import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.NullRunnable;

class GDNode {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final nodeStatsFactory : BaseGDNodeStats = GDNodeStatsFactory.getInstance();
    public var currentRunnable : Runnable = NullRunnable.getInstance();
    public var matchedForElse : Bool = false;
    private final name : Int;
    public function new(name : Int) {
        this.name = name;
        this.init();
    }

    public function init() : Void {
    }

    public function reset() : Void {
        this.currentRunnable = NullRunnable.getInstance();
    }

    // throws Exception
    public function process() : Bool {
        return true;
    }

    public function processExtensionParams(objecArray : haxe.ds.Vector<Any>, intArray : haxe.ds.Vector<Int>, longArray : haxe.ds.Vector<haxe.Int64>, floatArray : haxe.ds.Vector<Float>) : Bool {
        return true;
    }

    public function processStats() : Void {
        this.nodeStatsFactory.push(2, this.name);
    }

    public function processStatsE() : Void {
        this.nodeStatsFactory.push(3, this.name);
    }

    public function processReleased(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.processReleased_();
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], GameKeyEvent))) {
            return this.processReleased_GameKeyEvent(args[0]);
        }
        if (args.length == 1) {
            return this.processReleased_Integer(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: processReleased");
    }

    // throws Exception
    public function processReleased_() : Bool {
        this.processReleasedStats();
        return true;
    }

    public function processReleasedStats(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.processReleasedStats_();
            return null;
        }
        if (args.length == 1) {
            this.processReleasedStats_GDObject(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: processReleasedStats");
    }

    public function processReleasedStats_() : Void {
        this.nodeStatsFactory.push(4, this.name);
    }

    // throws Exception
    public function processGameKey(gameKeyEvent : GameKeyEvent) : Bool {
        return false;
    }

    // throws Exception
    public function processReleased_GameKeyEvent(gameKeyEvent : GameKeyEvent) : Bool {
        return false;
    }

    // throws Exception
    public function processKeyAsInteger(keyAsInteger : Null<Int>) : Bool {
        return false;
    }

    // throws Exception
    public function processReleased_Integer(keyAsInteger : Null<Int>) : Bool {
        return false;
    }

    // throws Exception
    public function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return false;
    }

    // throws Exception
    public function processScrolling(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        return false;
    }

    public function processMotionStats(motionGestureEvent : MotionGestureEvent) : Void {
        this.nodeStatsFactory.push(5, this.name);
    }

    // throws Exception
    public function processIndex(index : Int) : Bool {
        return false;
    }

    // throws Exception
    public function processIndexStats(index : Int) : Void {
        this.nodeStatsFactory.push(6, this.name);
    }

    // throws Exception
    public function processEnd() : Void {
    }

    // throws Exception
    public function processIndexEnd(index : Int, createIndex : Int) : Void {
    }

    // throws Exception
    public function processEndStats() : Void {
        this.nodeStatsFactory.push(7, this.name);
    }

    // throws Exception
    public function processCreate() : Bool {
        if (true) {
            throw new jre.lang.JavaException();
        }
        return true;
    }

    // throws Exception
    public function processCreateWithGDObject(gdObject : GDObject) : Bool {
        if (true) {
            throw new jre.lang.JavaException();
        }
        return true;
    }

    // throws Exception
    public function processCreateByName(gdObject : GDObject, createString : String, createIndex : Int) : Bool {
        if (true) {
            throw new jre.lang.JavaException();
        }
        return true;
    }

    // throws Exception
    public function processCreateGD(gameLayerArray : haxe.ds.Vector<GDGameLayer>) : Bool {
        if (true) {
            throw new jre.lang.JavaException();
        }
        return true;
    }

    public function processCreateStats(gdObject : GDObject) : Void {
        this.nodeStatsFactory.push(10, this.name);
    }

    public function processReleasedStats_GDObject(gdObject : GDObject) : Void {
        this.nodeStatsFactory.push(11, this.name);
    }

    // throws Exception
    public function processGD(gameLayerArray : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.processGDStats(gameLayerArray);
        return false;
    }

    public function processGDStats(gameLayerArray : haxe.ds.Vector<GDGameLayer>) : Void {
        this.nodeStatsFactory.push(14, this.name);
    }

    public function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processSub() : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processArraySub(gameLayerArray : haxe.ds.Vector<GDGameLayer>) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processC() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getReturnValue() : Any {
        return NullUtil.getInstance().NULL_OBJECT;
    }

    public function getName() : haxe.Int64 {
        return haxe.Int64.ofInt(this.name);
    }

}

