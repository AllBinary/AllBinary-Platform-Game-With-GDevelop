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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const ThreadLocal = @import("java/lang/ThreadLocal.zig").ThreadLocal;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;

pub const GDSceneGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDSceneGlobals";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    instructions: ?*GDInstructionState = null,
    anyKeyProcessorArray: []?*GameInputProcessor = &.{},
    inputProcessorArray: []?*GameInputProcessor = &.{},
    unmappedInputProcessorArray: []?*GameInputProcessor = &.{},
    pub var ACTIVE: ?*ThreadLocal = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&ACTIVE, (Inheritance.jx(ThreadLocal.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDSceneGlobals");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDSceneGlobals");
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
        JavaRc.store(&this.instructions, (Inheritance.jx(GDInstructionState.create()) orelse return));
        JavaRc.store(&this.anyKeyProcessorArray, array_N66455: { const array_N66455_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(1)) catch unreachable; @memset(array_N66455_array, null); break :array_N66455 array_N66455_array; });
        JavaRc.store(&this.inputProcessorArray, array_N66522: { const array_N66522_array = Inheritance.allocateArray(?*GameInputProcessor, (Inheritance.arraySize(Inheritance.fieldPointer(((Inheritance.jx(InputFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "MAX").*) orelse return)) catch unreachable; @memset(array_N66522_array, null); break :array_N66522 array_N66522_array; });
        JavaRc.store(&this.unmappedInputProcessorArray, array_N66618: { const array_N66618_array = Inheritance.allocateArray(?*GameInputProcessor, (Inheritance.arraySize(Inheritance.fieldPointer(((Inheritance.jx(InputFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "MAX").*) orelse return)) catch unreachable; @memset(array_N66618_array, null); break :array_N66618 array_N66618_array; });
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
    

    pub fn hasCurrent() bool {
        const JReturn_2 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return !Object.isNull(Inheritance.cast(?*GDSceneGlobals, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSceneGlobals.ACTIVE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{  })) orelse return Inheritance.none(JReturn_2))));
    }
    

    pub fn deactivate(self: *Self) void {
        if (Object.same(Inheritance.cast(?*GDSceneGlobals, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSceneGlobals.ACTIVE) orelse { Inheritance.raiseNull(); return; }), "get", .{  })) orelse return)), self)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSceneGlobals.ACTIVE) orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
        }
    }
    

    pub fn current() ?*GDSceneGlobals {
        const JReturn_4 = ?*GDSceneGlobals;
        if (Self.jclinit()) return Inheritance.none(?*GDSceneGlobals);
        const globals: ?*GDSceneGlobals = Inheritance.upcast(?*GDSceneGlobals, Inheritance.cast(?*GDSceneGlobals, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSceneGlobals.ACTIVE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{  })) orelse return Inheritance.none(JReturn_4))));
        if (Object.isNull(globals)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.literal("No active GDevelop scene") })) orelse return Inheritance.none(JReturn_4))); return Inheritance.none(JReturn_4); }
        }
        return Inheritance.upcast(?*GDSceneGlobals, globals);
    }
    

    pub fn activate(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(GDSceneGlobals.ACTIVE) orelse { Inheritance.raiseNull(); return; }), "set", .{ self });
    }
    // Public field names match the named children in a GDevelop coordinate array. 
    pub const VariablePoint = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.VariablePoint";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        X: f64 = 0.0,
        Y: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create2(x: f64, y: f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(x, y);
            return this;
        }

        pub fn jinit2(this: *Self1, x: f64, y: f64) void {
            _ = &this;
            this.initFields();
            this.X = x;
            this.Y = y;
        }
    };
};

