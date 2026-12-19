// 
//Copyright (c) 2006 All Binary 
//All Rights Reserved. 
//Don't Duplicate or Distributed. 
//Trade Secret Information 
//For Internal Use Only 
//Confidential 
//Unpublished 
// 
//Created By: Travis Berthelot 
//Date: August 6, 2006 
// 
// 
//Modified By         When       ? 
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
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const AllBinaryJ2METiledLayer = @import("org/allbinary/game/layer/AllBinaryJ2METiledLayer.zig").AllBinaryJ2METiledLayer;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellPositionBaseFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.zig").GeographicMapCellPositionBaseFactory;
const GeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.zig").GeographicMapCellTypeFactory;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const AllBinaryTiledLayerFactoryInterface = @import("org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.zig").AllBinaryTiledLayerFactoryInterface;
const CustomMapGeneratorBaseFactory = @import("org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.zig").CustomMapGeneratorBaseFactory;
const RaceTrackData = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.zig").RaceTrackData;
const RaceTrackFrictionProperties = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.zig").RaceTrackFrictionProperties;
const RaceTrackGeographicMap = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.zig").RaceTrackGeographicMap;
const RaceTrackInfo = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.zig").RaceTrackInfo;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Animation = @import("org/mapeditor/core/Animation.zig").Animation;
const Frame = @import("org/mapeditor/core/Frame.zig").Frame;
const Tile = @import("org/mapeditor/core/Tile.zig").Tile;
const TileLayer = @import("org/mapeditor/core/TileLayer.zig").TileLayer;
const TileSet = @import("org/mapeditor/core/TileSet.zig").TileSet;
const TiledMap = @import("org/mapeditor/core/TiledMap.zig").TiledMap;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGeographicMap = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.map.GDGeographicMap";
    base: RaceTrackGeographicMap = undefined,
    map: ?*TiledMap = null,
    animationTileIndexArray: []i32 = &.{},
    startTimeFrameArray: []i64 = &.{},
    currentFrameArray: []i32 = &.{},
    animationArray: []?*Animation = &.{},

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
    }
    

    pub fn create10(tiledLayerFactoryInterface: ?*AllBinaryTiledLayerFactoryInterface, tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory, foregroundColor: ?*BasicColor, backgroundColor: ?*BasicColor, debugColor: ?*BasicColor, customMapGeneratorBaseFactory: ?*CustomMapGeneratorBaseFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit10(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
        return this;
    }

    pub fn jinit10(this: *Self, tiledLayerFactoryInterface: ?*AllBinaryTiledLayerFactoryInterface, tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory, foregroundColor: ?*BasicColor, backgroundColor: ?*BasicColor, debugColor: ?*BasicColor, customMapGeneratorBaseFactory: ?*CustomMapGeneratorBaseFactory) void {
        _ = &this;
        _ = tileSetImage;
        _ = debugColor;
        Inheritance.construct(&this.base, "create7", .{ Inheritance.callStatic(RaceTrackInfo, "create8", .{ Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ Inheritance.call(tileLayer.?, "getId", .{  }) }), Object.toString(Object.of(Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ Inheritance.call(tileLayer.?, "getId", .{  }) }))), Inheritance.callStatic(RaceTrackFrictionProperties, "create2", .{ 0, 0 }), foregroundColor, backgroundColor, 0, 0, 0 }), Inheritance.callStatic(RaceTrackData, "create7", .{ Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 0 }), Inheritance.call(map.?, "getTileWidth", .{  }), Inheritance.call(map.?, "getTileHeight", .{  }), Inheritance.divide(Inheritance.call(map.?, "getTileWidth", .{  }), 4), Inheritance.divide(Inheritance.call(map.?, "getTileHeight", .{  }), 4), cellTypeIdToGeographicMapCellType, Inheritance.call(tileLayer.?, "getMapArray", .{  }) }), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory.create(), GeographicMapCellPositionBaseFactory.create(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory });
        this.initFields();
        this.map = map;
        const tileList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(this, "createAnimationTiles", .{ tileList });
        const size: i32 = Inheritance.call(tileList.?, "size", .{  });
        this.animationTileIndexArray = Inheritance.upcast(@TypeOf(this.animationTileIndexArray), array_N67301: { const array_N67301_array = Inheritance.allocateArray(i32, @intCast(size)) catch unreachable; @memset(array_N67301_array, 0); break :array_N67301 array_N67301_array; });
        this.startTimeFrameArray = Inheritance.upcast(@TypeOf(this.startTimeFrameArray), array_N67344: { const array_N67344_array = Inheritance.allocateArray(i64, @intCast(size)) catch unreachable; @memset(array_N67344_array, 0); break :array_N67344 array_N67344_array; });
        this.currentFrameArray = Inheritance.upcast(@TypeOf(this.currentFrameArray), array_N67387: { const array_N67387_array = Inheritance.allocateArray(i32, @intCast(size)) catch unreachable; @memset(array_N67387_array, 0); break :array_N67387 array_N67387_array; });
        this.animationArray = Inheritance.upcast(@TypeOf(this.animationArray), array_N67430: { const array_N67430_array = Inheritance.allocateArray(?*Animation, @intCast(size)) catch unreachable; @memset(array_N67430_array, null); break :array_N67430 array_N67430_array; });
        _ = Inheritance.call(this, "setAnimations", .{ tileList });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getMap(self: *Self) ?*TiledMap {
        return Inheritance.upcast(?*TiledMap, self.map);
    }
    

    pub fn createAnimationTiles(self: *Self, tileList: ?*BasicArrayList) void {
        const tileSetList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self.map.?, "getTileSets", .{  }));
        const size: i32 = Inheritance.call(tileSetList.?, "size", .{  });
        if (size > 0) {
            var tileSet: ?*TileSet = null;
            var tile: ?*Tile = null;
            var animation: ?*Animation = null;
            var tileCount: i32 = 0;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                tileSet = Inheritance.upcast(@TypeOf(tileSet), Inheritance.cast(?*TileSet, Inheritance.call(tileSetList.?, "get", .{ index })));
                tileCount = Inheritance.call(tileSet.?, "getTilecount", .{  });
                {
                    var index2: i32 = 0;
                    while (index2 < tileCount) : (index2 += 1) {
                    tile = Inheritance.upcast(@TypeOf(tile), Inheritance.call(tileSet.?, "getTile", .{ index2 }));
                    animation = Inheritance.upcast(@TypeOf(animation), Inheritance.call(tile.?, "getAnimation", .{  }));
                    if (!Object.same(animation, (jclinit_N68232: { Inheritance.clinit(Animation); break :jclinit_N68232 Inheritance.Declaring(Animation, "NULL_ANIMATION").NULL_ANIMATION; }))) {
                        _ = Inheritance.call(tileList.?, "add", .{ tile });
                    }
                    }
                }
                }
            }
        }
    }
    

    pub fn setAnimations(self: *Self, tileList: ?*BasicArrayList) void {
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* })) {
            return;
        }
        const size: i32 = Inheritance.call(tileList.?, "size", .{  });
        var animationTileIndex: i32 = 0;
        const CREATING_ANIMATION_TILE: ?*String = String.literal("Creating AnimationTile: ");
        var tile: ?*Tile = null;
        var animation: ?*Animation = null;
        const allBinaryJ2METiledLayer: ?*AllBinaryJ2METiledLayer = Inheritance.upcast(?*AllBinaryJ2METiledLayer, Inheritance.cast(?*AllBinaryJ2METiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  })));
        const tiledLayer: ?*TiledLayer = Inheritance.upcast(?*TiledLayer, Inheritance.call(allBinaryJ2METiledLayer.?, "getTiledLayer", .{  }));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            tile = Inheritance.upcast(@TypeOf(tile), Inheritance.cast(?*Tile, Inheritance.call(tileList.?, "get", .{ index })));
            animationTileIndex = Inheritance.call(tiledLayer.?, "createAnimatedTile", .{ Inheritance.call(tile.?, "getId", .{  }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(CREATING_ANIMATION_TILE, animationTileIndex), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
            animation = Inheritance.upcast(@TypeOf(animation), Inheritance.call(tile.?, "getAnimation", .{  }));
            self.animationArray[@intCast(index)] = animation;
            self.animationTileIndexArray[@intCast(index)] = animationTileIndex;
            _ = Inheritance.call(allBinaryJ2METiledLayer.?, "updateCells", .{ Inheritance.call((Inheritance.cast(?*TileLayer, Inheritance.call(self.map.?, "getLayer", .{ 0 }))).?, "getMapArray", .{  }), Inheritance.call((Inheritance.cast(?*Frame, Inheritance.call(Inheritance.call(animation.?, "getFrame", .{  }).?, "get", .{ 0 }))).?, "getTileid", .{  }), animationTileIndex });
            }
        }
    }
    

    pub fn update(self: *Self) void {
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* })) {
            return;
        }
        const startTime: i64 = Inheritance.fieldPointer(GameTickTimeDelayHelperFactory.getInstance().?, "startTime").*;
        const size: i32 = @as(i32, @intCast(self.animationArray.len));
        var animation: ?*Animation = null;
        var frame: ?*Frame = null;
        const tiledLayer: ?*TiledLayer = Inheritance.upcast(?*TiledLayer, Inheritance.call((Inheritance.cast(?*AllBinaryJ2METiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }))).?, "getTiledLayer", .{  }));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            animation = Inheritance.upcast(@TypeOf(animation), Inheritance.cast(?*Animation, self.animationArray[@intCast(index)]));
            frame = Inheritance.upcast(@TypeOf(frame), Inheritance.cast(?*Frame, Inheritance.call(Inheritance.call(animation.?, "getFrame", .{  }).?, "get", .{ self.currentFrameArray[@intCast(index)] })));
            if (Inheritance.arithmetic(.greater, startTime - self.startTimeFrameArray[@intCast(index)], Inheritance.call(frame.?, "getDuration", .{  }))) {
                self.startTimeFrameArray[@intCast(index)] = startTime;
                _ = Inheritance.call(tiledLayer.?, "setAnimatedTile", .{ self.animationTileIndexArray[@intCast(index)], Inheritance.call(frame.?, "getTileid", .{  }) });
                if (self.currentFrameArray[@intCast(index)] + 1 < Inheritance.call(Inheritance.call(animation.?, "getFrame", .{  }).?, "size", .{  })) {
                    self.currentFrameArray[@intCast(index)] += 1;
                } else {
                    self.currentFrameArray[@intCast(index)] = 0;
                }
            }
            }
        }
    }
    

    pub fn reset(self: *Self) void {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        const lastHeight: i32 = Inheritance.call(GameTickDisplayInfoSingleton.getInstance().?, "getLastHeight", .{  });
        const y: i32 = -lastHeight + Inheritance.call(allBinaryTiledLayer.?, "getHeight", .{  });
        _ = Inheritance.call(allBinaryTiledLayer.?, "setPosition", .{ 0, -y, Inheritance.call(allBinaryTiledLayer.?, "getZP", .{  }) });
    }
    

    // throws Exception
    pub fn getCellPositionAtXY(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.callSuper(&self.base, "getCellPositionAtXY", .{ x + Inheritance.call(allBinaryTiledLayer.?, "getXP", .{  }), y + Inheritance.call(allBinaryTiledLayer.?, "getYP", .{  }) }));
    }
    

    pub fn getCellPositionAtXYNoThrow(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.callSuper(&self.base, "getCellPositionAtXYNoThrow", .{ x + Inheritance.call(allBinaryTiledLayer.?, "getXP", .{  }), y + Inheritance.call(allBinaryTiledLayer.?, "getYP", .{  }) }));
    }
};

