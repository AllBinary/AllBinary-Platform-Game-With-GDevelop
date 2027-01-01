// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const Double = @import("java/lang/Double.zig").Double;
const Number = @import("java/lang/Number.zig").Number;

pub const GDContent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    tilemapJsonFile: ?*String = null,
    tilesetJsonFile: ?*String = null,
    tilemapAtlasImage: ?*String = null,
    displayMode: ?*String = null,
    layerIndex: i32 = 0,
    levelIndex: i32 = 0,
    animationSpeedScale: ?*Number = null,
    animationFps: ?*Number = null,
    directionList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        
        JavaRc.store(&this.directionList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        const projectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        JavaRc.store(&this.tilemapJsonFile, Inheritance.upcast(@TypeOf(this.tilemapJsonFile), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "TILEMAP_JSON_FILE").*))) orelse return)));
        JavaRc.store(&this.tilesetJsonFile, Inheritance.upcast(@TypeOf(this.tilesetJsonFile), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "TILESET_JSON_FILE").*))) orelse return)));
        JavaRc.store(&this.tilemapAtlasImage, Inheritance.upcast(@TypeOf(this.tilemapAtlasImage), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "TILEMAP_ATLAS_IMAGE").*))) orelse return)));
        JavaRc.store(&this.displayMode, Inheritance.upcast(@TypeOf(this.displayMode), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "DISPLAY_MODE").*))) orelse return)));
        this.layerIndex = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "LAYER_INDEX").*))) orelse return);
        var levelIndex: i32 = 0;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "LEVEL_INDEX").*))) orelse return)) {
            levelIndex = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "LEVEL_INDEX").*))) orelse return);
        }
        this.levelIndex = levelIndex;
        JavaRc.store(&this.animationSpeedScale, Inheritance.upcast(@TypeOf(this.animationSpeedScale), (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "ANIMATION_SPEED_SCALE").*))) orelse return) })) orelse return)));
        JavaRc.store(&this.animationFps, Inheritance.upcast(@TypeOf(this.animationFps), (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((projectStrings orelse { Inheritance.raiseNull(); return; }), "ANIMATION_FPS").*))) orelse return) })) orelse return)));
    }
};

