// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DownKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownKeyEventListenerInterface.zig").DownKeyEventListenerInterface;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const RawKeyEventListener = @import("org/allbinary/game/input/event/RawKeyEventListener.zig").RawKeyEventListener;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const GDGameLayerItemStateListener = @import("org/allbinary/game/layer/form/GDGameLayerItemStateListener.zig").GDGameLayerItemStateListener;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDForm";
    pub const java_virtual = true;
    pub const java_interfaces = .{ RawKeyEventListener, DownKeyEventListenerInterface };
    jdynamic: ?Object = null,
    // Implements RawKeyEventListener
    // Implements DownKeyEventListenerInterface
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn onEventRaw(self: *Self, keyCode: i32, deviceId: i32, repeated: bool) void {
        _ = keyCode;
        _ = deviceId;
        _ = repeated;
        _ = &self;
    }
    

    pub fn submit(self: *Self) void {
        _ = &self;
    }
    

    pub fn open(self: *Self) void {
        _ = &self;
    }
    

    // throws Exception
    pub fn close(self: *Self) void {
        _ = &self;
    }
    

    pub fn onMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn onPressGameKeyEvent(self: *Self, gameKeyEvent: ?*GameKeyEvent) void {
        _ = gameKeyEvent;
        _ = &self;
    }
    

    pub fn onDownGameKeyEvent(self: *Self, gameKeyEvent: ?*GameKeyEvent) void {
        _ = gameKeyEvent;
        _ = &self;
    }
    

    // throws Exception
    pub fn onDownKeyEvent(self: *Self, keyInteger: ?*GameKeyEvent) void {
        _ = keyInteger;
        _ = &self;
    }
    

    // throws Exception
    pub fn onDownKey(self: *Self, keyInteger: ?*Integer) void {
        _ = keyInteger;
        _ = &self;
    }
    

    pub fn onUpGameKeyEvent(self: *Self, gameKeyEvent: ?*GameKeyEvent) void {
        _ = gameKeyEvent;
        _ = &self;
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = &self;
    }
    

    pub fn append(self: *Self, gameLayerAsItem: ?*GDGameLayer) i32 {
        _ = gameLayerAsItem;
        _ = &self;
        return -1;
    }
    

    pub fn delete(self: *Self, itemNum: i32) void {
        _ = itemNum;
        _ = &self;
    }
    

    pub fn deleteAll(self: *Self) void {
        _ = &self;
    }
    

    pub fn get(self: *Self, itemNum: i32) ?*GDGameLayer {
        _ = itemNum;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getHeight(self: *Self) i32 {
        _ = &self;
        return -1;
    }
    

    pub fn getWidth(self: *Self) i32 {
        _ = &self;
        return -1;
    }
    

    pub fn insert(self: *Self, itemNum: i32, gameLayerAsItem: ?*GDGameLayer) void {
        _ = itemNum;
        _ = gameLayerAsItem;
        _ = &self;
    }
    

    pub fn set(self: *Self, itemNum: i32, gameLayerAsItem: ?*GDGameLayer) void {
        _ = itemNum;
        _ = gameLayerAsItem;
        _ = &self;
    }
    

    pub fn setItemStateListener(self: *Self, iListener: ?*GDGameLayerItemStateListener) void {
        _ = iListener;
        _ = &self;
    }
    

    pub fn size(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn fireItemStateListener1(self: *Self, gameLayerAsItem: ?*GDGameLayer) void {
        _ = gameLayerAsItem;
        _ = &self;
    }
    

    pub fn fireItemStateListener(self: *Self) void {
        _ = &self;
    }
    

    pub fn hideNotify(self: *Self) void {
        _ = &self;
    }
    

    pub fn keyPressed(self: *Self, keyCode: i32) void {
        _ = keyCode;
        _ = &self;
    }
    

    pub fn keyReleased(self: *Self, keyCode: i32) void {
        _ = keyCode;
        _ = &self;
    }
    

    pub fn keyRepeated(self: *Self, keyCode: i32) void {
        _ = keyCode;
        _ = &self;
    }
    

    pub fn keyPressedByDevice(self: *Self, keyCode: i32, deviceId: i32) void {
        _ = keyCode;
        _ = deviceId;
        _ = &self;
    }
    

    pub fn keyReleasedByDevice(self: *Self, keyCode: i32, deviceId: i32) void {
        _ = keyCode;
        _ = deviceId;
        _ = &self;
    }
    

    pub fn showNotify(self: *Self) void {
        _ = &self;
    }
    

    pub fn traverse(self: *Self, keyCode: i32, top: i32, bottom: i32) i32 {
        _ = keyCode;
        _ = top;
        _ = bottom;
        _ = &self;
        return -1;
    }
    

    pub fn getTopVisibleIndex(self: *Self, top: i32) i32 {
        _ = top;
        _ = &self;
        return -1;
    }
    

    pub fn getBottomVisibleIndex(self: *Self, bottom: i32) i32 {
        _ = bottom;
        _ = &self;
        return -1;
    }
    

    pub fn getHeightToItem(self: *Self, itemIndex: i32) i32 {
        _ = itemIndex;
        _ = &self;
        return -1;
    }
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
};

