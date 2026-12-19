// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Float = @import("java/lang/Float.zig").Float;

pub const GDUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDUtil";
    pub const java_numeric_methods = .{ .{ "log2", "log2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    commonSeps: ?*CommonSeps = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    randomFactory: ?*MyRandomFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    globalsGameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    fStringMaker: ?*StringMaker = null,
    var instance: ?*GDUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDUtil.create();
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
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.randomFactory = Inheritance.upcast(?*MyRandomFactory, MyRandomFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.globalsGameTickTimeDelayHelper = Inheritance.callStatic(GameTickTimeDelayHelper, "create1", .{ std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() });
        this.fStringMaker = StringMaker.create();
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
    

    pub fn getInstance() ?*GDUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GDUtil, Inheritance.upcast(?*GDUtil, GDUtil.instance));
    }
    

    pub fn TimeDelta(self: *Self) f64 {
        return Inheritance.number(f64, Inheritance.fieldPointer(self.globalsGameTickTimeDelayHelper.?, "timeDelta").*) * 0.001;
    }
    

    pub fn SceneWindowWidth(self: *Self) i32 {
        return Inheritance.call(self.gameTickDisplayInfoSingleton.?, "getLastWidth", .{  });
    }
    

    pub fn SceneWindowHeight(self: *Self) i32 {
        return Inheritance.call(self.gameTickDisplayInfoSingleton.?, "getLastHeight", .{  });
    }
    

    pub fn Random__int(self: *Self, range: i32) i32 {
        return Inheritance.call(self.randomFactory.?, "getAbsoluteNextInt", .{ range + 1 });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Random__double(self: *Self, range: f64) f32 {
        return (Inheritance.number(f32, Inheritance.call(self.randomFactory.?, "getAbsoluteNextInt", .{ @as(i32, @intFromFloat((range * 1000.0))) }))) / 1000.0;
    }
    

    pub fn RandomFloatInRange__double_double(self: *Self, min_: f64, max_: f64) f32 {
        const next: f64 = (max_ - min_);
        const nextF: f32 = @as(f32, @floatCast(next)) * 1000.0;
        const nextI: i32 = @round(nextF);
        const random: i32 = Inheritance.call(self.randomFactory.?, "getAbsoluteNextInt", .{ nextI });
        const randomF: f32 = @as(f32, @floatFromInt(random));
        const result: f32 = @as(f32, @floatCast(min_)) + (randomF / 1000.0);
        return result;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn RandomFloatInRange__float_float(self: *Self, min_: f32, max_: f32) f32 {
        const nextF: f32 = (max_ - min_) * 1000.0;
        const nextI: i32 = @round(nextF);
        const random: i32 = Inheritance.call(self.randomFactory.?, "getAbsoluteNextInt", .{ nextI });
        const randomF: f32 = @as(f32, @floatFromInt(random));
        const result: f32 = min_ + (randomF / 1000.0);
        return result;
    }
    

    pub fn Variable__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__float(self: *Self, value: f32) f32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__double(self: *Self, value: f64) f64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    pub fn VariableString__String(self: *Self, string: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, string);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableString__Any(self: *Self, anyType: ?Object) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Object.toString(Object.of(anyType)));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableString__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn VariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableChildCount__intArray(self: *Self, array: []i32) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    pub fn GlobalVariable__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__float(self: *Self, value: f32) f32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__long(self: *Self, value: i64) i64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn GlobalVariableString(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    pub fn GlobalVariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableChildCount__intArray(self: *Self, array: []i32) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableChildCount__longArray(self: *Self, array: []i64) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    pub fn GlobalVarToJSON__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVarToJSON__int(self: *Self, value: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVarToJSON__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn ToJSONType(self: *Self, value: ?*GDStructure) i32 {
        _ = &self;
        return Inheritance.call(value.?, "getJSONType", .{  });
    }
    

    pub fn ToJSON__GDStructure(self: *Self, value: ?*GDStructure) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.call(value.?, "toJSONAsString", .{  }));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__int(self: *Self, value: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn SceneInstancesCount(self: *Self, size: i32) i32 {
        _ = &self;
        return size;
    }
    

    pub fn MouseX(self: *Self) i32 {
        return Inheritance.call(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*.?, "getX", .{  });
    }
    

    pub fn MouseY(self: *Self) i32 {
        return Inheritance.call(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*.?, "getY", .{  });
    }
    

    pub fn MouseX2(self: *Self, string: ?*String, value: i32) i32 {
        _ = string;
        _ = value;
        return Inheritance.call(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*.?, "getX", .{  });
    }
    

    pub fn MouseY2(self: *Self, string: ?*String, value: i32) i32 {
        _ = string;
        _ = value;
        return Inheritance.call(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*.?, "getY", .{  });
    }
    

    pub fn CameraX(self: *Self, string: ?*String, value: i32) i32 {
        _ = string;
        _ = value;
        _ = &self;
        return 0;
    }
    

    pub fn CameraY(self: *Self, string: ?*String, value: i32) i32 {
        _ = string;
        _ = value;
        _ = &self;
        return 0;
    }
    

    pub fn CameraWidth(self: *Self, string: ?*String, value: i32) i32 {
        _ = string;
        _ = value;
        return Inheritance.call(self.gameTickDisplayInfoSingleton.?, "getLastWidth", .{  });
    }
    

    pub fn TimerElapsedTime(self: *Self, timeDelayHelper: ?*TimeDelayHelper) i64 {
        return Inheritance.divide(Inheritance.call(timeDelayHelper.?, "getElapsed", .{ Inheritance.fieldPointer(self.globalsGameTickTimeDelayHelper.?, "lastStartTime").* }), 1000);
    }
    

    pub fn floor__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn floor__long(self: *Self, value: i64) f32 {
        _ = &self;
        return @as(f32, @floatFromInt(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn floor__float(self: *Self, value: f32) f32 {
        _ = &self;
        return Inheritance.number(f32, @floor(@as(f64, @floatCast(value))));
    }
    

    pub fn mod(self: *Self, value: i32, mod_: i32) i32 {
        _ = &self;
        return @rem(value, mod_);
    }
    

    pub fn round__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn round__long(self: *Self, value: i64) i64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn round__float(self: *Self, value: f32) f32 {
        _ = &self;
        return Inheritance.number(f32, @round(value));
    }
    

    pub fn abs__int(self: *Self, value: i32) i32 {
        _ = &self;
        return Inheritance.abs(value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn abs__float(self: *Self, value: f32) f32 {
        _ = &self;
        return Inheritance.abs(value);
    }
    

    pub fn log2(self: *Self, value: i32) f64 {
        _ = &self;
        return @log(@as(f64, @floatFromInt(value)));
    }
    

    pub fn sin(self: *Self, angle: f64) f64 {
        _ = &self;
        return @sin(angle);
    }
    

    pub fn cos(self: *Self, angle: f64) f64 {
        _ = &self;
        return @cos(angle);
    }
    

    pub fn min(self: *Self, min_: i32, max_: i32) i32 {
        _ = &self;
        return @min(min_, max_);
    }
    

    pub fn max(self: *Self, min_: i32, max_: i32) i32 {
        _ = &self;
        return @max(min_, max_);
    }
    

    pub fn ceil(self: *Self, value: f64) i32 {
        _ = &self;
        return Inheritance.number(i32, @ceil(value));
    }
    

    pub fn ToRad(self: *Self, angdeg: f64) f64 {
        _ = &self;
        return angdeg;
    }
    

    pub fn TimeFromStart(self: *Self) i64 {
        return Inheritance.divide(Inheritance.call(self.globalsGameTickTimeDelayHelper.?, "getTimeFromStart", .{  }), 100);
    }
    

    pub fn NewLine(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonSeps.?, "NEW_LINE").*));
    }
    

    pub fn LastTouchId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn LastEndedTouchId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn TouchX(self: *Self, touchId: i32, name: ?*String, unknown: i32) i32 {
        _ = touchId;
        _ = name;
        _ = unknown;
        _ = &self;
        return 0;
    }
    

    pub fn TouchY(self: *Self, touchId: i32, name: ?*String, unknown: i32) i32 {
        _ = touchId;
        _ = name;
        _ = unknown;
        _ = &self;
        return 0;
    }
    

    pub fn ToNumber(self: *Self, string: ?*String) f32 {
        _ = &self;
        return (std.fmt.parseFloat(f32, string.?.bytes) catch @panic("java.lang.NumberFormatException"));
    }
    

    pub fn StrLength(self: *Self, string: ?*String) i32 {
        _ = &self;
        return Inheritance.call(string.?, "length", .{  });
    }
    

    pub fn StrFind(self: *Self, string: ?*String, key: ?*String) i32 {
        _ = &self;
        return Inheritance.call(string.?, "indexOf", .{ key });
    }
    

    pub fn StrReplaceAll(self: *Self, string: ?*String, find: ?*String, replace: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.call(string.?, "replace", .{ find, replace }));
    }
    

    pub fn SubStr(self: *Self, string: ?*String, startIndex: i32, endIndex: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, string.?.substring2(startIndex, endIndex));
    }
    

    pub fn ToString__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__int(self: *Self, value: i32) ?*String {
        if (Inheritance.arithmetic(.greater, Inheritance.call(self, "abs", .{ value }), 499)) {
            return Inheritance.upcast(?*String, String.valueOf(value));
        } else {
            return Inheritance.upcast(?*String, Inheritance.call(self.smallIntegerSingletonFactory.?, "getString", .{ value }));
        }
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn LargeNumberToString__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn LargeNumberToString__float(self: *Self, value: f32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(@as(i64, @intFromFloat(value))));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__float(self: *Self, value: f32) ?*String {
        _ = Inheritance.call(self.fStringMaker.?, "delete", .{ 0, Inheritance.call(self.fStringMaker.?, "length", .{  }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(self.fStringMaker.?, "appendfloat", .{ value }))));
    }
    

    pub fn ToNotString(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
};

