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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

pub const GDPrimitiveDrawingAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface };
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    clearBetweenFrames: bool = false,
    absolute: bool = false,
    filled: bool = false,
    outlineSize: i32 = 0,
    outlineColor: i32 = 0,
    fillColor: i32 = 0,
    // Implements AnimationInterfaceFactoryInterface
    // Implements ProceduralAnimationInterfaceFactoryInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
        
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(this, "create5", .{ false, true, 1, 0, 0xffffff }); if (Inheritance.thrown()) return;
    }
    

    pub fn create5(absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(absolute, filled, outlineSize, outlineColor, fillColor);
        return this;
    }

    pub fn jinit5(this: *Self, absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32) void {
        _ = &this;
        Inheritance.construct(this, "create6", .{ absolute, filled, outlineSize, outlineColor, fillColor, true }); if (Inheritance.thrown()) return;
    }
    

    pub fn create6(absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32, clearBetweenFrames: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit6(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames);
        return this;
    }

    pub fn jinit6(this: *Self, absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32, clearBetweenFrames: bool) void {
        _ = &this;
        this.initFields();
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = Inheritance.larger(i32, @as(i32, 0), outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
    }
    

    pub fn drawing(self: *Self) ?*GDPrimitiveDrawing {
        const JReturn_4 = ?*GDPrimitiveDrawing;
        const drawing_: ?*GDPrimitiveDrawing = (Inheritance.jx(GDPrimitiveDrawing.create()) orelse return Inheritance.none(JReturn_4));
        Inheritance.fieldPointer((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "clearBetweenFrames").* = self.clearBetweenFrames;
        Inheritance.fieldPointer((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "absolute").* = self.absolute;
        Inheritance.fieldPointer((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "filled").* = self.filled;
        Inheritance.fieldPointer((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "outlineSize").* = self.outlineSize;
        _ = (Inheritance.jx((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).color(false, self.outlineColor)) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx((drawing_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).color(true, self.fillColor)) orelse return Inheritance.none(JReturn_4));
        return Inheritance.upcast(?*GDPrimitiveDrawing, drawing_);
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        _ = instanceId;
        return Inheritance.upcast(?*Animation, self.drawing());
    }
    

    // throws Exception
    pub fn getInstanceAnimation(self: *Self, animationInterface: ?*Animation) ?*Animation {
        _ = animationInterface;
        return Inheritance.upcast(?*Animation, self.drawing());
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        _ = scaleProperties;
        _ = &self;
    }
};

