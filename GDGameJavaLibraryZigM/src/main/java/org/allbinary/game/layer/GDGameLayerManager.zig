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
const allocator = std.heap.page_allocator;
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
        this.geographicMapInterfaceArray = (jclinit_N65885: { Inheritance.clinit(BasicGeographicMap); break :jclinit_N65885 Inheritance.Declaring(BasicGeographicMap, "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY").NULL_BASIC_GEOGRAPHIC_MAP_ARRAY; });
        this.geographicMapCellTypeArray_Field = (jclinit_N65936: { Inheritance.clinit(GeographicMapCellType); break :jclinit_N65936 Inheritance.Declaring(GeographicMapCellType, "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY").NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY; });
        this.layout = 0;
    }
    

    pub fn create3(backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor, gameInfo: ?*GameInfo) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(backgroundBasicColor, foregroundBasicColor, gameInfo);
        return this;
    }

    pub fn jinit3(this: *Self, backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor, gameInfo: ?*GameInfo) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ backgroundBasicColor, foregroundBasicColor, gameInfo });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn remove(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        if (Object.isNull(layerInterface)) {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("Remove: null"), self, String.literal("remove") });
            return;
        }
        _ = Inheritance.callSuper(&self.base, "remove", .{ layerInterface });
    }
    

    pub fn getGeographicMapInterface(self: *Self) []?*BasicGeographicMap {
        return self.geographicMapInterfaceArray;
    }
    

    pub fn setGeographicMapInterface(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.plus(Inheritance.fieldPointer(commonStrings.?, "START").*, self), self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
        self.geographicMapInterfaceArray = geographicMapInterfaceArray;
        self.geographicMapCellTypeArray_Field = Inheritance.upcast(@TypeOf(self.geographicMapCellTypeArray_Field), array_N66574: { const array_N66574_array = Inheritance.allocateArray(?*GeographicMapCellType, @intCast(@as(i32, @intCast(self.geographicMapInterfaceArray.len)))) catch unreachable; @memset(array_N66574_array, null); break :array_N66574 array_N66574_array; });
        const geographicMapEventHandler: ?*GeographicMapEventHandler = Inheritance.upcast(?*GeographicMapEventHandler, GeographicMapEventHandler.getInstance());
        _ = Inheritance.call(geographicMapEventHandler.?, "fireEvent", .{  });
        _ = Inheritance.call(geographicMapEventHandler.?, "removeAllListeners", .{  });
    }
    

    pub fn geographicMapCellTypeArray(self: *Self) []?*GeographicMapCellType {
        return self.geographicMapCellTypeArray_Field;
    }
};

