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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    tileLayer: ?*TileLayer = null,
    map: ?*TiledMap = null,
    tileSetImage: ?*Image = null,
    debugColor: ?*BasicColor = null,
    useAsMiniAllBinaryTiledLayerLateInit: ?*AllBinaryTiledLayer = null,
    // Implements AllBinaryTiledLayerFactoryInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
    }
    

    pub fn create5(tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, debugColor: ?*BasicColor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor);
        return this;
    }

    pub fn jinit5(this: *Self, tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, debugColor: ?*BasicColor) void {
        _ = &this;
        _ = cellTypeIdToGeographicMapCellType;
        this.initFields();
        JavaRc.store(&this.tileLayer, tileLayer);
        JavaRc.store(&this.map, map);
        JavaRc.store(&this.tileSetImage, tileSetImage);
        JavaRc.store(&this.debugColor, debugColor);
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        _ = raceTrackInfo;
        _ = raceTrackData;
        const JReturn_2 = ?*AllBinaryTiledLayer;
        JavaRc.store(&self.useAsMiniAllBinaryTiledLayerLateInit, Inheritance.upcast(@TypeOf(self.useAsMiniAllBinaryTiledLayerLateInit), (Inheritance.jx(PlacementAllBinaryJ2METiledLayer.create4((Inheritance.jx(((Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getAt(-1)) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx(TiledLayer.create5((Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).base.getWidth()) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).base.getHeight()) orelse return Inheritance.none(JReturn_2)), JavaRc.rd(self.tileSetImage), ((Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).base.getTileWidth()) orelse return Inheritance.none(JReturn_2))), ((Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).base.getTileHeight()) orelse return Inheritance.none(JReturn_2))))) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx((JavaRc.rd(self.tileLayer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getMapArray()) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx((JavaRc.rd(self.debugColor) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).intValue()) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))));
        return Inheritance.upcast(?*AllBinaryTiledLayer, JavaRc.rd(self.useAsMiniAllBinaryTiledLayerLateInit));
    }
    

    // throws Exception
    pub fn getMiniInstance(self: *Self, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        _ = raceTrackData;
        return Inheritance.upcast(?*AllBinaryTiledLayer, JavaRc.rd(self.useAsMiniAllBinaryTiledLayerLateInit));
    }
};

