<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>//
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
// package org.allbinary.game.level

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayInputStream = @import("java/io/ByteArrayInputStream.zig").ByteArrayInputStream;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
// const TiledLayer = @import("javax/microedition/lcdui/game/TiledLayer.zig").TiledLayer;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const ArtificialIntelligenceInterfaceFactoryInterfaceFactory = @import("org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.zig").ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const AllBinaryJ2METiledLayer = @import("org/allbinary/game/layer/AllBinaryJ2METiledLayer.zig").AllBinaryJ2METiledLayer;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const TempMapMovementBehavior = @import("org/allbinary/game/layer/special/TempMapMovementBehavior.zig").TempMapMovementBehavior;
const TempNoMapMovementBehavior = @import("org/allbinary/game/layer/special/TempNoMapMovementBehavior.zig").TempNoMapMovementBehavior;
const TempMovementBehaviorFactory = @import("org/allbinary/game/layer/special/TempMovementBehaviorFactory.zig").TempMovementBehaviorFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDGeographicMap = @import("org/allbinary/game/map/GDGeographicMap.zig").GDGeographicMap;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;
const GDLazyResources = @import("org/allbinary/game/gd/resource/GDLazyResources.zig").GDLazyResources;
const StaticTileLayerIntoPositionViewPosition = @import("org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.zig").StaticTileLayerIntoPositionViewPosition;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const DisplayChangeEvent = @import("org/allbinary/graphics/displayable/event/DisplayChangeEvent.zig").DisplayChangeEvent;
const DisplayChangeEventHandler = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.zig").DisplayChangeEventHandler;
const DisplayChangeEventListener = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventListener.zig").DisplayChangeEventListener;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LayerInterfaceFactory = @import("org/allbinary/layer/LayerInterfaceFactory.zig").LayerInterfaceFactory;
const LayerInterfaceVisitor = @import("org/allbinary/layer/LayerInterfaceVisitor.zig").LayerInterfaceVisitor;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const PlatformAssetManager = @import("org/allbinary/logic/system/PlatformAssetManager.zig").PlatformAssetManager;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const BasicGeographicMapUtil = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.zig").BasicGeographicMapUtil;
const BasicGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.zig").BasicGeographicMapCellPositionFactory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const GeographicMapInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapInterface.zig").GeographicMapInterface;
const TileSetToGeographicMapUtil = @import("org/allbinary/media/graphics/geography/map/platform/TileSetToGeographicMapUtil.zig").TileSetToGeographicMapUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TiledMapLoaderFromJSONFactory = @import("org/mapeditor/loader/TiledMapLoaderFromJSONFactory.zig").TiledMapLoaderFromJSONFactory;
const TileLayer = @import("org/mapeditor/core/TileLayer.zig").TileLayer;
const TileSet = @import("org/mapeditor/core/TileSet.zig").TileSet;
const TiledMap = @import("org/mapeditor/core/TiledMap.zig").TiledMap;
const GDJSONMapReader = @import("org/mapeditor/io/GDJSONMapReader.zig").GDJSONMapReader;
const TiledJSONUtil = @import("org/mapeditor/io/TiledJSONUtil.zig").TiledJSONUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder";
    pub const java_virtual = true;
    pub const java_interfaces = .{ LayerInterfaceVisitor };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    commonSeps: ?*CommonSeps = null,
    COLORS: []?*BasicColor = &amp;.{},
    gdResources: ?*GDResources = null,
    layerManager: ?*AllBinaryGameLayerManager = null,
    generatedWidth: i32 = 0,
    generatedHeight: i32 = 0,
    // Implements LayerInterfaceVisitor

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.COLORS = (allocator.dupe(?*BasicColor, &amp;[_]?*BasicColor{ Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*), Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").*) }) catch unreachable);
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        
        this.generatedWidth = 0;
        this.generatedHeight = 0;
    }
    

    pub fn create1(layerManager: ?*AllBinaryGameLayerManager) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(layerManager);
        return this;
    }

    pub fn jinit1(this: *Self, layerManager: ?*AllBinaryGameLayerManager) void {
        _ = &amp;this;
        this.initFields();
        this.layerManager = layerManager;
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        _ = &amp;self;
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = </xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>; _ = scaleLayout;
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text> }); _ = scaleTouchButtons;
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        const layerInterfaceFactory: ?*LayerInterfaceFactory = Inheritance.upcast(?*LayerInterfaceFactory, LayerInterfaceFactory.getInstance());
        _ = Inheritance.call(layerInterfaceFactory.?, "init", .{  });
        Inheritance.fieldPointer(TempMovementBehaviorFactory.getInstance().?, "movementBehavior").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(TempMovementBehaviorFactory.getInstance().?, "movementBehavior").*), TempNoMapMovementBehavior.getInstance());
        const artificialIntelligenceInterfaceFactoryInterfaceFactory: ?*ArtificialIntelligenceInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*ArtificialIntelligenceInterfaceFactoryInterfaceFactory, ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance());
        _ = Inheritance.call(artificialIntelligenceInterfaceFactoryInterfaceFactory.?, "clear", .{  });
    }
    

    // throws Exception
    pub fn build(self: *Self) void {
        _ = Inheritance.call(self, "init", .{  });
    }
    

    // throws Exception
    pub fn visit(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        _ = Inheritance.call(layerInterface.?, "setVisible", .{ true });
        _ = Inheritance.call(self.layerManager.?, "append", .{ layerInterface });
    }
};

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
