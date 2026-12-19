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
// package org.allbinary.animation.compound

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//Similar to Slider
pub const ScrollBarAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.compound.ScrollBarAnimation";
    pub const java_numeric_methods = .{ .{ "setValue2", "setValue2" }, };
    base: IndexedAnimation = undefined,
    animationInterfaceArray: []?*IndexedAnimation = &.{},
    width: i32 = 0,
    height: i32 = 0,
    dy: i32 = 0,
    value: i32 = 0,
    hasFocus: bool = false,

    fn initFields(this: *Self) void {
        
        
        
        
        this.value = 0;
        this.hasFocus = false;
    }
    

    pub fn create4(animationInterfaceArray: []?*IndexedAnimation, width: i32, height: i32, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(animationInterfaceArray, width, height, animationBehavior);
        return this;
    }

    pub fn jinit4(this: *Self, animationInterfaceArray: []?*IndexedAnimation, width: i32, height: i32, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior });
        this.initFields();
        this.animationInterfaceArray = animationInterfaceArray;
        this.dy = Inheritance.call(this.animationInterfaceArray[@intCast(3)].?, "getDy", .{  });
        this.width = width;
        this.height = height;
        Inheritance.bindOverrides(this);
    }
    

    pub fn dxhack(self: *Self) i32 {
        if (J2MEUtil.isHTML()) {
            return @divTrunc(self.height * 2, 3);
        } else {
            return self.height;
        }
    }
    

    pub fn setFrame(self: *Self, frameIndex: i32) void {
        {
            var index: i32 = @as(i32, @intCast(self.animationInterfaceArray.len));
            while (value_N66345: { index -= 1; break :value_N66345 index; } >= 0) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "setFrame", .{ frameIndex });
            }
        }
    }
    

    pub fn getFrame(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(0)].?, "getFrame", .{  });
    }
    

    pub fn getSize(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(0)].?, "getSize", .{  });
    }
    

    pub fn previousFrame(self: *Self) void {
        {
            var index: i32 = @as(i32, @intCast(self.animationInterfaceArray.len));
            while (value_N66649: { index -= 1; break :value_N66649 index; } >= 0) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "previousFrame", .{  });
            }
        }
    }
    

    pub fn setSequence(self: *Self, sequence: []i32) void {
        _ = sequence;
        _ = &self;
    }
    

    pub fn getSequence(self: *Self) []i32 {
        _ = &self;
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    // throws Exception
    pub fn nextFrame(self: *Self) void {
        {
            var index: i32 = @as(i32, @intCast(self.animationInterfaceArray.len));
            while (value_N66916: { index -= 1; break :value_N66916 index; } >= 0) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "nextFrame", .{  });
            }
        }
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const size: i32 = @as(i32, @intCast(self.animationInterfaceArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "paintXY", .{ graphics, x, y });
            }
        }
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        const size: i32 = @as(i32, @intCast(self.animationInterfaceArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "paintThreedXYZ", .{ graphics, x, y, z });
            }
        }
    }
    

    pub fn getAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return self.animationInterfaceArray;
    }
    

    pub fn setAnimationInterfaceArray(self: *Self, animationInterfaceArray: []?*IndexedAnimation) void {
        self.animationInterfaceArray = animationInterfaceArray;
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        if (value >= 0 and value < 101) {
            self.value = value;
            const newDy: i32 = self.dy + (@divTrunc(value * self.height, 100));
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "setDy", .{ newDy });
        }
    }
    

    pub fn setValue2(self: *Self, thumbY: i32) void {
        var usedThumbX: i32 = thumbY;
        const maxY: i32 = self.height;
        if (thumbY >= self.dy and thumbY < self.dy + self.height) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        var value: i32 = (@divTrunc(100 * usedThumbX, self.height));
        if (value > 100) {
            value = 100;
        }
        _ = Inheritance.call(self, "setValue", .{ value });
    }
    

    pub fn getThumbDy(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "getDy", .{  });
    }
    

    pub fn getThumbHeight(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "getHeight", .{  });
    }
    

    pub fn getValue(self: *Self) i32 {
        return self.value;
    }
    

    pub fn setFocus(self: *Self, hasFocus: bool) void {
        self.hasFocus = hasFocus;
    }
};

