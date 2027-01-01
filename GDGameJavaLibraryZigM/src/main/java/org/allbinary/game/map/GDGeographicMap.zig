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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.born(this);
        this.jinit10(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
        return this;
    }

    pub fn jinit10(this: *Self, tiledLayerFactoryInterface: ?*AllBinaryTiledLayerFactoryInterface, tileLayer: ?*TileLayer, cellTypeIdToGeographicMapCellType: []i32, map: ?*TiledMap, tileSetImage: ?*Image, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory, foregroundColor: ?*BasicColor, backgroundColor: ?*BasicColor, debugColor: ?*BasicColor, customMapGeneratorBaseFactory: ?*CustomMapGeneratorBaseFactory) void {
        _ = &this;
        _ = tileSetImage;
        _ = debugColor;
        Inheritance.construct(&this.base, "create7", .{ (Inheritance.jx(RaceTrackInfo.create8((Inheritance.jx(jcall_N66796: { const jcall_N66796_jo = (Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return); const jcall_N66796_ja = .{ (Inheritance.jx((tileLayer orelse { Inheritance.raiseNull(); return; }).base.base.base.getId()) orelse return) }; break :jcall_N66796 (jcall_N66796_jo orelse { Inheritance.raiseNull(); return; }).getAt(jcall_N66796_ja[0]); }) orelse return), (Inheritance.jx(String.valueOf((Inheritance.jx(jcall_N66875: { const jcall_N66875_jo = (Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return); const jcall_N66875_ja = .{ (Inheritance.jx((tileLayer orelse { Inheritance.raiseNull(); return; }).base.base.base.getId()) orelse return) }; break :jcall_N66875 (jcall_N66875_jo orelse { Inheritance.raiseNull(); return; }).getAt(jcall_N66875_ja[0]); }) orelse return).?)) orelse return), (Inheritance.jx(RaceTrackFrictionProperties.create2(0, 0)) orelse return), foregroundColor, backgroundColor, 0, 0, 0)) orelse return), (Inheritance.jx(RaceTrackData.create7((Inheritance.jx(((Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getAt(0)) orelse return), (Inheritance.jx((map orelse { Inheritance.raiseNull(); return; }).base.getTileWidth()) orelse return), (Inheritance.jx((map orelse { Inheritance.raiseNull(); return; }).base.getTileHeight()) orelse return), @divTrunc((Inheritance.jx((map orelse { Inheritance.raiseNull(); return; }).base.getTileWidth()) orelse return), @as(i32, 4)), @divTrunc((Inheritance.jx((map orelse { Inheritance.raiseNull(); return; }).base.getTileHeight()) orelse return), @as(i32, 4)), cellTypeIdToGeographicMapCellType, (Inheritance.jx((tileLayer orelse { Inheritance.raiseNull(); return; }).getMapArray()) orelse return))) orelse return), tiledLayerFactoryInterface, (Inheritance.jx(SimpleGeographicMapCellPositionFactory.create()) orelse return), (Inheritance.jx(GeographicMapCellPositionBaseFactory.create()) orelse return), geographicMapCellTypeFactory, customMapGeneratorBaseFactory }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.map, map);
        const tileList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return));
        _ = (Inheritance.jx(this.createAnimationTiles(tileList)) orelse return);
        const size: i32 = (Inheritance.jx((tileList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        JavaRc.store(&this.animationTileIndexArray, Inheritance.upcast(@TypeOf(this.animationTileIndexArray), array_N67527: { const array_N67527_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N67527_array, 0); break :array_N67527 array_N67527_array; }));
        JavaRc.store(&this.startTimeFrameArray, Inheritance.upcast(@TypeOf(this.startTimeFrameArray), array_N67581: { const array_N67581_array = Inheritance.allocateArray(i64, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N67581_array, 0); break :array_N67581 array_N67581_array; }));
        JavaRc.store(&this.currentFrameArray, Inheritance.upcast(@TypeOf(this.currentFrameArray), array_N67635: { const array_N67635_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N67635_array, 0); break :array_N67635 array_N67635_array; }));
        JavaRc.store(&this.animationArray, Inheritance.upcast(@TypeOf(this.animationArray), array_N67689: { const array_N67689_array = Inheritance.allocateArray(?*Animation, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N67689_array, null); break :array_N67689 array_N67689_array; }));
        _ = this.setAnimations(tileList);
        Inheritance.bindOverrides(this);
    }
    

    pub fn getMap(self: *Self) ?*TiledMap {
        return Inheritance.upcast(?*TiledMap, JavaRc.rd(self.map));
    }
    

    pub fn createAnimationTiles(self: *Self, tileList: ?*BasicArrayList) void {
        const tileSetList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return; }).base.getTileSets()) orelse return));
        const size: i32 = (Inheritance.jx((tileSetList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        if ((size > @as(i32, 0))) {
            var tileSet: ?*TileSet = null;
            var tile: ?*Tile = null;
            var animation: ?*Animation = null;
            var tileCount: i32 = 0;
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N68361 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68361);
                tileSet = JavaRc.hold(jrcl_N68361 - 1, Inheritance.upcast(@TypeOf(tileSet), (Inheritance.jx(Inheritance.cast(?*TileSet, (Inheritance.jx((tileSetList orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
                tileCount = (Inheritance.jx((tileSet orelse { Inheritance.raiseNull(); return; }).base.getTilecount()) orelse return);
                {
                    var index2: i32 = 0;
                    while ((index2 < tileCount)) : (index2 +%= 1) {
                    const jrcl_N68492 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68492);
                    tile = JavaRc.hold(jrcl_N68361 - 1, Inheritance.upcast(@TypeOf(tile), (Inheritance.jx((tileSet orelse { Inheritance.raiseNull(); return; }).getTile(index2)) orelse return)));
                    animation = JavaRc.hold(jrcl_N68361 - 1, Inheritance.upcast(@TypeOf(animation), (Inheritance.jx((tile orelse { Inheritance.raiseNull(); return; }).base.getAnimation()) orelse return)));
                    if (!Object.same(animation, JavaRc.rd((jclinit_N68627: { if (Inheritance.initialize(Animation)) return; break :jclinit_N68627 Inheritance.Declaring(Animation, "NULL_ANIMATION").NULL_ANIMATION; })))) {
                        _ = (Inheritance.jx(Inheritance.call((tileList orelse { Inheritance.raiseNull(); return; }), "add", .{ tile })) orelse return);
                    }
                    }
                }
                }
            }
        }
    }
    

    pub fn setAnimations(self: *Self, tileList: ?*BasicArrayList) void {
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return));
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, (Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return));
        if (((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_2D_AND_3D").*) })) orelse return) or (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_3D").*) })) orelse return))) {
            return;
        }
        const size: i32 = (Inheritance.jx((tileList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        var animationTileIndex: i32 = 0;
        const CREATING_ANIMATION_TILE: ?*String = String.literal("Creating AnimationTile: ");
        var tile: ?*Tile = null;
        var animation: ?*Animation = null;
        const allBinaryJ2METiledLayer: ?*AllBinaryJ2METiledLayer = Inheritance.upcast(?*AllBinaryJ2METiledLayer, (Inheritance.jx(Inheritance.cast(?*AllBinaryJ2METiledLayer, (Inheritance.jx(self.base.base.getAllBinaryTiledLayer()) orelse return))) orelse return));
        const tiledLayer: ?*TiledLayer = Inheritance.upcast(?*TiledLayer, (Inheritance.jx((allBinaryJ2METiledLayer orelse { Inheritance.raiseNull(); return; }).getTiledLayer()) orelse return));
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N69463 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69463);
            tile = JavaRc.hold(jrcl_N69463 - 1, Inheritance.upcast(@TypeOf(tile), (Inheritance.jx(Inheritance.cast(?*Tile, (Inheritance.jx((tileList orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            animationTileIndex = (Inheritance.jx(jcall_N69566: { const jcall_N69566_jo = tiledLayer; const jcall_N69566_ja = .{ (Inheritance.jx((tile orelse { Inheritance.raiseNull(); return; }).base.getId()) orelse return) }; break :jcall_N69566 (jcall_N69566_jo orelse { Inheritance.raiseNull(); return; }).createAnimatedTile(jcall_N69566_ja[0]); }) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ String.plus(CREATING_ANIMATION_TILE, animationTileIndex), self, JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS").*) })) orelse return);
            JavaRc.store(&(Inheritance.at(JavaRc.rd(self.animationArray), index) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.animationArray), index) orelse return).*), value_N69759: { animation = JavaRc.hold(jrcl_N69463 - 1, Inheritance.upcast(@TypeOf(animation), Inheritance.upcast(@TypeOf(animation), (Inheritance.jx((tile orelse { Inheritance.raiseNull(); return; }).base.getAnimation()) orelse return)))); break :value_N69759 animation; }));
            (Inheritance.at(JavaRc.rd(self.animationTileIndexArray), index) orelse return).* = animationTileIndex;
            _ = (Inheritance.jx(jcall_N69860: { const jcall_N69860_jo = allBinaryJ2METiledLayer; const jcall_N69860_ja = .{ (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*TileLayer, (Inheritance.jx((JavaRc.rd(self.map) orelse { Inheritance.raiseNull(); return; }).getLayer(0)) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }).getMapArray()) orelse return), (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*Frame, (Inheritance.jx(((Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).get(0)) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }).getTileid()) orelse return), animationTileIndex }; break :jcall_N69860 (jcall_N69860_jo orelse { Inheritance.raiseNull(); return; }).base.updateCells(jcall_N69860_ja[0], jcall_N69860_ja[1], jcall_N69860_ja[2]); }) orelse return);
            }
        }
    }
    

    pub fn update(self: *Self) void {
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return));
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, (Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return));
        if (((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_2D_AND_3D").*) })) orelse return) or (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_3D").*) })) orelse return))) {
            return;
        }
        const startTime: i64 = Inheritance.fieldPointer(((Inheritance.jx(GameTickTimeDelayHelperFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "startTime").*;
        const size: i32 = (Inheritance.arrayLength(self.animationArray) orelse return);
        var animation: ?*Animation = null;
        var frame: ?*Frame = null;
        const tiledLayer: ?*TiledLayer = Inheritance.upcast(?*TiledLayer, (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*AllBinaryJ2METiledLayer, (Inheritance.jx(self.base.base.getAllBinaryTiledLayer()) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }).getTiledLayer()) orelse return));
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N70706 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70706);
            animation = JavaRc.hold(jrcl_N70706 - 1, Inheritance.upcast(@TypeOf(animation), Inheritance.cast(?*Animation, JavaRc.rd((Inheritance.at(self.animationArray, index) orelse return).*))));
            frame = JavaRc.hold(jrcl_N70706 - 1, Inheritance.upcast(@TypeOf(frame), (Inheritance.jx(Inheritance.cast(?*Frame, (Inheritance.jx(((Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).get((Inheritance.at(self.currentFrameArray, index) orelse return).*)) orelse return))) orelse return)));
            if (((startTime -% (Inheritance.at(self.startTimeFrameArray, index) orelse return).*) > @as(i64, (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return; }).getDuration()) orelse return)))) {
                (Inheritance.at(JavaRc.rd(self.startTimeFrameArray), index) orelse return).* = startTime;
                _ = (Inheritance.jx(jcall_N71042: { const jcall_N71042_jo = tiledLayer; const jcall_N71042_ja = .{ (Inheritance.at(self.animationTileIndexArray, index) orelse return).*, (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return; }).getTileid()) orelse return) }; break :jcall_N71042 (jcall_N71042_jo orelse { Inheritance.raiseNull(); return; }).setAnimatedTile(jcall_N71042_ja[0], jcall_N71042_ja[1]); }) orelse return);
                if ((((Inheritance.at(self.currentFrameArray, index) orelse return).* +% @as(i32, 1)) < (Inheritance.jx(((Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) {
                    (Inheritance.at(JavaRc.rd(self.currentFrameArray), index) orelse return).* +%= 1;
                } else {
                    (Inheritance.at(JavaRc.rd(self.currentFrameArray), index) orelse return).* = 0;
                }
            }
            }
        }
    }
    

    pub fn reset(self: *Self) void {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, (Inheritance.jx(self.base.base.getAllBinaryTiledLayer()) orelse return));
        const lastHeight: i32 = (Inheritance.jx(((Inheritance.jx(GameTickDisplayInfoSingleton.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getLastHeight()) orelse return);
        const y: i32 = ((-%lastHeight) +% (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return; }).base.getHeight()) orelse return));
        _ = jcall_N71659: { const jcall_N71659_jo = allBinaryTiledLayer; const jcall_N71659_ja = .{ 0, (-%y), (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return; }).base.getZP()) orelse return) }; break :jcall_N71659 Inheritance.call((jcall_N71659_jo orelse { Inheritance.raiseNull(); return; }), "setPosition", jcall_N71659_ja); };
    }
    

    // throws Exception
    pub fn getCellPositionAtXY(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const JReturn_11 = ?*GeographicMapCellPosition;
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, (Inheritance.jx(self.base.base.getAllBinaryTiledLayer()) orelse return Inheritance.none(JReturn_11)));
        return Inheritance.upcast(?*GeographicMapCellPosition, self.base.base.base.getCellPositionAtXY((x +% (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.getXP()) orelse return Inheritance.none(JReturn_11))), (y +% (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.getYP()) orelse return Inheritance.none(JReturn_11)))));
    }
    

    pub fn getCellPositionAtXYNoThrow(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const JReturn_12 = ?*GeographicMapCellPosition;
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, (Inheritance.jx(self.base.base.getAllBinaryTiledLayer()) orelse return Inheritance.none(JReturn_12)));
        return Inheritance.upcast(?*GeographicMapCellPosition, self.base.base.base.getCellPositionAtXYNoThrow((x +% (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).base.getXP()) orelse return Inheritance.none(JReturn_12))), (y +% (Inheritance.jx((allBinaryTiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).base.getYP()) orelse return Inheritance.none(JReturn_12)))));
    }
};

