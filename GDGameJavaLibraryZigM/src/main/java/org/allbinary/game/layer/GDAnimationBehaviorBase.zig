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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    pub var instance: ?*GDAnimationBehaviorBase = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDAnimationBehaviorBase.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDAnimationBehaviorBase");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDAnimationBehaviorBase");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDAnimationBehaviorBase {
        if (Self.jclinit()) return Inheritance.none(?*GDAnimationBehaviorBase);
        return Inheritance.upcast(?*GDAnimationBehaviorBase, Inheritance.upcast(?*GDAnimationBehaviorBase, JavaRc.rd(GDAnimationBehaviorBase.instance)));
    }
    

    pub fn init(self: *Self, gdObject: ?*GDObject, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface) []?*IndexedAnimation {
        const JReturn_2 = []?*IndexedAnimation;
        const size: i32 = (Inheritance.arrayLength(animationInterfaceFactoryInterfaceArray) orelse return Inheritance.none(JReturn_2));
        const initIndexedAnimationInterfaceArray: []?*IndexedAnimation = array_N66017: { const array_N66017_array = Inheritance.allocateArray(?*IndexedAnimation, (Inheritance.arraySize(size) orelse return Inheritance.none(JReturn_2))) catch unreachable; @memset(array_N66017_array, null); break :array_N66017 array_N66017_array; };
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N66070 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66070);
            { // try
                jtry_4: {
                _ = value_N66093: { const value_N66093_ja = initIndexedAnimationInterfaceArray; const value_N66093_ji = index; const value_N66093_jv = Inheritance.upcast(@TypeOf(value_N66093_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(initIndexedAnimationInterfaceArray, index) orelse break :jtry_4).*), (Inheritance.jx(Inheritance.cast(?*IndexedAnimation, (Inheritance.jx(jcall_N66132: { const jcall_N66132_jo = JavaRc.rd((Inheritance.at(animationInterfaceFactoryInterfaceArray, index) orelse break :jtry_4).*); const jcall_N66132_ja = .{ (Inheritance.jx(Object.hashCode(Object.of(gdObject))) orelse break :jtry_4) }; break :jcall_N66132 Inheritance.call((jcall_N66132_jo orelse { Inheritance.raiseNull(); break :jtry_4; }), "getInstance", jcall_N66132_ja); }) orelse break :jtry_4))) orelse break :jtry_4))); JavaRc.store(&(Inheritance.at(value_N66093_ja, value_N66093_ji) orelse break :jtry_4).*, value_N66093_jv); break :value_N66093 {}; };
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |e| {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_2)));
                _ = (Inheritance.jx(jcall_N66286: { const jcall_N66286_jo = JavaRc.rd(self.logUtil); const jcall_N66286_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_2)).append((Inheritance.jx(Object.toString(Object.of(JavaRc.rd((Inheritance.at(animationInterfaceFactoryInterfaceArray, index) orelse return Inheritance.none(JReturn_2)).*)))) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(String.literal(" index: "))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).appendint(index)) orelse return Inheritance.none(JReturn_2))))) orelse return Inheritance.none(JReturn_2)), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "CONSTRUCTOR").*), e }; break :jcall_N66286 Inheritance.call((jcall_N66286_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "put", jcall_N66286_ja); }) orelse return Inheritance.none(JReturn_2));
                _ = (Inheritance.jx(jcall_N66499: { const jcall_N66499_jo = JavaRc.rd(self.logUtil); const jcall_N66499_ja = .{ (Inheritance.jx(Object.toString(Object.of(gdObject))) orelse return Inheritance.none(JReturn_2)), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "CONSTRUCTOR").*), e }; break :jcall_N66499 Inheritance.call((jcall_N66499_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "put", jcall_N66499_ja); }) orelse return Inheritance.none(JReturn_2));
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_2);
            }
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    pub fn setAnimationArray(self: *Self, rotationAnimationInterfaceArray: []?*IndexedAnimation) void {
        _ = rotationAnimationInterfaceArray;
        _ = &self;
    }
    

    pub fn hasFocus(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    pub fn setFocus(self: *Self, focused: bool) void {
        _ = focused;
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

