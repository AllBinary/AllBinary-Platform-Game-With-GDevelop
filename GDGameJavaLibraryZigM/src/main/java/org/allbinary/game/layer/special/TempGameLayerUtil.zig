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
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;

pub const TempGameLayerUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.TempGameLayerUtil";
    pub const java_numeric_methods = .{ .{ "clear2", "clear2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    gameLayerArray: []?*CollidableCompositeLayer = &.{},
    pub var instance: ?*TempGameLayerUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(TempGameLayerUtil.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.special.TempGameLayerUtil");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.special.TempGameLayerUtil");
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
        JavaRc.store(&this.gameLayerArray, array_N65758: { const array_N65758_array = Inheritance.allocateArray(?*CollidableCompositeLayer, @intCast(5)) catch unreachable; @memset(array_N65758_array, null); break :array_N65758 array_N65758_array; });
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
    

    pub fn getInstance() ?*TempGameLayerUtil {
        if (Self.jclinit()) return Inheritance.none(?*TempGameLayerUtil);
        return Inheritance.upcast(?*TempGameLayerUtil, Inheritance.upcast(?*TempGameLayerUtil, JavaRc.rd(TempGameLayerUtil.instance)));
    }
    

    pub fn clear(self: *Self) void {
        {
            var index: i32 = 0;
            while ((index < @as(i32, 5))) : (index +%= 1) {
            const jrcl_N65816 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65816);
            JavaRc.store(&(Inheritance.at(JavaRc.rd(self.gameLayerArray), index) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.gameLayerArray), index) orelse return).*), null));
            }
        }
    }
    

    pub fn clear2(self: *Self) void {
        _ = self.clear();
    }
};

