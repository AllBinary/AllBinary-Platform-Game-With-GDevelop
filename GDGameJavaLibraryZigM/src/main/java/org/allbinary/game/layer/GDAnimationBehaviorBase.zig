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
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDAnimationBehaviorBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDAnimationBehaviorBase";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    var instance: ?*GDAnimationBehaviorBase = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDAnimationBehaviorBase.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDAnimationBehaviorBase {
        Self.jclinit();
        return Inheritance.upcast(?*GDAnimationBehaviorBase, Inheritance.upcast(?*GDAnimationBehaviorBase, GDAnimationBehaviorBase.instance));
    }
    

    pub fn init(self: *Self, gdObject: ?*GDObject, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface) []?*IndexedAnimation {
        _ = &self;
        const size: i32 = @as(i32, @intCast(animationInterfaceFactoryInterfaceArray.len));
        const initIndexedAnimationInterfaceArray: []?*IndexedAnimation = array_N65987: { const array_N65987_array = Inheritance.allocateArray(?*IndexedAnimation, @intCast(size)) catch unreachable; @memset(array_N65987_array, null); break :array_N65987 array_N65987_array; };
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            { // try
                initIndexedAnimationInterfaceArray[@intCast(index)] = Inheritance.upcast(@TypeOf(initIndexedAnimationInterfaceArray[@intCast(index)]), Inheritance.cast(?*IndexedAnimation, Inheritance.call(animationInterfaceFactoryInterfaceArray[@intCast(index)].?, "getInstance", .{ Object.hashCode(Object.of(gdObject)) })));
            }
            // catch (Exception e):
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Object.toString(Object.of(animationInterfaceFactoryInterfaceArray[@intCast(index)])) }).?, "append", .{ String.literal(" index: ") }).?, "appendint", .{ index }))), self, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(gdObject)), self, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    pub fn setAnimationArray(self: *Self, rotationAnimationInterfaceArray: []?*IndexedAnimation) void {
        _ = rotationAnimationInterfaceArray;
        _ = &self;
    }
    

    pub fn add(self: *Self, gameLayer: ?*GDGameLayer) void {
        _ = gameLayer;
        _ = &self;
    }
    

    // throws Exception
    pub fn set(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        _ = gameLayer;
        _ = gdObject;
        _ = &self;
    }
    

    pub fn setRotation(self: *Self, gameLayer: ?*GDGameLayer, angleAdjustment: i16) void {
        _ = gameLayer;
        _ = angleAdjustment;
        _ = &self;
    }
    

    pub fn animate(self: *Self, gdObject: ?*GDObject, initIndexedAnimationInterfaceArray: []?*IndexedAnimation, timeDelta: i64) void {
        _ = gdObject;
        _ = initIndexedAnimationInterfaceArray;
        _ = timeDelta;
        _ = &self;
    }
    

    pub fn toString(self: *Self, gdObject: ?*GDObject, stringBuffer: ?*StringMaker) void {
        _ = gdObject;
        _ = stringBuffer;
        _ = &self;
    }
};

