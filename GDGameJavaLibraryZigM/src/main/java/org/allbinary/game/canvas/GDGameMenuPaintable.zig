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
const GameScrollMenuPaintable = @import("org/allbinary/game/paint/GameScrollMenuPaintable.zig").GameScrollMenuPaintable;
const MainGameDemoStatePaintable = @import("org/allbinary/game/paint/MainGameDemoStatePaintable.zig").MainGameDemoStatePaintable;
const OwnershipPaintable = @import("org/allbinary/game/paint/OwnershipPaintable.zig").OwnershipPaintable;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameMenuPaintable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameMenuPaintable";
    base: GameScrollMenuPaintable = undefined,
    

    pub fn create1(paintable: ?*Paintable) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(paintable);
        return this;
    }

    pub fn jinit1(this: *Self, paintable: ?*Paintable) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ (Inheritance.jx(Inheritance.callStatic(MainGameDemoStatePaintable, "create2", .{ (Inheritance.jx(OwnershipPaintable.getInstance()) orelse return), paintable })) orelse return), (Inheritance.jx(OwnershipPaintable.getInstance()) orelse return), (Inheritance.jx(GDGameHelpPaintable.getInstance()) orelse return), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").*) }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
};

