// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKey = @import("org/allbinary/game/input/GameKey.zig").GameKey;
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;

pub const GDItemAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDItemAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    gameKeyFactory: ?*GameKeyFactory = null,
    hasFocus_Field: bool = false,

    fn initFields(this: *Self) void {
        this.gameKeyFactory = Inheritance.upcast(?*GameKeyFactory, GameKeyFactory.getInstance());
        this.hasFocus_Field = false;
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn select(self: *Self, gameKey: ?*GameKey, keyCode: i32) i32 {
        _ = gameKey;
        _ = keyCode;
        _ = &self;
        return 0;
    }
    

    pub fn onMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn keyPressed(self: *Self, keyCode: i32) void {
        _ = keyCode;
        _ = &self;
    }
    

    pub fn isFocusable(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn setFocus(self: *Self, hasFocus_: bool) void {
        self.hasFocus_Field = hasFocus_;
    }
    

    pub fn hasFocus(self: *Self) bool {
        return self.hasFocus_Field;
    }
    

    pub fn traverse(self: *Self, gameKeyCode: i32, top: i32, bottom: i32, action: bool) i32 {
        _ = gameKeyCode;
        _ = top;
        _ = bottom;
        _ = action;
        _ = &self;
        return 0;
    }
};

