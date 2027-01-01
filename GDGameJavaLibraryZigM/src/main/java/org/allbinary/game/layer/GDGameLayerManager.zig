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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const GeographicMapEventHandler = @import("org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.zig").GeographicMapEventHandler;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameLayerManager = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDGameLayerManager";
    pub const java_interfaces = .{ GeographicMapCompositeInterface };
    base: AllBinaryGameLayerManager = undefined,
    geographicMapInterfaceArray: []?*BasicGeographicMap = &.{},
    geographicMapCellTypeArray_Field: []?*GeographicMapCellType = &.{},
    layout: i32 = 0,
    // Implements GeographicMapCompositeInterface
    pub var MAX_LEVEL: i32 = 7;

    fn initFields(this: *Self) void {
        JavaRc.store(&this.geographicMapInterfaceArray, (jclinit_N65888: { if (Inheritance.initialize(BasicGeographicMap)) return; break :jclinit_N65888 Inheritance.Declaring(BasicGeographicMap, "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY").NULL_BASIC_GEOGRAPHIC_MAP_ARRAY; }));
        JavaRc.store(&this.geographicMapCellTypeArray_Field, (jclinit_N65943: { if (Inheritance.initialize(GeographicMapCellType)) return; break :jclinit_N65943 Inheritance.Declaring(GeographicMapCellType, "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY").NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY; }));
        this.layout = 0;
    }
    

    pub fn create3(backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor, gameInfo: ?*GameInfo) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(backgroundBasicColor, foregroundBasicColor, gameInfo);
        return this;
    }

    pub fn jinit3(this: *Self, backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor, gameInfo: ?*GameInfo) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ backgroundBasicColor, foregroundBasicColor, gameInfo }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn remove(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        if (Object.isNull(layerInterface)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ String.literal("Remove: null"), self, String.literal("remove") })) orelse return);
            return;
        }
        _ = self.base.base.remove(layerInterface);
    }
    

    pub fn getGeographicMapInterface(self: *Self) []?*BasicGeographicMap {
        return JavaRc.rd(self.geographicMapInterfaceArray);
    }
    

    pub fn setGeographicMapInterface(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ (Inheritance.jx(String.plus(JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "START").*), self)) orelse return), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS").*) })) orelse return);
        JavaRc.store(&self.geographicMapInterfaceArray, geographicMapInterfaceArray);
        JavaRc.store(&self.geographicMapCellTypeArray_Field, Inheritance.upcast(@TypeOf(self.geographicMapCellTypeArray_Field), array_N66696: { const array_N66696_array = Inheritance.allocateArray(?*GeographicMapCellType, (Inheritance.arraySize((Inheritance.arrayLength(self.geographicMapInterfaceArray) orelse return)) orelse return)) catch unreachable; @memset(array_N66696_array, null); break :array_N66696 array_N66696_array; }));
        const geographicMapEventHandler: ?*GeographicMapEventHandler = Inheritance.upcast(?*GeographicMapEventHandler, (Inheritance.jx(GeographicMapEventHandler.getInstance()) orelse return));
        _ = (Inheritance.jx((geographicMapEventHandler orelse { Inheritance.raiseNull(); return; }).fireEvent()) orelse return);
        _ = (geographicMapEventHandler orelse { Inheritance.raiseNull(); return; }).removeAllListeners();
    }
    

    pub fn geographicMapCellTypeArray(self: *Self) []?*GeographicMapCellType {
        return JavaRc.rd(self.geographicMapCellTypeArray_Field);
    }
};

