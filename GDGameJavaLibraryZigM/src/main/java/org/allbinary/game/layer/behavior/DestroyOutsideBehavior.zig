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
// package org.allbinary.game.layer.behavior

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;

pub const DestroyOutsideBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior";
    base: GDBehavior = undefined,
    gdUtil: ?*GDUtil = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.gdUtil, Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse return)));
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
    

    pub fn process(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics) bool {
        return self.process4(gameLayerList, index, graphics, @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn process4(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics, border: f64) bool {
        const JReturn_2 = bool;
        return self.process6(gameLayerList, index, graphics, border, (Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_2)));
    }
    

    pub fn process6(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics, border: f64, sceneWidth: i32, sceneHeight: i32) bool {
        _ = &self;
        const JReturn_3 = bool;
        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((gameLayerList orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).get(index)) orelse return Inheritance.none(JReturn_3)))) orelse return Inheritance.none(JReturn_3)));
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "gdObject").*));
        if (Object.isNull(gdObject)) {
            return false;
        }
        if ((@as(f64, @floatFromInt(Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "xP").*)) > (@as(f64, @floatFromInt((sceneWidth +% (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).Width(graphics)) orelse return Inheritance.none(JReturn_3))))) + border))) {
            return true;
        }
        if ((@as(f64, @floatFromInt(Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "yP").*)) > (@as(f64, @floatFromInt((sceneHeight +% (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).Height(graphics)) orelse return Inheritance.none(JReturn_3))))) + border))) {
            return true;
        }
        if ((@as(f64, @floatFromInt((Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "yP").* +% (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).Height(graphics)) orelse return Inheritance.none(JReturn_3))))) < (-border))) {
            return true;
        }
        if ((@as(f64, @floatFromInt((Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "xP").* +% (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).Width(graphics)) orelse return Inheritance.none(JReturn_3))))) < (-border))) {
            return true;
        }
        return false;
    }
    

    pub fn SceneWindowWidth(self: *Self) i32 {
        const JReturn_4 = i32;
        return (JavaRc.rd(self.gdUtil) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).SceneWindowWidth();
    }
    

    pub fn SceneWindowHeight(self: *Self) i32 {
        const JReturn_5 = i32;
        return (JavaRc.rd(self.gdUtil) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).SceneWindowHeight();
    }
};

