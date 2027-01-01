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
// package org.allbinary.game.gd.input

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const GameInputMapping = @import("org/allbinary/game/input/mapping/GameInputMapping.zig").GameInputMapping;

pub const GDGameGameInputMappingFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.input.GDGameGameInputMappingFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    gameInputMappingArray: []?*GameInputMapping = &.{},
    pub var SINGLETON: ?*GDGameGameInputMappingFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&SINGLETON, (Inheritance.jx(GDGameGameInputMappingFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.gd.input.GDGameGameInputMappingFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.gd.input.GDGameGameInputMappingFactory");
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
        JavaRc.store(&this.gameInputMappingArray, array_N65783: { const array_N65783_array = Inheritance.allocateArray(?*GameInputMapping, @intCast(7)) catch unreachable; @memset(array_N65783_array, null); break :array_N65783 array_N65783_array; });
    }
    

    pub fn getInstance() ?*GDGameGameInputMappingFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDGameGameInputMappingFactory);
        return Inheritance.upcast(?*GDGameGameInputMappingFactory, Inheritance.upcast(?*GDGameGameInputMappingFactory, JavaRc.rd(GDGameGameInputMappingFactory.SINGLETON)));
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
        const gameKeyFactory: ?*GameKeyFactory = Inheritance.upcast(?*GameKeyFactory, (Inheritance.jx(GameKeyFactory.getInstance()) orelse return));
        _ = value_N65902: { const value_N65902_ja = JavaRc.rd(this.gameInputMappingArray); const value_N65902_ji = 0; const value_N65902_jv = Inheritance.upcast(@TypeOf(value_N65902_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 0) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Fire"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "KEY_NUM1").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N65902_ja, value_N65902_ji) orelse return).*, value_N65902_jv); break :value_N65902 {}; };
        _ = value_N65993: { const value_N65993_ja = JavaRc.rd(this.gameInputMappingArray); const value_N65993_ji = 1; const value_N65993_jv = Inheritance.upcast(@TypeOf(value_N65993_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 1) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Up"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "UP").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N65993_ja, value_N65993_ji) orelse return).*, value_N65993_jv); break :value_N65993 {}; };
        _ = value_N66084: { const value_N66084_ja = JavaRc.rd(this.gameInputMappingArray); const value_N66084_ji = 2; const value_N66084_jv = Inheritance.upcast(@TypeOf(value_N66084_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 2) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Left"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "LEFT").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N66084_ja, value_N66084_ji) orelse return).*, value_N66084_jv); break :value_N66084 {}; };
        _ = value_N66175: { const value_N66175_ja = JavaRc.rd(this.gameInputMappingArray); const value_N66175_ji = 3; const value_N66175_jv = Inheritance.upcast(@TypeOf(value_N66175_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 3) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Right"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "RIGHT").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N66175_ja, value_N66175_ji) orelse return).*, value_N66175_jv); break :value_N66175 {}; };
        _ = value_N66266: { const value_N66266_ja = JavaRc.rd(this.gameInputMappingArray); const value_N66266_ji = 4; const value_N66266_jv = Inheritance.upcast(@TypeOf(value_N66266_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 4) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Down"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "DOWN").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N66266_ja, value_N66266_ji) orelse return).*, value_N66266_jv); break :value_N66266 {}; };
        _ = value_N66357: { const value_N66357_ja = JavaRc.rd(this.gameInputMappingArray); const value_N66357_ji = 5; const value_N66357_jv = Inheritance.upcast(@TypeOf(value_N66357_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 5) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Zoom Out"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "KEY_NUM3").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N66357_ja, value_N66357_ji) orelse return).*, value_N66357_jv); break :value_N66357 {}; };
        _ = value_N66448: { const value_N66448_ja = JavaRc.rd(this.gameInputMappingArray); const value_N66448_ji = 6; const value_N66448_jv = Inheritance.upcast(@TypeOf(value_N66448_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.gameInputMappingArray), 6) orelse return).*), (Inheritance.jx(GameInputMapping.create2(String.literal("Zoom In"), JavaRc.rd(Inheritance.fieldPointer((gameKeyFactory orelse { Inheritance.raiseNull(); return; }), "KEY_NUM0").*))) orelse return))); JavaRc.store(&(Inheritance.at(value_N66448_ja, value_N66448_ji) orelse return).*, value_N66448_jv); break :value_N66448 {}; };
    }
    

    pub fn get(self: *Self) []?*GameInputMapping {
        return JavaRc.rd(self.gameInputMappingArray);
    }
};

