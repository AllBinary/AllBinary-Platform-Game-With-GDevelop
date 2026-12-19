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
const allocator = std.heap.page_allocator;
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.rectangleFilledAnimation = ARectangleFilledAnimation.create();
        this.x = 0;
        this.y = 0;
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
    

    pub fn nextFrame(self: *Self) void {
        _ = &self;
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call(self.rectangleFilledAnimation.?, "setBasicColorP", .{ basicColor });
    }
    

    pub fn addFillRectangle(self: *Self, x: i32, y: i32, x2: i32, y2: i32) void {
        Inheritance.fieldPointer(self.rectangleFilledAnimation.?, "x").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.rectangleFilledAnimation.?, "x").*), x);
        Inheritance.fieldPointer(self.rectangleFilledAnimation.?, "y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.rectangleFilledAnimation.?, "y").*), y);
        _ = Inheritance.call(self.rectangleFilledAnimation.?, "setWidth", .{ x2 - x });
        _ = Inheritance.call(self.rectangleFilledAnimation.?, "setHeight", .{ y2 - y });
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = Inheritance.call(self.rectangleFilledAnimation.?, "paintXY", .{ graphics, self.x, self.y });
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        _ = graphics;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
};

