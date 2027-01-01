//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Integer = @import("java/lang/Integer.zig").Integer;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDNode = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNode";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nodeStatsFactory: ?*BaseGDNodeStats = null,
    currentRunnable: ?*Runnable = null,
    matchedForElse: bool = false,
    name: i32 = 0,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.commonStrings, Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return)));
        JavaRc.store(&this.nodeStatsFactory, Inheritance.upcast(?*BaseGDNodeStats, (Inheritance.jx(GDNodeStatsFactory.getInstance()) orelse return)));
        JavaRc.store(&this.currentRunnable, Inheritance.upcast(?*Runnable, (Inheritance.jx(NullRunnable.getInstance()) orelse return)));
        
        
    }
    

    pub fn create1(name: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: i32) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.name = name;
        _ = this.init();
    }
    

    pub fn init(self: *Self) void {
        _ = &self;
    }
    

    pub fn reset(self: *Self) void {
        JavaRc.store(&self.currentRunnable, Inheritance.upcast(@TypeOf(self.currentRunnable), (Inheritance.jx(NullRunnable.getInstance()) orelse return)));
    }
    

    // throws Exception
    pub fn process(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn processExtensionParams(self: *Self, objecArray: []?Object, intArray: []i32, longArray: []i64, floatArray: []f32) bool {
        _ = objecArray;
        _ = intArray;
        _ = longArray;
        _ = floatArray;
        _ = &self;
        return true;
    }
    

    pub fn processStats(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 2, self.name });
    }
    

    pub fn processStatsE(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 3, self.name });
    }
    

    // throws Exception
    pub fn processReleased(self: *Self) bool {
        const JReturn_8 = bool;
        _ = (Inheritance.jx(self.processReleasedStats()) orelse return Inheritance.none(JReturn_8));
        return true;
    }
    

    pub fn processReleasedStats(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 4, self.name });
    }
    

    // throws Exception
    pub fn processGameKey(self: *Self, gameKeyEvent: ?*GameKeyEvent) bool {
        _ = gameKeyEvent;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn processReleased1__GameKeyEvent(self: *Self, gameKeyEvent: ?*GameKeyEvent) bool {
        _ = gameKeyEvent;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn processKeyAsInteger(self: *Self, keyAsInteger: ?*Integer) bool {
        _ = keyAsInteger;
        _ = &self;
        return false;
    }
    

    // throws Exception
    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn processReleased1__Integer(self: *Self, keyAsInteger: ?*Integer) bool {
        _ = keyAsInteger;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn processMotion(self: *Self, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
        _ = motionGestureEvent;
        _ = lastMotionGestureInput;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn processScrolling(self: *Self, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
        _ = motionGestureEvent;
        _ = lastMotionGestureInput;
        _ = &self;
        return false;
    }
    

    pub fn processMotionStats(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 5, self.name });
    }
    

    // throws Exception
    pub fn processIndex(self: *Self, index: i32) bool {
        _ = index;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn processIndexStats(self: *Self, index: i32) void {
        _ = index;
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 6, self.name });
    }
    

    // throws Exception
    pub fn processEnd(self: *Self) void {
        _ = &self;
    }
    

    // throws Exception
    pub fn processIndexEnd(self: *Self, index: i32, createIndex: i32) void {
        _ = index;
        _ = createIndex;
        _ = &self;
    }
    

    // throws Exception
    pub fn processEndStats(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 7, self.name });
    }
    

    // throws Exception
    pub fn processCreate(self: *Self) bool {
        _ = &self;
        const JReturn_22 = bool;
        if (true) {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_22))); return Inheritance.none(JReturn_22); }
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateWithGDObject(self: *Self, gdObject: ?*GDObject) bool {
        _ = gdObject;
        _ = &self;
        const JReturn_23 = bool;
        if (true) {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_23))); return Inheritance.none(JReturn_23); }
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateByName(self: *Self, gdObject: ?*GDObject, createString: ?*String, createIndex: i32) bool {
        _ = gdObject;
        _ = createString;
        _ = createIndex;
        _ = &self;
        const JReturn_24 = bool;
        if (true) {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_24))); return Inheritance.none(JReturn_24); }
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateGD(self: *Self, gameLayerArray: []?*GDGameLayer) bool {
        _ = gameLayerArray;
        _ = &self;
        const JReturn_25 = bool;
        if (true) {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_25))); return Inheritance.none(JReturn_25); }
        }
        return true;
    }
    

    pub fn processCreateStats(self: *Self, gdObject: ?*GDObject) void {
        _ = gdObject;
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 10, self.name });
    }
    

    pub fn processReleasedStats1(self: *Self, gdObject: ?*GDObject) void {
        _ = gdObject;
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 11, self.name });
    }
    

    // throws Exception
    pub fn processGD(self: *Self, gameLayerArray: []?*GDGameLayer) bool {
        const JReturn_28 = bool;
        _ = (Inheritance.jx(self.processGDStats(gameLayerArray)) orelse return Inheritance.none(JReturn_28));
        return false;
    }
    

    pub fn processGDStats(self: *Self, gameLayerArray: []?*GDGameLayer) void {
        _ = gameLayerArray;
        _ = Inheritance.call((JavaRc.rd(self.nodeStatsFactory) orelse { Inheritance.raiseNull(); return; }), "push", .{ 14, self.name });
    }
    

    pub fn processGDGameLayer(self: *Self, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
        _ = gameLayer;
        _ = x;
        _ = y;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    pub fn processGDObject(self: *Self, gdObject: ?*GDObject, x: i32, y: i32) void {
        _ = gdObject;
        _ = x;
        _ = y;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    // throws Exception
    pub fn processSub(self: *Self) void {
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    // throws Exception
    pub fn processMotionSub(self: *Self, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
        _ = motionGestureEvent;
        _ = lastMotionGestureInput;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    // throws Exception
    pub fn processArraySub(self: *Self, gameLayerArray: []?*GDGameLayer) void {
        _ = gameLayerArray;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    // throws Exception
    pub fn processC(self: *Self) bool {
        _ = &self;
        const JReturn_35 = bool;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_35))); return Inheritance.none(JReturn_35); }
    }
    

    pub fn getReturnValue(self: *Self) ?Object {
        _ = &self;
        const JReturn_36 = ?Object;
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse return Inheritance.none(JReturn_36)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "NULL_OBJECT").*)));
    }
    

    pub fn getName(self: *Self) i64 {
        return @as(i64, self.name);
    }
};

