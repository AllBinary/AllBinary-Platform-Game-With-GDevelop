// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
// const TiledLayer = @import("javax/microedition/lcdui/game/TiledLayer.zig").TiledLayer;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const PlacementAllBinaryJ2METiledLayer = @import("org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.zig").PlacementAllBinaryJ2METiledLayer;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const AllBinaryTiledLayerFactoryInterface = @import("org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.zig").AllBinaryTiledLayerFactoryInterface;
const RaceTrackData = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.zig").RaceTrackData;
const RaceTrackInfo = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.zig").RaceTrackInfo;
const TileLayer = @import("org/mapeditor/core/TileLayer.zig").TileLayer;
const TiledMap = @import("org/mapeditor/core/TiledMap.zig").TiledMap;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDTiledLayerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.map.GDTiledLayerFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AllBinaryTiledLayerFactoryInterface };
    jdynamic: ?Object = null,
    tileLayer: ?*TileLayer = null,
    map: ?*TiledMap = null,
    tileSetImage: ?*Image = null,
    debugColor: ?*BasicColor = null,
    useAsMiniAllBinaryTiledLayerLateInit: ?*AllBinaryTiledLayer = null,
    // Implements AllBinaryTiledLayerFactoryInterface

    fn initFields(this: *Self) void {
        
        
        
        
        this.useAsMiniAllBinaryTiledLayerLateInit = null;
    }
    

    pub fn create5(tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, debugColor: ?*BasicColor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor);
        return this;
    }

    pub fn jinit5(this: *Self, tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, debugColor: ?*BasicColor) void {
        _ = &this;
        _ = cellTypeIdToGeographicMapCellType;
        this.initFields();
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        _ = raceTrackInfo;
        _ = raceTrackData;
        self.useAsMiniAllBinaryTiledLayerLateInit = Inheritance.upcast(@TypeOf(self.useAsMiniAllBinaryTiledLayerLateInit), Inheritance.callStatic(PlacementAllBinaryJ2METiledLayer, "create4", .{ Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ -1 }), Inheritance.callStatic(TiledLayer, "create5", .{ Inheritance.call(self.map.?, "getWidth", .{  }), Inheritance.call(self.map.?, "getHeight", .{  }), self.tileSetImage, Inheritance.number(i32, (Inheritance.call(self.map.?, "getTileWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(self.map.?, "getTileHeight", .{  }))) }), Inheritance.call(self.tileLayer.?, "getMapArray", .{  }), Inheritance.call(self.debugColor.?, "intValue", .{  }) }));
        return Inheritance.upcast(?*AllBinaryTiledLayer, self.useAsMiniAllBinaryTiledLayerLateInit);
    }
    

    // throws Exception
    pub fn getMiniInstance(self: *Self, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        _ = raceTrackData;
        return Inheritance.upcast(?*AllBinaryTiledLayer, self.useAsMiniAllBinaryTiledLayerLateInit);
    }
};

