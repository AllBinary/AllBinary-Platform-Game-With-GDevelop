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
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.pointFactory, Inheritance.upcast(?*PointFactory, (Inheritance.jx(PointFactory.getInstance()) orelse return)));
        JavaRc.store(&this.NULL_ALLBINARY_LAYER, Inheritance.upcast(?*AllBinaryLayer, (jclinit_N65976: { if (Inheritance.initialize(AllBinaryLayer)) return; break :jclinit_N65976 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; })));
        JavaRc.store(&this.colorAnimation, (Inheritance.jx(Animation.create()) orelse return));
        JavaRc.store(&this.linePathAnimation, (Inheritance.jx(LinePathAnimation.create()) orelse return));
        JavaRc.store(&this.pointList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
    

    pub fn clear(self: *Self) void {
        _ = (JavaRc.rd(self.pointList) orelse { Inheritance.raiseNull(); return; }).clear();
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call((JavaRc.rd(self.colorAnimation) orelse { Inheritance.raiseNull(); return; }), "setBasicColorP", .{ basicColor });
    }
    

    pub fn addLineV2(self: *Self, x: i32, y: i32, x2: i32, y2: i32, thickness: i32) void {
        _ = thickness;
        _ = (Inheritance.jx(jcall_N66381: { const jcall_N66381_jo = JavaRc.rd(self.pointList); const jcall_N66381_ja = .{ (Inheritance.jx((JavaRc.rd(self.pointFactory) orelse { Inheritance.raiseNull(); return; }).createXY(x, y)) orelse return) }; break :jcall_N66381 Inheritance.call((jcall_N66381_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66381_ja); }) orelse return);
        _ = jcall_N66470: { const jcall_N66470_jo = JavaRc.rd(self.pointList); const jcall_N66470_ja = .{ (Inheritance.jx((JavaRc.rd(self.pointFactory) orelse { Inheritance.raiseNull(); return; }).createXY(x2, y2)) orelse return) }; break :jcall_N66470 Inheritance.call((jcall_N66470_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66470_ja); };
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.colorAnimation) orelse { Inheritance.raiseNull(); return; }), "paintXY", .{ graphics, x, y })) orelse return);
        const size: i32 = (Inheritance.jx((JavaRc.rd(self.pointList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        var point: ?*GPoint = null;
        var nextPoint: ?*GPoint = null;
        {
            var index: i32 = 1;
            while ((index < size)) : (index = (index +% @as(i32, 2))) {
            const jrcl_N66874 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66874);
            point = JavaRc.hold(jrcl_N66874 - 1, Inheritance.upcast(@TypeOf(point), (Inheritance.jx(Inheritance.cast(?*GPoint, (Inheritance.jx((JavaRc.rd(self.pointList) orelse { Inheritance.raiseNull(); return; }).get((index -% @as(i32, 1)))) orelse return))) orelse return)));
            nextPoint = JavaRc.hold(jrcl_N66874 - 1, Inheritance.upcast(@TypeOf(nextPoint), (Inheritance.jx(Inheritance.cast(?*GPoint, (Inheritance.jx((JavaRc.rd(self.pointList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.linePathAnimation) orelse { Inheritance.raiseNull(); return; }), "paint", .{ graphics, point, nextPoint, JavaRc.rd(self.NULL_ALLBINARY_LAYER) })) orelse return);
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

