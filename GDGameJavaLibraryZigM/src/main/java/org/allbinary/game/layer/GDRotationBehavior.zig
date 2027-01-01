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
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GraphicsStrings = @import("org/allbinary/graphics/GraphicsStrings.zig").GraphicsStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDRotationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRotationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    frameUtil: ?*FrameUtil = null,
    rotationAnimationInterfaceArrayP: []?*RotationAnimation = &.{},

    fn initFields(this: *Self) void {
        JavaRc.store(&this.frameUtil, Inheritance.upcast(?*FrameUtil, (Inheritance.jx(FrameUtil.getInstance()) orelse return)));
        JavaRc.store(&this.rotationAnimationInterfaceArrayP, Inheritance.fieldPointer(((Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_ROTATION_ANIMATION_ARRAY").*);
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
    

    pub fn init(self: *Self, gdObject: ?*GDObject, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface) []?*IndexedAnimation {
        const JReturn_1 = []?*IndexedAnimation;
        const size: i32 = (Inheritance.arrayLength(animationInterfaceFactoryInterfaceArray) orelse return Inheritance.none(JReturn_1));
        const initIndexedAnimationInterfaceArray: []?*RotationAnimation = array_N66047: { const array_N66047_array = Inheritance.allocateArray(?*RotationAnimation, (Inheritance.arraySize(size) orelse return Inheritance.none(JReturn_1))) catch unreachable; @memset(array_N66047_array, null); break :array_N66047 array_N66047_array; };
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N66100 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66100);
            { // try
                jtry_3: {
                _ = value_N66123: { const value_N66123_ja = initIndexedAnimationInterfaceArray; const value_N66123_ji = index; const value_N66123_jv = Inheritance.upcast(@TypeOf(value_N66123_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(initIndexedAnimationInterfaceArray, index) orelse break :jtry_3).*), (Inheritance.jx(Inheritance.cast(?*RotationAnimation, (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(animationInterfaceFactoryInterfaceArray, index) orelse break :jtry_3).*) orelse { Inheritance.raiseNull(); break :jtry_3; }), "getInstance", .{ 0 })) orelse break :jtry_3))) orelse break :jtry_3))); JavaRc.store(&(Inheritance.at(value_N66123_ja, value_N66123_ji) orelse break :jtry_3).*, value_N66123_jv); break :value_N66123 {}; };
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |e| {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_1)));
                _ = (Inheritance.jx(jcall_N66300: { const jcall_N66300_jo = JavaRc.rd(self.base.logUtil); const jcall_N66300_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_1)).append((Inheritance.jx(Object.toString(Object.of(JavaRc.rd((Inheritance.at(animationInterfaceFactoryInterfaceArray, index) orelse return Inheritance.none(JReturn_1)).*)))) orelse return Inheritance.none(JReturn_1)))) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).append(String.literal(" index: "))) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).appendint(index)) orelse return Inheritance.none(JReturn_1))))) orelse return Inheritance.none(JReturn_1)), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "CONSTRUCTOR").*), e }; break :jcall_N66300 Inheritance.call((jcall_N66300_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "put", jcall_N66300_ja); }) orelse return Inheritance.none(JReturn_1));
                _ = (Inheritance.jx(jcall_N66514: { const jcall_N66514_jo = JavaRc.rd(self.base.logUtil); const jcall_N66514_ja = .{ (Inheritance.jx(Object.toString(Object.of(gdObject))) orelse return Inheritance.none(JReturn_1)), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "CONSTRUCTOR").*), e }; break :jcall_N66514 Inheritance.call((jcall_N66514_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "put", jcall_N66514_ja); }) orelse return Inheritance.none(JReturn_1));
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_1);
            }
            }
        }
        JavaRc.store(&self.rotationAnimationInterfaceArrayP, initIndexedAnimationInterfaceArray);
        return initIndexedAnimationInterfaceArray;
    }
    

    pub fn setAnimationArray(self: *Self, rotationAnimationInterfaceArray: []?*IndexedAnimation) void {
        JavaRc.store(&self.rotationAnimationInterfaceArrayP, Inheritance.upcast(@TypeOf(self.rotationAnimationInterfaceArrayP), (Inheritance.jx(Inheritance.cast([]?*RotationAnimation, rotationAnimationInterfaceArray)) orelse return)));
    }
    

    pub fn getRotationAnimationInterfaceArray(self: *Self) []?*RotationAnimation {
        return JavaRc.rd(self.rotationAnimationInterfaceArrayP);
    }
    

    // throws Exception
    pub fn set(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        _ = gameLayer;
        _ = gdObject;
        const size: i32 = (Inheritance.arrayLength(self.rotationAnimationInterfaceArrayP) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67104 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67104);
            _ = (Inheritance.jx(jcall_N67116: { const jcall_N67116_jo = JavaRc.rd((Inheritance.at(self.rotationAnimationInterfaceArrayP, index) orelse return).*); const jcall_N67116_ja = .{ (Inheritance.jx((JavaRc.rd(self.frameUtil) orelse { Inheritance.raiseNull(); return; }).getFrameForAngle(Inheritance.number(i16, 0), 1)) orelse return) }; break :jcall_N67116 Inheritance.call((jcall_N67116_jo orelse { Inheritance.raiseNull(); return; }), "setFrame", jcall_N67116_ja); }) orelse return);
            }
        }
    }
    

    pub fn setRotation(self: *Self, gameLayer: ?*GDGameLayer, angleAdjustment: i16) void {
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        var rotationAnimation: ?*RotationAnimation = null;
        rotationAnimation = Inheritance.upcast(@TypeOf(rotationAnimation), JavaRc.rd((Inheritance.at(self.rotationAnimationInterfaceArrayP, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*));
        if ((@as(i32, angleAdjustment) > @as(i32, 0))) {
            var value: i16 = angleAdjustment;
            while ((@as(i32, value) > @as(i32, 0))) {
                const jrcl_N67747 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67747);
                _ = (Inheritance.jx(Inheritance.call((rotationAnimation orelse { Inheritance.raiseNull(); return; }), "nextRotation", .{  })) orelse return);
                value -%= 1;
            }
        } else {
            var value: i16 = angleAdjustment;
            while ((@as(i32, value) < @as(i32, 0))) {
                const jrcl_N67622 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67622);
                _ = (Inheritance.jx(Inheritance.call((rotationAnimation orelse { Inheritance.raiseNull(); return; }), "previousRotation", .{  })) orelse return);
                value +%= 1;
            }
        }
    }
    

    pub fn toString(self: *Self, gdObject: ?*GDObject, stringBuffer: ?*StringMaker) void {
        const rotationAnimation: ?*RotationAnimation = Inheritance.upcast(?*RotationAnimation, JavaRc.rd((Inheritance.at(self.rotationAnimationInterfaceArrayP, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*));
        _ = jcall_N68001: { const jcall_N68001_jo = (Inheritance.jx(jcall_N68017: { const jcall_N68017_jo = stringBuffer; const jcall_N68017_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsStrings.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ANGLE").*) }; break :jcall_N68017 (jcall_N68017_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N68017_ja[0]); }) orelse return); const jcall_N68001_ja = .{ @as(i32, (Inheritance.jx(((Inheritance.jx(Inheritance.call((rotationAnimation orelse { Inheritance.raiseNull(); return; }), "getAngleInfoP", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getAngle()) orelse return)) }; break :jcall_N68001 (jcall_N68001_jo orelse { Inheritance.raiseNull(); return; }).appendint(jcall_N68001_ja[0]); };
    }
};

