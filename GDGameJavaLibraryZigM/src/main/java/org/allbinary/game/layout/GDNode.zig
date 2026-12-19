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
const allocator = std.heap.page_allocator;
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
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nodeStatsFactory: ?*BaseGDNodeStats = null,
    currentRunnable: ?*Runnable = null,
    name: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.currentRunnable = Inheritance.upcast(?*Runnable, NullRunnable.getInstance());
        
    }
    

    pub fn create1(name: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: i32) void {
        _ = &this;
        this.initFields();
        this.name = name;
        _ = Inheritance.call(this, "init", .{  });
    }
    

    pub fn init(self: *Self) void {
        _ = &self;
    }
    

    pub fn reset(self: *Self) void {
        self.currentRunnable = Inheritance.upcast(@TypeOf(self.currentRunnable), NullRunnable.getInstance());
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
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 2, self.name });
    }
    

    pub fn processStatsE(self: *Self) void {
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 3, self.name });
    }
    

    // throws Exception
    pub fn processReleased(self: *Self) bool {
        _ = Inheritance.call(self, "processReleasedStats", .{  });
        return true;
    }
    

    pub fn processReleasedStats(self: *Self) void {
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 4, self.name });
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
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 5, self.name });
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
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 6, self.name });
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
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 7, self.name });
    }
    

    // throws Exception
    pub fn processCreate(self: *Self) bool {
        _ = &self;
        if (true) {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateWithGDObject(self: *Self, gdObject: ?*GDObject) bool {
        _ = gdObject;
        _ = &self;
        if (true) {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateByName(self: *Self, gdObject: ?*GDObject, createString: ?*String, createIndex: i32) bool {
        _ = gdObject;
        _ = createString;
        _ = createIndex;
        _ = &self;
        if (true) {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateGD(self: *Self, gameLayerArray: []?*GDGameLayer) bool {
        _ = gameLayerArray;
        _ = &self;
        if (true) {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
        return true;
    }
    

    pub fn processCreateStats(self: *Self, gdObject: ?*GDObject) void {
        _ = gdObject;
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 10, self.name });
    }
    

    pub fn processReleasedStats1(self: *Self, gdObject: ?*GDObject) void {
        _ = gdObject;
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 11, self.name });
    }
    

    // throws Exception
    pub fn processGD(self: *Self, gameLayerArray: []?*GDGameLayer) bool {
        _ = Inheritance.call(self, "processGDStats", .{ gameLayerArray });
        return false;
    }
    

    pub fn processGDStats(self: *Self, gameLayerArray: []?*GDGameLayer) void {
        _ = gameLayerArray;
        _ = Inheritance.call(self.nodeStatsFactory.?, "push", .{ 14, self.name });
    }
    

    pub fn processGDGameLayer(self: *Self, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
        _ = gameLayer;
        _ = x;
        _ = y;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn processGDObject(self: *Self, gdObject: ?*GDObject, x: i32, y: i32) void {
        _ = gdObject;
        _ = x;
        _ = y;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn processSub(self: *Self) void {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn processMotionSub(self: *Self, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
        _ = motionGestureEvent;
        _ = lastMotionGestureInput;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn processArraySub(self: *Self, gameLayerArray: []?*GDGameLayer) void {
        _ = gameLayerArray;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn processC(self: *Self) bool {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getReturnValue(self: *Self) ?Object {
        _ = &self;
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*));
    }
    

    pub fn getName(self: *Self) i64 {
        return Inheritance.number(i64, self.name);
    }
};

