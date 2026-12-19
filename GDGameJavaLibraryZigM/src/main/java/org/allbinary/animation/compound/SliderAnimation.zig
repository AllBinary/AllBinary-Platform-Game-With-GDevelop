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
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const CustomTextAnimation = @import("org/allbinary/animation/text/CustomTextAnimation.zig").CustomTextAnimation;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

//Similar to ScollBar
pub const SliderAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.compound.SliderAnimation";
    pub const java_numeric_methods = .{ .{ "setValue2", "setValue2" }, };
    base: IndexedAnimation = undefined,
    animationInterfaceArray: []?*IndexedAnimation = &.{},
    width: i32 = 0,
    height: i32 = 0,
    dx: i32 = 0,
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
        this.dx = Inheritance.call(this.animationInterfaceArray[@intCast(3)].?, "getDx", .{  });
        this.width = width;
        this.height = height;
        const animation: ?*Animation = Inheritance.upcast(?*Animation, this.animationInterfaceArray[@intCast(4)]);
        if ((jclinit_N66196: { Inheritance.clinit(SWTUtil); break :jclinit_N66196 SWTUtil.isSWT; })) {
            const h: i32 = Inheritance.call(this, "dxhack", .{  });
            _ = Inheritance.call(animation.?, "setDy", .{ @divTrunc(-h, 3) * 2 });
        } else {
            const h: i32 = Inheritance.call(this, "dxhack", .{  });
            _ = Inheritance.call(animation.?, "setDy", .{ -h + (@divTrunc(h, 10)) });
        }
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
            while (value_N66719: { index -= 1; break :value_N66719 index; } >= 0) {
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
            while (value_N67023: { index -= 1; break :value_N67023 index; } >= 0) {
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
            while (value_N67290: { index -= 1; break :value_N67290 index; } >= 0) {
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
            const newDx: i32 = self.dx + (@divTrunc(value * self.width, 100));
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "setDx", .{ newDx });
            const customTextAnimation: ?*CustomTextAnimation = Inheritance.upcast(?*CustomTextAnimation, (Inheritance.cast(?*CustomTextAnimation, self.animationInterfaceArray[@intCast(4)])));
            _ = Inheritance.call(customTextAnimation.?, "setText", .{ String.valueOf(self.value) });
            _ = Inheritance.call(customTextAnimation.?, "setDx", .{ Inheritance.arithmetic(.subtract, newDx + (@divTrunc(Inheritance.call(self, "getThumbWidth", .{  }), 2)), (Inheritance.divide(Inheritance.call(customTextAnimation.?, "getWidth", .{  }), 2))) });
        }
    }
    

    pub fn setValue2(self: *Self, thumbX: i32) void {
        var usedThumbX: i32 = thumbX;
        const maxX: i32 = self.width;
        if (thumbX >= self.dx and thumbX < self.dx + self.width) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        var value: i32 = (@divTrunc(100 * usedThumbX, self.width));
        if (value > 100) {
            value = 100;
        }
        _ = Inheritance.call(self, "setValue", .{ value });
    }
    

    pub fn getThumbDx(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "getDx", .{  });
    }
    

    pub fn getThumbWidth(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(3)].?, "getWidth", .{  });
    }
    

    pub fn getValue(self: *Self) i32 {
        return self.value;
    }
    

    pub fn setFocus(self: *Self, hasFocus: bool) void {
        self.hasFocus = hasFocus;
    }
};

