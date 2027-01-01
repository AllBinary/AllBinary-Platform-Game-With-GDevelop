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
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const ARectangleFilledAnimation = @import("org/allbinary/animation/vector/ARectangleFilledAnimation.zig").ARectangleFilledAnimation;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;

pub const GDRectOnlyPrimitiveDrawing = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing";
    base: Animation = undefined,
    logUtil: ?*LogUtil = null,
    rectangleFilledAnimation: ?*ARectangleFilledAnimation = null,
    x: i32 = 0,
    y: i32 = 0,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.rectangleFilledAnimation, (Inheritance.jx(ARectangleFilledAnimation.create()) orelse return));
        
        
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn nextFrame(self: *Self) void {
        _ = &self;
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = (JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }).base.setBasicColorP(basicColor);
    }
    

    pub fn addFillRectangle(self: *Self, x: i32, y: i32, x2: i32, y2: i32) void {
        Inheritance.fieldPointer((JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }), "x").* = x;
        Inheritance.fieldPointer((JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }), "y").* = y;
        _ = (Inheritance.jx((JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }).base.setWidth((x2 -% x))) orelse return);
        _ = (JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }).base.setHeight((y2 -% y));
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = (JavaRc.rd(self.rectangleFilledAnimation) orelse { Inheritance.raiseNull(); return; }).paintXY(graphics, self.x, self.y);
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        _ = graphics;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
};

