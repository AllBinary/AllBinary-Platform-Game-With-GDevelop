// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const KeyInterface = @import("org/allbinary/game/input/KeyInterface.zig").KeyInterface;
const DownGameKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownGameKeyEventListenerInterface.zig").DownGameKeyEventListenerInterface;
const DownKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownKeyEventListenerInterface.zig").DownKeyEventListenerInterface;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GameKeyEventListenerInterface = @import("org/allbinary/game/input/event/GameKeyEventListenerInterface.zig").GameKeyEventListenerInterface;
const RawKeyEventListener = @import("org/allbinary/game/input/event/RawKeyEventListener.zig").RawKeyEventListener;
const UpGameKeyEventListenerInterface = @import("org/allbinary/game/input/event/UpGameKeyEventListenerInterface.zig").UpGameKeyEventListenerInterface;
const BaseMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.zig").BaseMotionGestureEventListener;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDFormInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDFormInput";
    pub const java_virtual = true;
    pub const java_interfaces = .{ KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface };
    jdynamic: ?Object = null,
    // Implements KeyInterface
    // Implements DownGameKeyEventListenerInterface
    // Implements BaseMotionGestureEventListener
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
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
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
    

    pub fn onMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn onScrolledMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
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
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
};

