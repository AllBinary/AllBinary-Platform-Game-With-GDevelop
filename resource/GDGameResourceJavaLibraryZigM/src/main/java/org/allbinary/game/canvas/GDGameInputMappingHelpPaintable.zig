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
const allocator = std.heap.page_allocator;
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
    var SINGLETON: ?*HelpPaintable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.upcast(?*HelpPaintable, GDGameInputMappingHelpPaintable.create());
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
        Inheritance.clinit(InputMappingHelpPaintable);
        staticInit();
    }
    

    pub fn getInstance() ?*HelpPaintable {
        Self.jclinit();
        return Inheritance.upcast(?*HelpPaintable, Inheritance.upcast(?*HelpPaintable, GDGameInputMappingHelpPaintable.SINGLETON));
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
        Inheritance.construct(&this.base, "create3", .{ Inheritance.call(GDGameGameInputMappingFactory.getInstance().?, "get", .{  }), Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLACK").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").* });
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

