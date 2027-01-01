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
// package org.allbinary.input.motion.gesture.observer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ABToGBUtil = @import("org/allbinary/game/canvas/ABToGBUtil.zig").ABToGBUtil;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameMotionGestureListener = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    gameLayerDraggedList: ?*BasicArrayList = null,
    // Implements MotionGestureEventListener

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.commonStrings, Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return)));
        JavaRc.store(&this.rectangleCollisionUtil, Inheritance.upcast(?*RectangleCollisionUtil, (Inheritance.jx(RectangleCollisionUtil.getInstance()) orelse return)));
        JavaRc.store(&this.gameLayerDraggedList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
        this.initFields(); if (Inheritance.thrown()) return;
        _ = Inheritance.call((JavaRc.rd(this.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((this.commonStrings orelse { Inheritance.raiseNull(); return; }), "START").*), this, JavaRc.rd(Inheritance.fieldPointer((this.commonStrings orelse { Inheritance.raiseNull(); return; }), "CONSTRUCTOR").*) });
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); return; }), "NOT_IMPLEMENTED").*), self });
    }
    

    pub fn onUpMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onDownMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onDiagonalDownRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onDiagonalDownLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onDiagonalUpRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onDiagonalUpLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = self.onMotionGestureEvent(ev);
    }
    

    pub fn onScrolledMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn onPressedMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, (Inheritance.jx(ABToGBUtil.getInstance()) orelse return));
        const allBinaryGameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, JavaRc.rd(Inheritance.fieldPointer((abToGBUtil orelse { Inheritance.raiseNull(); return; }), "allBinaryGameLayerManager").*));
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((ev orelse { Inheritance.raiseNull(); return; }).getCurrentPoint()) orelse return));
        const size: i32 = (Inheritance.jx((allBinaryGameLayerManager orelse { Inheritance.raiseNull(); return; }).base.base.getSize()) orelse return);
        var draggableGameLayer: ?*CollidableDestroyableDamageableLayer = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67629 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67629);
            if (!(Object.instanceOf(Object.of((Inheritance.jx((allBinaryGameLayerManager orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(index)) orelse return)), CollidableDestroyableDamageableLayer))) {
                continue;
            }
            draggableGameLayer = JavaRc.hold(jrcl_N67629 - 1, Inheritance.upcast(@TypeOf(draggableGameLayer), (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx((allBinaryGameLayerManager orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(index)) orelse return))) orelse return)));
            if (((Inheritance.jx((JavaRc.rd(self.gameLayerDraggedList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) == @as(i32, 0))) {
                if (Inheritance.fieldPointer((draggableGameLayer orelse { Inheritance.raiseNull(); return; }), "isDraggable").*) {
                    if ((Inheritance.jx(jcall_N67882: { const jcall_N67882_jo = JavaRc.rd(self.rectangleCollisionUtil); const jcall_N67882_ja = .{ (Inheritance.jx((draggableGameLayer orelse { Inheritance.raiseNull(); return; }).base.base.base.getXP()) orelse return), (Inheritance.jx((draggableGameLayer orelse { Inheritance.raiseNull(); return; }).base.base.base.getYP()) orelse return), (Inheritance.jx(Inheritance.call((draggableGameLayer orelse { Inheritance.raiseNull(); return; }), "getX2", .{  })) orelse return), (Inheritance.jx(Inheritance.call((draggableGameLayer orelse { Inheritance.raiseNull(); return; }), "getY2", .{  })) orelse return), (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return), (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) }; break :jcall_N67882 (jcall_N67882_jo orelse { Inheritance.raiseNull(); return; }).isInside(jcall_N67882_ja[0], jcall_N67882_ja[1], jcall_N67882_ja[2], jcall_N67882_ja[3], jcall_N67882_ja[4], jcall_N67882_ja[5]); }) orelse return)) {
                        Inheritance.fieldPointer((draggableGameLayer orelse { Inheritance.raiseNull(); return; }), "isDropped").* = false;
                        Inheritance.fieldPointer((draggableGameLayer orelse { Inheritance.raiseNull(); return; }), "isDragged").* = true;
                        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gameLayerDraggedList) orelse { Inheritance.raiseNull(); return; }), "add", .{ draggableGameLayer })) orelse return);
                    }
                }
            }
            }
        }
    }
    

    pub fn released(self: *Self, ev: ?*MotionGestureEvent) void {
        { // try
            jtry_15: {
            const size: i32 = (Inheritance.jx((JavaRc.rd(self.gameLayerDraggedList) orelse { Inheritance.raiseNull(); break :jtry_15; }).size()) orelse break :jtry_15);
            var draggableGameLayer: ?*CollidableDestroyableDamageableLayer = null;
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N68449 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68449);
                draggableGameLayer = JavaRc.hold(jrcl_N68449 - 1, Inheritance.upcast(@TypeOf(draggableGameLayer), (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx((JavaRc.rd(self.gameLayerDraggedList) orelse { Inheritance.raiseNull(); break :jtry_15; }).get(index)) orelse break :jtry_15))) orelse break :jtry_15)));
                Inheritance.fieldPointer((draggableGameLayer orelse { Inheritance.raiseNull(); break :jtry_15; }), "isDragged").* = false;
                Inheritance.fieldPointer((draggableGameLayer orelse { Inheritance.raiseNull(); break :jtry_15; }), "isDropped").* = true;
                }
            }
            _ = (Inheritance.jx((JavaRc.rd(self.gameLayerDraggedList) orelse { Inheritance.raiseNull(); break :jtry_15; }).clear()) orelse break :jtry_15);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return);
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION_LABEL").*))) orelse return);
            _ = (Inheritance.jx(jcall_N68856: { const jcall_N68856_jo = stringBuffer; const jcall_N68856_ja = .{ (Inheritance.jx(jcall_N68883: { const jcall_N68883_jo = (Inheritance.jx(StringUtil.getInstance()) orelse return); const jcall_N68883_ja = .{ (Inheritance.jx((ev orelse { Inheritance.raiseNull(); return; }).getMotionGesture()) orelse return) }; break :jcall_N68883 Inheritance.call((jcall_N68883_jo orelse { Inheritance.raiseNull(); return; }), "toString", jcall_N68883_ja); }) orelse return) }; break :jcall_N68856 (jcall_N68856_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N68856_ja[0]); }) orelse return);
            _ = (Inheritance.jx(jcall_N68954: { const jcall_N68954_jo = JavaRc.rd(self.logUtil); const jcall_N68954_ja = .{ (Inheritance.jx(Object.toString(Object.of(stringBuffer))) orelse return), self, String.literal("release"), e }; break :jcall_N68954 Inheritance.call((jcall_N68954_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N68954_ja); }) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn onMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        { // try
            jtry_18: {
            const motionGestureInput: ?*MotionGestureInput = Inheritance.upcast(?*MotionGestureInput, (Inheritance.jx((ev orelse { Inheritance.raiseNull(); break :jtry_18; }).getMotionGesture()) orelse break :jtry_18));
            if (Object.same(motionGestureInput, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(TouchMotionGestureFactory.getInstance()) orelse break :jtry_18) orelse { Inheritance.raiseNull(); break :jtry_18; }), "PRESSED").*))) {
                _ = (Inheritance.jx(self.onPressedMotionGestureEvent(ev)) orelse break :jtry_18);
            } else if (Object.same(motionGestureInput, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(TouchMotionGestureFactory.getInstance()) orelse break :jtry_18) orelse { Inheritance.raiseNull(); break :jtry_18; }), "RELEASED").*))) {
                _ = (Inheritance.jx(self.released(ev)) orelse break :jtry_18);
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return);
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION_LABEL").*))) orelse return);
            _ = (Inheritance.jx(jcall_N69511: { const jcall_N69511_jo = stringBuffer; const jcall_N69511_ja = .{ (Inheritance.jx(jcall_N69538: { const jcall_N69538_jo = (Inheritance.jx(StringUtil.getInstance()) orelse return); const jcall_N69538_ja = .{ (Inheritance.jx((ev orelse { Inheritance.raiseNull(); return; }).getMotionGesture()) orelse return) }; break :jcall_N69538 Inheritance.call((jcall_N69538_jo orelse { Inheritance.raiseNull(); return; }), "toString", jcall_N69538_ja); }) orelse return) }; break :jcall_N69511 (jcall_N69511_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N69511_ja[0]); }) orelse return);
            _ = (Inheritance.jx(jcall_N69609: { const jcall_N69609_jo = JavaRc.rd(self.logUtil); const jcall_N69609_ja = .{ (Inheritance.jx(Object.toString(Object.of(stringBuffer))) orelse return), self, String.literal("onMotionGestureEvent"), e }; break :jcall_N69609 Inheritance.call((jcall_N69609_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N69609_ja); }) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
};

