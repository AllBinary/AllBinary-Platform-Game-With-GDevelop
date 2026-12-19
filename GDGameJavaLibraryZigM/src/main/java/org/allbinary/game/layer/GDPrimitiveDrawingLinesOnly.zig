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
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const LinePathAnimation = Animation.LinePathAnimation;

pub const GDPrimitiveDrawingLinesOnly = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly";
    pub const java_numeric_methods = .{ .{ "addLineV2", "addLineV2" }, };
    base: Animation = undefined,
    logUtil: ?*LogUtil = null,
    pointFactory: ?*PointFactory = null,
    NULL_ALLBINARY_LAYER: ?*AllBinaryLayer = null,
    colorAnimation: ?*Animation = null,
    linePathAnimation: ?*LinePathAnimation = null,
    pointList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.NULL_ALLBINARY_LAYER = Inheritance.upcast(?*AllBinaryLayer, (jclinit_N65957: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N65957 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }));
        this.colorAnimation = Animation.create();
        this.linePathAnimation = LinePathAnimation.create();
        this.pointList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn clear(self: *Self) void {
        _ = Inheritance.call(self.pointList.?, "clear", .{  });
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call(self.colorAnimation.?, "setBasicColorP", .{ basicColor });
    }
    

    pub fn addLineV2(self: *Self, x: i32, y: i32, x2: i32, y2: i32, thickness: i32) void {
        _ = thickness;
        _ = Inheritance.call(self.pointList.?, "add", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ x, y }) });
        _ = Inheritance.call(self.pointList.?, "add", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ x2, y2 }) });
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = Inheritance.call(self.colorAnimation.?, "paintXY", .{ graphics, x, y });
        const size: i32 = Inheritance.call(self.pointList.?, "size", .{  });
        var point: ?*GPoint = null;
        var nextPoint: ?*GPoint = null;
        {
            var index: i32 = 1;
            while (index < size) : (index += 2) {
            point = Inheritance.upcast(@TypeOf(point), Inheritance.cast(?*GPoint, Inheritance.call(self.pointList.?, "get", .{ index - 1 })));
            nextPoint = Inheritance.upcast(@TypeOf(nextPoint), Inheritance.cast(?*GPoint, Inheritance.call(self.pointList.?, "get", .{ index })));
            _ = Inheritance.call(self.linePathAnimation.?, "paint", .{ graphics, point, nextPoint, self.NULL_ALLBINARY_LAYER });
            }
        }
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        _ = graphics;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
};

