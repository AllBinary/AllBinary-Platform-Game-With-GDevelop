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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameGameInputMappingFactory = @import("org/allbinary/game/gd/input/GDGameGameInputMappingFactory.zig").GDGameGameInputMappingFactory;
const AnimationInterface = @import("org/allbinary/animation/AnimationInterface.zig").AnimationInterface;
const HelpPaintable = @import("org/allbinary/game/paint/help/HelpPaintable.zig").HelpPaintable;
const InputMappingHelpPaintable = @import("org/allbinary/game/paint/help/InputMappingHelpPaintable.zig").InputMappingHelpPaintable;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameInputMappingHelpPaintable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable";
    pub const java_interfaces = .{ AnimationInterface };
    base: InputMappingHelpPaintable = undefined,
    // Implements AnimationInterface
    pub var SINGLETON: ?*HelpPaintable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&SINGLETON, Inheritance.upcast(?*HelpPaintable, (Inheritance.jx(GDGameInputMappingHelpPaintable.create()) orelse return)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameInputMappingHelpPaintable");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameInputMappingHelpPaintable");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(InputMappingHelpPaintable)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }
    

    pub fn getInstance() ?*HelpPaintable {
        if (Self.jclinit()) return Inheritance.none(?*HelpPaintable);
        return Inheritance.upcast(?*HelpPaintable, Inheritance.upcast(?*HelpPaintable, JavaRc.rd(GDGameInputMappingHelpPaintable.SINGLETON)));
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
        Inheritance.construct(&this.base, "create3", .{ (Inheritance.jx(((Inheritance.jx(GDGameGameInputMappingFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).get()) orelse return), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "BLACK").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").*) }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = graphics;
        _ = x;
        _ = y;
        _ = &self;
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        _ = graphics;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
    

    // throws Exception
    pub fn nextFrame(self: *Self) void {
        _ = &self;
    }
};

