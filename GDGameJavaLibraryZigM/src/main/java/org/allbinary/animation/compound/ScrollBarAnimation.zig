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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        _ = this;
        
        
        
        
        
        
    }
    

    pub fn create4(animationInterfaceArray: []?*IndexedAnimation, width: i32, height: i32, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(animationInterfaceArray, width, height, animationBehavior);
        return this;
    }

    pub fn jinit4(this: *Self, animationInterfaceArray: []?*IndexedAnimation, width: i32, height: i32, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.animationInterfaceArray, animationInterfaceArray);
        this.dy = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(this.animationInterfaceArray, 3) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "getDy", .{  })) orelse return);
        this.width = width;
        this.height = height;
        Inheritance.bindOverrides(this);
    }
    

    pub fn dxhack(self: *Self) i32 {
        const JReturn_2 = i32;
        if ((Inheritance.jx(J2MEUtil.isHTML()) orelse return Inheritance.none(JReturn_2))) {
            return @divTrunc((self.height *% @as(i32, 2)), @as(i32, 3));
        } else {
            return self.height;
        }
    }
    

    pub fn setFrame(self: *Self, frameIndex: i32) void {
        {
            var index: i32 = (Inheritance.arrayLength(self.animationInterfaceArray) orelse return);
            while ((value_N66445: { index -%= 1; break :value_N66445 index; } >= @as(i32, 0))) {
            const jrcl_N66366 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66366);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setFrame", .{ frameIndex })) orelse return);
            }
        }
    }
    

    pub fn getFrame(self: *Self) i32 {
        const JReturn_5 = i32;
        return Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, 0) orelse return Inheritance.none(JReturn_5)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getFrame", .{  });
    }
    

    pub fn getSize(self: *Self) i32 {
        const JReturn_6 = i32;
        return Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, 0) orelse return Inheritance.none(JReturn_6)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "getSize", .{  });
    }
    

    pub fn previousFrame(self: *Self) void {
        {
            var index: i32 = (Inheritance.arrayLength(self.animationInterfaceArray) orelse return);
            while ((value_N66820: { index -%= 1; break :value_N66820 index; } >= @as(i32, 0))) {
            const jrcl_N66754 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66754);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "previousFrame", .{  })) orelse return);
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
            var index: i32 = (Inheritance.arrayLength(self.animationInterfaceArray) orelse return);
            while ((value_N67134: { index -%= 1; break :value_N67134 index; } >= @as(i32, 0))) {
            const jrcl_N67068 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67068);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "nextFrame", .{  })) orelse return);
            }
        }
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const size: i32 = (Inheritance.arrayLength(self.animationInterfaceArray) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67310 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67310);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "paintXY", .{ graphics, x, y })) orelse return);
            }
        }
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        const size: i32 = (Inheritance.arrayLength(self.animationInterfaceArray) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67638 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67638);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "paintThreedXYZ", .{ graphics, x, y, z })) orelse return);
            }
        }
    }
    

    pub fn getAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return JavaRc.rd(self.animationInterfaceArray);
    }
    

    pub fn setAnimationInterfaceArray(self: *Self, animationInterfaceArray: []?*IndexedAnimation) void {
        JavaRc.store(&self.animationInterfaceArray, animationInterfaceArray);
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        if (((value >= @as(i32, 0)) and (value < @as(i32, 101)))) {
            self.value = value;
            const newDy: i32 = (self.dy +% (@divTrunc((value *% self.height), @as(i32, 100))));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, 3) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setDy", .{ newDy })) orelse return);
        }
    }
    

    pub fn setValue2(self: *Self, thumbY: i32) void {
        var usedThumbX: i32 = thumbY;
        const maxY: i32 = self.height;
        if (((thumbY >= self.dy) and (thumbY < (self.dy +% self.height)))) {
        } else if ((thumbY < @as(i32, 0))) {
            usedThumbX = 0;
        } else if ((thumbY > maxY)) {
            usedThumbX = maxY;
        }
        var value: i32 = ((Inheritance.quotient(i32, (@as(i32, 100) *% usedThumbX), self.height) orelse return));
        if ((value > @as(i32, 100))) {
            value = 100;
        }
        _ = self.setValue(value);
    }
    

    pub fn getThumbDy(self: *Self) i32 {
        const JReturn_21 = i32;
        return Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, 3) orelse return Inheritance.none(JReturn_21)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "getDy", .{  });
    }
    

    pub fn getThumbHeight(self: *Self) i32 {
        const JReturn_22 = i32;
        return Inheritance.call((JavaRc.rd((Inheritance.at(self.animationInterfaceArray, 3) orelse return Inheritance.none(JReturn_22)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "getHeight", .{  });
    }
    

    pub fn getValue(self: *Self) i32 {
        return self.value;
    }
    

    pub fn setFocus(self: *Self, hasFocus: bool) void {
        self.hasFocus = hasFocus;
    }
};

