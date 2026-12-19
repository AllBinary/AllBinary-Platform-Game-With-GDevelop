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
const allocator = std.heap.page_allocator;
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
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    gameLayerDraggedList: ?*BasicArrayList = null,
    // Implements MotionGestureEventListener

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.gameLayerDraggedList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(self.commonStrings.?, "NOT_IMPLEMENTED").*, self });
    }
    

    pub fn onUpMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onDownMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onDiagonalDownRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onDiagonalDownLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onDiagonalUpRightMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onDiagonalUpLeftMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = Inheritance.call(self, "onMotionGestureEvent", .{ ev });
    }
    

    pub fn onScrolledMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn onPressedMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
        const allBinaryGameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*);
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(ev.?, "getCurrentPoint", .{  }));
        const size: i32 = Inheritance.call(allBinaryGameLayerManager.?, "getSize", .{  });
        var draggableGameLayer: ?*CollidableDestroyableDamageableLayer = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            draggableGameLayer = Inheritance.upcast(@TypeOf(draggableGameLayer), Inheritance.cast(?*CollidableDestroyableDamageableLayer, Inheritance.call(allBinaryGameLayerManager.?, "getLayerAt", .{ index })));
            if (Inheritance.call(self.gameLayerDraggedList.?, "size", .{  }) == 0) {
                if (Inheritance.fieldPointer(draggableGameLayer.?, "isDraggable").*) {
                    if (Inheritance.call(self.rectangleCollisionUtil.?, "isInside", .{ Inheritance.call(draggableGameLayer.?, "getXP", .{  }), Inheritance.call(draggableGameLayer.?, "getYP", .{  }), Inheritance.call(draggableGameLayer.?, "getX2", .{  }), Inheritance.call(draggableGameLayer.?, "getY2", .{  }), Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }) })) {
                        Inheritance.fieldPointer(draggableGameLayer.?, "isDropped").* = false;
                        Inheritance.fieldPointer(draggableGameLayer.?, "isDragged").* = true;
                        _ = Inheritance.call(self.gameLayerDraggedList.?, "add", .{ draggableGameLayer });
                    }
                }
            }
            }
        }
    }
    

    pub fn released(self: *Self, ev: ?*MotionGestureEvent) void {
        _ = &ev;
        { // try
            const size: i32 = Inheritance.call(self.gameLayerDraggedList.?, "size", .{  });
            var draggableGameLayer: ?*CollidableDestroyableDamageableLayer = null;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                draggableGameLayer = Inheritance.upcast(@TypeOf(draggableGameLayer), Inheritance.cast(?*CollidableDestroyableDamageableLayer, Inheritance.call(self.gameLayerDraggedList.?, "get", .{ index })));
                Inheritance.fieldPointer(draggableGameLayer.?, "isDragged").* = false;
                Inheritance.fieldPointer(draggableGameLayer.?, "isDropped").* = true;
                }
            }
            _ = Inheritance.call(self.gameLayerDraggedList.?, "clear", .{  });
        }
        // catch (Exception e):
//             const stringBuffer: ?*StringMaker = StringMaker.create(); _ = stringBuffer;
//             _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION_LABEL").* });
//             _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ Inheritance.call(ev.?, "getMotionGesture", .{  }) }) });
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("release"), e });
    }
    

    pub fn onMotionGestureEvent(self: *Self, ev: ?*MotionGestureEvent) void {
        { // try
            const motionGestureInput: ?*MotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.call(ev.?, "getMotionGesture", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(TouchMotionGestureFactory.getInstance().?, "PRESSED").*)) {
                _ = Inheritance.call(self, "onPressedMotionGestureEvent", .{ ev });
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(TouchMotionGestureFactory.getInstance().?, "RELEASED").*)) {
                _ = Inheritance.call(self, "released", .{ ev });
            }
        }
        // catch (Exception e):
//             const stringBuffer: ?*StringMaker = StringMaker.create(); _ = stringBuffer;
//             _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION_LABEL").* });
//             _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ Inheritance.call(ev.?, "getMotionGesture", .{  }) }) });
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("onMotionGestureEvent"), e });
    }
};

