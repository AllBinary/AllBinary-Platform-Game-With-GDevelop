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
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const ARectangleFilledAnimation = @import("org/allbinary/animation/vector/ARectangleFilledAnimation.zig").ARectangleFilledAnimation;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;
const Integer = @import("java/lang/Integer.zig").Integer;
const Math = @import("java/lang/Math.zig").Math;

pub const GDPrimitiveDrawing = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDPrimitiveDrawing";
    base: Animation = undefined,
    logUtil: ?*LogUtil = null,
    animationListArray: []?*BasicArrayList = &.{},
    circularIndexUtil: ?*CircularIndexUtil = null,
    colorAnimationInUseList: ?*BasicArrayList = null,
    colorAnimationCacheList: ?*BasicArrayList = null,
    aRetangleFilledAnimationInUseList: ?*BasicArrayList = null,
    aRetangleFilledAnimationCacheList: ?*BasicArrayList = null,
    animationList: ?*BasicArrayList = null,
    composite: []i32 = &.{},
    fill: i32 = 0,
    outline: i32 = 0,
    clearBetweenFrames: bool = false,
    strokes: ?*ArrayList = null,
    strokeIndex: i32 = 0,
    nextStroke: i32 = 0,
    absolute: bool = false,
    filled: bool = false,
    fillOpacity: i32 = 0,
    outlineSize: i32 = 0,
    outlineOpacity: i32 = 0,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.animationListArray, Inheritance.arrayDupe(?*BasicArrayList, &[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)), Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)) }));
        JavaRc.store(&this.circularIndexUtil, Inheritance.upcast(?*CircularIndexUtil, (Inheritance.jx(CircularIndexUtil.createInstance((Inheritance.arrayLength(this.animationListArray) orelse return))) orelse return)));
        JavaRc.store(&this.colorAnimationInUseList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.colorAnimationCacheList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.aRetangleFilledAnimationInUseList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.aRetangleFilledAnimationCacheList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.animationList, Inheritance.upcast(?*BasicArrayList, (Inheritance.at(this.animationListArray, ((Inheritance.arrayLength(this.animationListArray) orelse return) -% @as(i32, 1))) orelse return).*));
        JavaRc.store(&this.composite, array_N77214: { const array_N77214_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N77214_array, 0); break :array_N77214 array_N77214_array; });
        this.fill = 0xffffff;
        
        this.clearBetweenFrames = true;
        JavaRc.store(&this.strokes, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        this.filled = true;
        this.fillOpacity = 255;
        this.outlineSize = 1;
        this.outlineOpacity = 255;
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
    

    pub fn over(foreground: i32, background: i32) i32 {
        const JReturn_11 = i32;
        const front: i32 = Inheritance.shifted(.unsigned, i32, foreground, 24);
        const back: i32 = @divTrunc(((Inheritance.shifted(.unsigned, i32, background, 24)) *% ((@as(i32, 255) -% front))), @as(i32, 255));
        if ((back == @as(i32, 0))) {
            return foreground;
        }
        const alpha: i32 = (front +% back);
        var result: i32 = (alpha << 24);
        {
            var shift: i32 = 0;
            while ((shift <= @as(i32, 16))) : (shift = (shift +% @as(i32, 8))) {
            const channel: i32 = (Inheritance.quotient(i32, (((((Inheritance.shifted(.right, i32, foreground, shift) & @as(i32, 255))) *% front) +% (((Inheritance.shifted(.right, i32, background, shift) & @as(i32, 255))) *% back))), alpha) orelse return Inheritance.none(JReturn_11));
            result = (result | Inheritance.shifted(.left, i32, channel, shift));
            }
        }
        return result;
    }
    

    pub fn paintStrokes(self: *Self, graphics: ?*Graphics, list: ?*BasicArrayList, start: i32, x: i32, y: i32) i32 {
        const JReturn_13 = i32;
        var end: i32 = start;
        var left: i32 = @as(i32, std.math.maxInt(i32));
        var top: i32 = @as(i32, std.math.maxInt(i32));
        var right: i32 = @as(i32, std.math.minInt(i32));
        var bottom: i32 = @as(i32, std.math.minInt(i32));
        while (((end < (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).size()) orelse return Inheritance.none(JReturn_13))) and Object.instanceOf(Object.of((Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).get(end)) orelse return Inheritance.none(JReturn_13))), Stroke))) {
            const jrcl_N78209 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78209);
            const stroke: ?*Stroke = Inheritance.upcast(?*Stroke, (Inheritance.jx(Inheritance.cast(?*Stroke, (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).get(end)) orelse return Inheritance.none(JReturn_13)))) orelse return Inheritance.none(JReturn_13)));
            if ((((((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).rectangle_Field or ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).outlineAlpha < @as(i32, 255))) or ((((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).opacity == @as(i32, 255)) and self.clearBetweenFrames))) or ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).thickness > @as(i32, 0))) or ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).fill < @as(i32, 0)))) {
                break;
            }
            const radius: i32 = (if ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).circle) (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).size else @divTrunc((((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).size +% @as(i32, 1))), @as(i32, 2)));
            const bx: i32 = (if ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).circle) (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).x1 else (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).x2);
            const by: i32 = (if ((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).circle) (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).y1 else (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).y2);
            left = Inheritance.smaller(i32, left, ((x +% Inheritance.smaller(i32, (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).x1, bx)) -% radius));
            right = Inheritance.larger(i32, right, (((x +% Inheritance.larger(i32, (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).x1, bx)) +% radius) +% @as(i32, 1)));
            top = Inheritance.smaller(i32, top, ((y +% Inheritance.smaller(i32, (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).y1, by)) -% radius));
            bottom = Inheritance.larger(i32, bottom, (((y +% Inheritance.larger(i32, (stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).y1, by)) +% radius) +% @as(i32, 1)));
            end +%= 1;
        }
        if ((end <= (start +% @as(i32, 1)))) {
            return start;
        }
        left = Inheritance.larger(i32, left, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipX", .{  })) orelse return Inheritance.none(JReturn_13)));
        top = Inheritance.larger(i32, top, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipY", .{  })) orelse return Inheritance.none(JReturn_13)));
        right = Inheritance.smaller(i32, right, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipX", .{  })) orelse return Inheritance.none(JReturn_13)) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipWidth", .{  })) orelse return Inheritance.none(JReturn_13))));
        bottom = Inheritance.smaller(i32, bottom, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipY", .{  })) orelse return Inheritance.none(JReturn_13)) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getClipHeight", .{  })) orelse return Inheritance.none(JReturn_13))));
        const width: i32 = (right -% left);
        const height: i32 = (bottom -% top);
        if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
            return end;
        }
        if (((Inheritance.arrayLength(self.composite) orelse return Inheritance.none(JReturn_13)) < (width *% height))) {
            JavaRc.store(&self.composite, Inheritance.upcast(@TypeOf(self.composite), array_N80325: { const array_N80325_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return Inheritance.none(JReturn_13))) catch unreachable; @memset(array_N80325_array, 0); break :array_N80325 array_N80325_array; }));
        }
        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.composite), 0, (width *% height), 0 })) orelse return Inheritance.none(JReturn_13));
        {
            var i: i32 = start;
            while ((i < end)) : (i +%= 1) {
            const jrcl_N80456 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80456);
            const stroke: ?*Stroke = Inheritance.upcast(?*Stroke, (Inheritance.jx(Inheritance.cast(?*Stroke, (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).get(i)) orelse return Inheritance.none(JReturn_13)))) orelse return Inheritance.none(JReturn_13)));
            _ = (Inheritance.jx((stroke orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).raster(JavaRc.rd(self.composite), left, top, width, height, x, y)) orelse return Inheritance.none(JReturn_13));
            }
        }
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "drawRGB", .{ JavaRc.rd(self.composite), 0, width, left, top, width, height, true })) orelse return Inheritance.none(JReturn_13));
        return end;
    }
    

    pub fn drawBand(self: *Self, x: []i32, upper: []i32, lower: []i32) void {
        if (((((Inheritance.arrayLength(x) orelse return) < @as(i32, 2)) or ((Inheritance.arrayLength(x) orelse return) != (Inheritance.arrayLength(upper) orelse return))) or ((Inheritance.arrayLength(x) orelse return) != (Inheritance.arrayLength(lower) orelse return)))) {
            return;
        }
        _ = jcall_N84983: { const jcall_N84983_jo = JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*); const jcall_N84983_ja = .{ (Inheritance.jx(Band.create4(x, upper, lower, self)) orelse return) }; break :jcall_N84983 Inheritance.call((jcall_N84983_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N84983_ja); };
    }
    

    pub fn clearShapes(self: *Self) void {
        _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        self.strokeIndex = self.nextStroke;
    }
    

    pub fn rectangle(self: *Self, x: i32, y: i32, x2: i32, y2: i32) void {
        _ = (Inheritance.jx(self.draw(false, x, y, x2, y2, 1)) orelse return);
        (Inheritance.cast(?*Stroke, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokes) orelse { Inheritance.raiseNull(); return; }), "get", .{ (self.strokeIndex -% @as(i32, 2)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }).rectangle_Field = true;
    }
    

    pub fn color(self: *Self, changeFill: bool, value: i32) void {
        if (changeFill) {
            self.fill = value;
        } else {
            self.outline = value;
        }
    }
    

    pub fn draw(self: *Self, circle: bool, x: i32, y: i32, endX: i32, endY: i32, size: i32) void {
        while (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokes) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) <= self.strokeIndex)) {
            const jrcl_N85806 = JavaRc.enter(); defer JavaRc.leave(jrcl_N85806);
            _ = (Inheritance.jx(jcall_N85818: { const jcall_N85818_jo = JavaRc.rd(self.strokes); const jcall_N85818_ja = .{ (Inheritance.jx(Stroke.create()) orelse return) }; break :jcall_N85818 Inheritance.call((jcall_N85818_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N85818_ja); }) orelse return);
        }
        const stroke: ?*Stroke = Inheritance.upcast(?*Stroke, Inheritance.cast(?*Stroke, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokes) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.strokeIndex })) orelse return)));
        self.strokeIndex = (self.strokeIndex +% @as(i32, 2));
        (stroke orelse { Inheritance.raiseNull(); return; }).circle = circle;
        (stroke orelse { Inheritance.raiseNull(); return; }).rectangle_Field = false;
        (stroke orelse { Inheritance.raiseNull(); return; }).outlineAlpha = self.outlineOpacity;
        (stroke orelse { Inheritance.raiseNull(); return; }).x1 = x;
        (stroke orelse { Inheritance.raiseNull(); return; }).y1 = y;
        (stroke orelse { Inheritance.raiseNull(); return; }).x2 = endX;
        (stroke orelse { Inheritance.raiseNull(); return; }).y2 = endY;
        _ = value_N86332: { const value_N86332_jo = stroke; const value_N86332_jv = Inheritance.larger(i32, @as(i32, 1), size); Inheritance.fieldPointer((value_N86332_jo orelse { Inheritance.raiseNull(); return; }), "size").* = value_N86332_jv; break :value_N86332 {}; };
        (stroke orelse { Inheritance.raiseNull(); return; }).fill = (if (self.filled) self.fill else -1);
        (stroke orelse { Inheritance.raiseNull(); return; }).opacity = self.fillOpacity;
        (stroke orelse { Inheritance.raiseNull(); return; }).outline = self.outline;
        (stroke orelse { Inheritance.raiseNull(); return; }).thickness = self.outlineSize;
        _ = Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "add", .{ stroke });
    }
    

    pub fn nextFrame(self: *Self) void {
        if (!self.clearBetweenFrames) {
            JavaRc.store(&self.animationList, Inheritance.upcast(@TypeOf(self.animationList), (Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*));
            return;
        }
        self.nextStroke = (self.nextStroke ^ @as(i32, 1));
        self.strokeIndex = self.nextStroke;
        JavaRc.store(&self.animationList, Inheritance.upcast(@TypeOf(self.animationList), (Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*));
        _ = (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).next()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.colorAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).addAllList(JavaRc.rd(self.colorAnimationInUseList))) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.colorAnimationInUseList) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.aRetangleFilledAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).addAllList(JavaRc.rd(self.aRetangleFilledAnimationInUseList))) orelse return);
        _ = (JavaRc.rd(self.aRetangleFilledAnimationInUseList) orelse { Inheritance.raiseNull(); return; }).clear();
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        if (((Inheritance.jx((JavaRc.rd(self.colorAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) == @as(i32, 0))) {
            const colorAnimation: ?*Animation = (Inheritance.jx(Animation.create()) orelse return);
            _ = (Inheritance.jx(Inheritance.call((colorAnimation orelse { Inheritance.raiseNull(); return; }), "setBasicColorP", .{ basicColor })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "add", .{ colorAnimation })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.colorAnimationInUseList) orelse { Inheritance.raiseNull(); return; }), "add", .{ colorAnimation })) orelse return);
        } else {
            const colorAnimation: ?*Animation = Inheritance.upcast(?*Animation, (Inheritance.jx(Inheritance.cast(?*Animation, (Inheritance.jx(jcall_N87531: { const jcall_N87531_jo = JavaRc.rd(self.colorAnimationCacheList); const jcall_N87531_ja = .{ ((Inheritance.jx((JavaRc.rd(self.colorAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) -% @as(i32, 1)) }; break :jcall_N87531 (jcall_N87531_jo orelse { Inheritance.raiseNull(); return; }).removeAt(jcall_N87531_ja[0]); }) orelse return))) orelse return));
            _ = (Inheritance.jx(Inheritance.call((colorAnimation orelse { Inheritance.raiseNull(); return; }), "setBasicColorP", .{ basicColor })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "add", .{ colorAnimation })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.colorAnimationInUseList) orelse { Inheritance.raiseNull(); return; }), "add", .{ colorAnimation })) orelse return);
        }
    }
    

    pub fn addFillRectangle(self: *Self, x: i32, y: i32, x2: i32, y2: i32) void {
        if (((Inheritance.jx((JavaRc.rd(self.aRetangleFilledAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) == @as(i32, 0))) {
            const rectangleFilledAnimation: ?*ARectangleFilledAnimation = (Inheritance.jx(ARectangleFilledAnimation.create()) orelse return);
            Inheritance.fieldPointer((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }), "x").* = x;
            Inheritance.fieldPointer((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }), "y").* = y;
            _ = (Inheritance.jx((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }).base.setWidth((x2 -% x))) orelse return);
            _ = (Inheritance.jx((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }).base.setHeight((y2 -% y))) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "add", .{ rectangleFilledAnimation })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.aRetangleFilledAnimationInUseList) orelse { Inheritance.raiseNull(); return; }), "add", .{ rectangleFilledAnimation })) orelse return);
        } else {
            const rectangleFilledAnimation: ?*ARectangleFilledAnimation = Inheritance.upcast(?*ARectangleFilledAnimation, (Inheritance.jx(Inheritance.cast(?*ARectangleFilledAnimation, (Inheritance.jx(jcall_N88166: { const jcall_N88166_jo = JavaRc.rd(self.aRetangleFilledAnimationCacheList); const jcall_N88166_ja = .{ ((Inheritance.jx((JavaRc.rd(self.aRetangleFilledAnimationCacheList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) -% @as(i32, 1)) }; break :jcall_N88166 (jcall_N88166_jo orelse { Inheritance.raiseNull(); return; }).removeAt(jcall_N88166_ja[0]); }) orelse return))) orelse return));
            Inheritance.fieldPointer((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }), "x").* = x;
            Inheritance.fieldPointer((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }), "y").* = y;
            _ = (Inheritance.jx((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }).base.setWidth((x2 -% x))) orelse return);
            _ = (Inheritance.jx((rectangleFilledAnimation orelse { Inheritance.raiseNull(); return; }).base.setHeight((y2 -% y))) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationListArray), (Inheritance.jx((JavaRc.rd(self.circularIndexUtil) orelse { Inheritance.raiseNull(); return; }).getIndex()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "add", .{ rectangleFilledAnimation })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.aRetangleFilledAnimationInUseList) orelse { Inheritance.raiseNull(); return; }), "add", .{ rectangleFilledAnimation })) orelse return);
        }
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const animationList: ?*BasicArrayList = JavaRc.rd(self.animationList);
        const size: i32 = (Inheritance.jx((animationList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N89216 = JavaRc.enter(); defer JavaRc.leave(jrcl_N89216);
            if (Object.instanceOf(Object.of((Inheritance.jx((animationList orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return)), Stroke)) {
                const end: i32 = (Inheritance.jx(self.paintStrokes(graphics, animationList, index, x, y)) orelse return);
                if ((end > index)) {
                    index = (end -% @as(i32, 1));
                    continue;
                }
            }
            _ = (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Animation, (Inheritance.jx((animationList orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }), "paintXY", .{ graphics, x, y })) orelse return);
            }
        }
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        const animationList: ?*BasicArrayList = JavaRc.rd(self.animationList);
        const size: i32 = (Inheritance.jx((animationList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        var animation: ?*Animation = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N89923 = JavaRc.enter(); defer JavaRc.leave(jrcl_N89923);
            animation = JavaRc.hold(jrcl_N89923 - 1, Inheritance.upcast(@TypeOf(animation), (Inheritance.jx(Inheritance.cast(?*Animation, (Inheritance.jx((animationList orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "paintThreedXYZ", .{ graphics, x, y, z })) orelse return);
            }
        }
    }
    pub const Stroke = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Stroke";
        base: Animation = undefined,
        x1: i32 = 0,
        y1: i32 = 0,
        x2: i32 = 0,
        y2: i32 = 0,
        size: i32 = 0,
        fill: i32 = 0,
        outline: i32 = 0,
        thickness: i32 = 0,
        opacity: i32 = 0,
        circle: bool = false,
        rectangle_Field: bool = false,
        outlineAlpha: i32 = 0,
        pixels: []i32 = &.{},

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            
            
            
            
            
            
            JavaRc.store(&this.pixels, array_N70338: { const array_N70338_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N70338_array, 0); break :array_N70338 array_N70338_array; });
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
        

        pub fn paintWithOutline(self: *Self1, graphics: ?*Graphics, ax: i32, ay: i32, bx: i32, by: i32) void {
            const sizeRadius: f64 = (if (self.rectangle_Field) @as(f64, @floatFromInt(@as(i32, 0))) else ((if (self.circle) @as(f64, @floatFromInt(self.size)) else (@as(f64, @floatFromInt(self.size)) * @as(f64, 0.5)))));
            const extent: i32 = (Inheritance.toInteger(i32, @ceil(sizeRadius)) +% self.thickness);
            const minX: i32 = Inheritance.smaller(i32, ax, bx);
            const minY: i32 = Inheritance.smaller(i32, ay, by);
            const maxX: i32 = Inheritance.larger(i32, ax, bx);
            const maxY: i32 = Inheritance.larger(i32, ay, by);
            const left: i32 = Inheritance.larger(i32, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return), (minX -% extent));
            const top: i32 = Inheritance.larger(i32, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return), (minY -% extent));
            const right: i32 = Inheritance.smaller(i32, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)), ((maxX +% extent) +% @as(i32, 1)));
            const bottom: i32 = Inheritance.smaller(i32, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)), ((maxY +% extent) +% @as(i32, 1)));
            const width: i32 = (right -% left);
            const height: i32 = (bottom -% top);
            if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
                return;
            }
            if (((Inheritance.arrayLength(self.pixels) orelse return) < (width *% height))) {
                JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N68118: { const array_N68118_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N68118_array, 0); break :array_N68118 array_N68118_array; }));
            }
            const inside: i32 = (if ((self.fill < @as(i32, 0))) @as(i32, 0) else (((self.opacity << 24)) | ((self.fill & @as(i32, 0xffffff)))));
            const outside: i32 = (if ((self.outline < @as(i32, 0))) @as(i32, 0) else (((self.outlineAlpha << 24)) | ((self.outline & @as(i32, 0xffffff)))));
            const dx: f64 = @as(f64, @floatFromInt((bx -% ax)));
            const dy: f64 = @as(f64, @floatFromInt((by -% ay)));
            const length: f64 = ((dx * dx) + (dy * dy));
            const edge: f64 = (sizeRadius + @as(f64, @floatFromInt(self.thickness)));
            var index: i32 = 0;
            {
                var row: i32 = top;
                while ((row < bottom)) : (row +%= 1) {
                {
                    var col: i32 = left;
                    while ((col < right)) : (col +%= 1) {
                    if (self.rectangle_Field) {
                        const distance: i32 = Inheritance.larger(i32, Inheritance.larger(i32, (minX -% col), ((col -% maxX) +% @as(i32, 1))), Inheritance.larger(i32, (minY -% row), ((row -% maxY) +% @as(i32, 1))));
                        (Inheritance.at(JavaRc.rd(self.pixels), value_N69792: { const value_N69792_value = index; index +%= 1; break :value_N69792 value_N69792_value; }) orelse return).* = (if ((distance <= @as(i32, 0))) inside else (if ((distance <= self.thickness)) outside else @as(i32, 0)));
                    } else {
                        const s: f64 = (if ((length == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), ((((@as(f64, @floatFromInt(((col -% ax)))) * dx) + (@as(f64, @floatFromInt(((row -% ay)))) * dy))) / length))));
                        const x: f64 = (@as(f64, @floatFromInt((col -% ax))) - (s * dx));
                        const y: f64 = (@as(f64, @floatFromInt((row -% ay))) - (s * dy));
                        const square: f64 = ((x * x) + (y * y));
                        (Inheritance.at(JavaRc.rd(self.pixels), value_N69371: { const value_N69371_value = index; index +%= 1; break :value_N69371 value_N69371_value; }) orelse return).* = (if ((square <= (sizeRadius * sizeRadius))) inside else (if ((square <= (edge * edge))) outside else @as(i32, 0)));
                    }
                    }
                }
                }
            }
            _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, width, left, top, width, height, true });
        }
        

        pub fn paintFill(self: *Self1, graphics: ?*Graphics, ax: i32, ay: i32, bx: i32, by: i32) void {
            if (((self.opacity == @as(i32, 0)) or (self.fill < @as(i32, 0)))) {
                return;
            }
            const radius: i32 = (if (self.circle) self.size else @divTrunc(((self.size +% @as(i32, 1))), @as(i32, 2)));
            const left: i32 = Inheritance.larger(i32, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return), (Inheritance.smaller(i32, ax, bx) -% radius));
            const top: i32 = Inheritance.larger(i32, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return), (Inheritance.smaller(i32, ay, by) -% radius));
            const right: i32 = Inheritance.smaller(i32, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)), ((Inheritance.larger(i32, ax, bx) +% radius) +% @as(i32, 1)));
            const bottom: i32 = Inheritance.smaller(i32, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)), ((Inheritance.larger(i32, ay, by) +% radius) +% @as(i32, 1)));
            const width: i32 = (right -% left);
            const height: i32 = (bottom -% top);
            if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
                return;
            }
            if (((Inheritance.arrayLength(self.pixels) orelse return) < (width *% height))) {
                JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N71503: { const array_N71503_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N71503_array, 0); break :array_N71503 array_N71503_array; }));
            }
            _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), 0, (width *% height), 0 })) orelse return);
            _ = (Inheritance.jx(Inheritance.call(self, "raster", .{ JavaRc.rd(self.pixels), left, top, width, height, (ax -% self.x1), (ay -% self.y1) })) orelse return);
            _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, width, left, top, width, height, true });
        }
        

        pub fn raster(self: *Self1, buffer: []i32, minX: i32, minY: i32, width: i32, height: i32, originX: i32, originY: i32) void {
            if (((self.opacity == @as(i32, 0)) or (self.fill < @as(i32, 0)))) {
                return;
            }
            const ax: i32 = (originX +% self.x1);
            const ay: i32 = (originY +% self.y1);
            const bx: i32 = (if (self.circle) ax else (originX +% self.x2));
            const by: i32 = (if (self.circle) ay else (originY +% self.y2));
            const radius: i32 = (if (self.circle) self.size else @divTrunc(((self.size +% @as(i32, 1))), @as(i32, 2)));
            const left: i32 = Inheritance.larger(i32, minX, (Inheritance.smaller(i32, ax, bx) -% radius));
            const top: i32 = Inheritance.larger(i32, minY, (Inheritance.smaller(i32, ay, by) -% radius));
            const right: i32 = Inheritance.smaller(i32, (minX +% width), ((Inheritance.larger(i32, ax, bx) +% radius) +% @as(i32, 1)));
            const bottom: i32 = Inheritance.smaller(i32, (minY +% height), ((Inheritance.larger(i32, ay, by) +% radius) +% @as(i32, 1)));
            const color_: i32 = (((self.opacity << 24)) | ((self.fill & @as(i32, 0xffffff))));
            const dx: f64 = @as(f64, @floatFromInt((bx -% ax)));
            const dy: f64 = @as(f64, @floatFromInt((by -% ay)));
            const length: f64 = ((dx * dx) + (dy * dy));
            const extent: f64 = (if (self.circle) @as(f64, @floatFromInt(self.size)) else (@as(f64, @floatFromInt(self.size)) * @as(f64, 0.5)));
            {
                var row: i32 = top;
                while ((row < bottom)) : (row +%= 1) {
                const jrcl_N73517 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73517);
                var index: i32 = (((((row -% minY)) *% width) +% left) -% minX);
                {
                    var col: i32 = left;
                    while ((col < right)) : (col +%= 1) {
                    const jrcl_N73635 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73635);
                    const t: f64 = (if ((length == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), ((((@as(f64, @floatFromInt(((col -% ax)))) * dx) + (@as(f64, @floatFromInt(((row -% ay)))) * dy))) / length))));
                    const x: f64 = (@as(f64, @floatFromInt((col -% ax))) - (t * dx));
                    const y: f64 = (@as(f64, @floatFromInt((row -% ay))) - (t * dy));
                    if ((((x * x) + (y * y)) <= (extent * extent))) {
                        _ = value_N74201: { const value_N74201_ja = buffer; const value_N74201_ji = index; const value_N74201_jv = (Inheritance.jx(GDPrimitiveDrawing.over(color_, (Inheritance.at(buffer, index) orelse return).*)) orelse return); (Inheritance.at(value_N74201_ja, value_N74201_ji) orelse return).* = value_N74201_jv; break :value_N74201 {}; };
                    }
                    index +%= 1;
                    }
                }
                }
            }
        }
        

        pub fn paintXY(self: *Self1, graphics: ?*Graphics, x: i32, y: i32) void {
            const ax: i32 = (x +% self.x1);
            const ay: i32 = (y +% self.y1);
            if ((self.rectangle_Field or (self.outlineAlpha < @as(i32, 255)))) {
                _ = (Inheritance.jx(Inheritance.call(self, "paintWithOutline", .{ graphics, ax, ay, (if (self.circle) ax else (x +% self.x2)), (if (self.circle) ay else (y +% self.y2)) })) orelse return);
                return;
            }
            if ((self.opacity < @as(i32, 255))) {
                _ = (Inheritance.jx(Inheritance.call(self, "paintFill", .{ graphics, ax, ay, (if (self.circle) ax else (x +% self.x2)), (if (self.circle) ay else (y +% self.y2)) })) orelse return);
            }
            if (self.circle) {
                if (((self.fill >= @as(i32, 0)) and (self.opacity == @as(i32, 255)))) {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.fill) })) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "fillArc", .{ (ax -% self.size), (ay -% self.size), (@as(i32, 2) *% self.size), (@as(i32, 2) *% self.size), 0, 360 })) orelse return);
                }
                if ((self.outline >= @as(i32, 0))) {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.outline) })) orelse return);
                    {
                        var i: i32 = 0;
                        while ((i < self.thickness)) : (i +%= 1) {
                        const jrcl_N75671 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75671);
                        const radius: i32 = (self.size +% i);
                        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawArc", .{ (ax -% radius), (ay -% radius), (@as(i32, 2) *% radius), (@as(i32, 2) *% radius), 0, 360 })) orelse return);
                        }
                    }
                }
                return;
            }
            const bx: i32 = (x +% self.x2);
            const by: i32 = (y +% self.y2);
            const horizontal: bool = (Inheritance.abs((bx -% ax)) >= Inheritance.abs((by -% ay)));
            const first: i32 = (-%(@divTrunc(self.size, @as(i32, 2))));
            {
                var index: i32 = (-%self.thickness);
                while ((index < (self.size +% self.thickness))) : (index +%= 1) {
                const jrcl_N76322 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76322);
                if ((((index >= @as(i32, 0)) and (index < self.size)) and (self.opacity < @as(i32, 255)))) {
                    continue;
                }
                const color_: i32 = (if (((index < @as(i32, 0)) or (index >= self.size))) self.outline else self.fill);
                if ((color_ < @as(i32, 0))) {
                    continue;
                }
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | color_) })) orelse return);
                const dx: i32 = (if (horizontal) @as(i32, 0) else (first +% index));
                const dy: i32 = (if (horizontal) (first +% index) else @as(i32, 0));
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ (ax +% dx), (ay +% dy), (bx +% dx), (by +% dy) })) orelse return);
                }
            }
        }
    };
    // A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    pub const Band = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Band";
        base: Animation = undefined,
        x: []i32 = &.{},
        upper: []i32 = &.{},
        lower: []i32 = &.{},
        fill: i32 = 0,
        outline: i32 = 0,
        thickness: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
    }
        

        pub fn create4(x: []i32, upper: []i32, lower: []i32, painter: ?*GDPrimitiveDrawing) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(x, upper, lower, painter);
            return this;
        }

        pub fn jinit4(this: *Self1, x: []i32, upper: []i32, lower: []i32, painter: ?*GDPrimitiveDrawing) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
            this.initFields();
            JavaRc.store(&this.x, x);
            JavaRc.store(&this.upper, upper);
            JavaRc.store(&this.lower, lower);
            this.fill = (if (((painter orelse { Inheritance.raiseNull(); return; }).filled and ((painter orelse { Inheritance.raiseNull(); return; }).fillOpacity > @as(i32, 0)))) (painter orelse { Inheritance.raiseNull(); return; }).fill else -1);
            this.outline = (if (((painter orelse { Inheritance.raiseNull(); return; }).outlineOpacity > @as(i32, 0))) (painter orelse { Inheritance.raiseNull(); return; }).outline else -1);
            this.thickness = (painter orelse { Inheritance.raiseNull(); return; }).outlineSize;
            Inheritance.bindOverrides(this);
        }
        

        pub fn paintXY(self: *Self1, graphics: ?*Graphics, left: i32, top: i32) void {
            if ((self.fill >= @as(i32, 0))) {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.fill) })) orelse return);
                const min: i32 = ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) -% left);
                const max: i32 = (min +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return));
                {
                    var i: i32 = 1;
                    while ((i < (Inheritance.arrayLength(self.x) orelse return))) : (i +%= 1) {
                    const jrcl_N82321 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82321);
                    const start: i32 = (Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return).*;
                    const width: i32 = ((Inheritance.at(self.x, i) orelse return).* -% start);
                    const end: i32 = Inheritance.smaller(i32, max, (Inheritance.at(self.x, i) orelse return).*);
                    {
                        var column: i32 = Inheritance.larger(i32, min, start);
                        while ((column < end)) : (column +%= 1) {
                        const jrcl_N82586 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82586);
                        const fraction: f64 = (@as(f64, @floatFromInt(((column -% start)))) / @as(f64, @floatFromInt(width)));
                        const a: i32 = ((Inheritance.at(self.upper, (i -% @as(i32, 1))) orelse return).* +% Inheritance.number(i32, Inheritance.rounded(i64, (fraction * @as(f64, @floatFromInt((((Inheritance.at(self.upper, i) orelse return).* -% (Inheritance.at(self.upper, (i -% @as(i32, 1))) orelse return).*))))))));
                        const b: i32 = ((Inheritance.at(self.lower, (i -% @as(i32, 1))) orelse return).* +% Inheritance.number(i32, Inheritance.rounded(i64, (fraction * @as(f64, @floatFromInt((((Inheritance.at(self.lower, i) orelse return).* -% (Inheritance.at(self.lower, (i -% @as(i32, 1))) orelse return).*))))))));
                        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ (left +% column), (top +% a), (left +% column), (top +% b) })) orelse return);
                        }
                    }
                    }
                }
            }
            if ((self.outline < @as(i32, 0))) {
                return;
            }
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.outline) })) orelse return);
            {
                var offset: i32 = 0;
                while ((offset < self.thickness)) : (offset +%= 1) {
                const jrcl_N83595 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83595);
                {
                    var i: i32 = 1;
                    while ((i < (Inheritance.arrayLength(self.x) orelse return))) : (i +%= 1) {
                    const jrcl_N83604 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83604);
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ (left +% (Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return).*), ((top +% (Inheritance.at(self.upper, (i -% @as(i32, 1))) orelse return).*) -% offset), (left +% (Inheritance.at(self.x, i) orelse return).*), ((top +% (Inheritance.at(self.upper, i) orelse return).*) -% offset) })) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ (left +% (Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return).*), ((top +% (Inheritance.at(self.lower, (i -% @as(i32, 1))) orelse return).*) +% offset), (left +% (Inheritance.at(self.x, i) orelse return).*), ((top +% (Inheritance.at(self.lower, i) orelse return).*) +% offset) })) orelse return);
                    }
                }
                const last: i32 = ((Inheritance.arrayLength(self.x) orelse return) -% @as(i32, 1));
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ ((left +% (Inheritance.at(self.x, last) orelse return).*) +% offset), (top +% (Inheritance.at(self.upper, last) orelse return).*), ((left +% (Inheritance.at(self.x, last) orelse return).*) +% offset), (top +% (Inheritance.at(self.lower, last) orelse return).*) })) orelse return);
                }
            }
        }
    };
};

