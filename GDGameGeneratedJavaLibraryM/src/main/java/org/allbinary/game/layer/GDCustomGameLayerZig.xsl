<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:variable name="count" select="count(//objectsGroups | //objects)"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const TiledLayer = @import("javax/microedition/lcdui/game/TiledLayer.zig").TiledLayer;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimationInterface = @import("org/allbinary/animation/IndexedAnimationInterface.zig").IndexedAnimationInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const TextInterface = @import("org/allbinary/animation/text/TextInterface.zig").TextInterface;
const Direction = @import("org/allbinary/direction/Direction.zig").Direction;
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GameTypeFactory = @import("org/allbinary/game/GameTypeFactory.zig").GameTypeFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const InputFeatureFactory = @import("org/allbinary/game/configuration/feature/InputFeatureFactory.zig").InputFeatureFactory;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupCommonFactory = @import("org/allbinary/game/identification/GroupCommonFactory.zig").GroupCommonFactory;
const GDSliderAnimationBehavior = @import("org/allbinary/game/layer/form/GDSliderAnimationBehavior.zig").GDSliderAnimationBehavior;
const GDTextInputAnimationBehavior = @import("org/allbinary/game/layer/form/GDTextInputAnimationBehavior.zig").GDTextInputAnimationBehavior;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const GameInputProcessorUtil = @import("org/allbinary/game/input/GameInputProcessorUtil.zig").GameInputProcessorUtil;
const GameKeyEventSourceInterface = @import("org/allbinary/game/input/GameKeyEventSourceInterface.zig").GameKeyEventSourceInterface;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GameKeyEventHandler = @import("org/allbinary/game/input/event/GameKeyEventHandler.zig").GameKeyEventHandler;
const Special1GameInputProcessor = @import("org/allbinary/game/layer/special/Special1GameInputProcessor.zig").Special1GameInputProcessor;
const Special2GameInputProcessor = @import("org/allbinary/game/layer/special/Special2GameInputProcessor.zig").Special2GameInputProcessor;
const SpecialFireGameInputProcessor = @import("org/allbinary/game/layer/special/SpecialFireGameInputProcessor.zig").SpecialFireGameInputProcessor;
const SpecialLeftGameInputProcessor = @import("org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.zig").SpecialLeftGameInputProcessor;
const SpecialRightGameInputProcessor = @import("org/allbinary/game/layer/special/SpecialRightGameInputProcessor.zig").SpecialRightGameInputProcessor;
const SpecialUpGameInputProcessor = @import("org/allbinary/game/layer/special/SpecialUpGameInputProcessor.zig").SpecialUpGameInputProcessor;
const TempMapMovementBehavior = @import("org/allbinary/game/layer/special/TempMapMovementBehavior.zig").TempMapMovementBehavior;
const TempMovementBehaviorFactory = @import("org/allbinary/game/layer/special/TempMovementBehaviorFactory.zig").TempMovementBehaviorFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const BasicAccelerationProperties = @import("org/allbinary/game/physics/acceleration/BasicAccelerationProperties.zig").BasicAccelerationProperties;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const StaticTileLayerIntoPositionViewPosition = @import("org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.zig").StaticTileLayerIntoPositionViewPosition;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const BasicGeographicMapUtil = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.zig").BasicGeographicMapUtil;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const GeographicMapEventHandler = @import("org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.zig").GeographicMapEventHandler;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const GD0LayoutUtil = @import("org/allbinary/game/canvas/GD0LayoutUtil.zig").GD0LayoutUtil;
const GD1LayoutUtil = @import("org/allbinary/game/canvas/GD1LayoutUtil.zig").GD1LayoutUtil;
const org_allbinary_game_behavior_topview_TopViewCharacterInterface = @import("org/allbinary/game/behavior/topview/TopViewCharacterInterface.zig").TopViewCharacterInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDCustomGameLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDCustomGameLayer";
    pub const java_numeric_methods = .{ .{ "handleLayout0", "handleLayout0" }, .{ "handleLayout1", "handleLayout1" }, };
    base: GDGameLayer = undefined,
    basicGeographicMapUtil: ?*BasicGeographicMapUtil = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    groupCommonFactory: ?*GroupCommonFactory = null,
    scale: f32 = 0.0,
    // Implements TopViewCharacterInterface

    fn initFields(this: *Self) void {
        this.basicGeographicMapUtil = Inheritance.upcast(?*BasicGeographicMapUtil, BasicGeographicMapUtil.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.groupCommonFactory = Inheritance.upcast(?*GroupCommonFactory, GroupCommonFactory.getInstance());
        this.scale = 0.0;
    }
    

    pub fn create15(layoutIndex: i32, primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, resetAnimationBehavior: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit15(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior);
        return this;
    }

    pub fn jinit15(this: *Self, layoutIndex: i32, primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, resetAnimationBehavior: bool) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create16", .{ primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, Inheritance.callStatic(VelocityProperties, "create2", .{ 9600, 9600 }), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior });
        this.initFields();
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        var isThreed: bool = false;
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* })) {
            isThreed = true;
        }
        if (layoutIndex == 0) {
            _ = Inheritance.call(this, "handleLayout0", .{  });
            this.scale = Inheritance.call(GDConfig.getInstance().?, "getScaleThreed", .{ GD0LayoutUtil.getInstance().?.scale });
        }
        if (layoutIndex == 1) {
            _ = Inheritance.call(this, "handleLayout1", .{  });
            this.scale = Inheritance.call(GDConfig.getInstance().?, "getScaleThreed", .{ GD1LayoutUtil.getInstance().?.scale });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn onMeasure(self: *Self) void {
        const textInterface: ?*TextInterface = Inheritance.upcast(?*TextInterface, (Inheritance.cast(?*TextInterface, Inheritance.fieldPointer(self, "initIndexedAnimationInterfaceArrayP").*[@intCast(0)])));
        Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gdObject").*.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(textInterface.?, "getWidth", .{  })), self.scale)));
        Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gdObject").*.?, "height").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gdObject").*.?, "height").*), Inheritance.call(textInterface.?, "getFontHeight", .{  }));
        _ = Inheritance.call(self, "setWidth", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gdObject").*.?, "width").* });
        _ = Inheritance.call(self, "setHeight", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gdObject").*.?, "height").* });
    }
    

    pub fn upp(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn leftp(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn rightp(self: *Self) void {
        _ = &amp;self;
    }
    

    // throws Exception
    pub fn reset(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn terrainMove(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, dx: i32, dy: i32) void {
        _ = geographicMapInterfaceArray;
        _ = geographicMapCellTypeArray;
        _ = dx;
        _ = dy;
        _ = &amp;self;
    }
    

    // throws Exception
    pub fn terrainEvent(self: *Self, dx: i32, dy: i32, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = dx;
        _ = dy;
        _ = geographicMapInterfaceArray;
        _ = geographicMapCellTypeArray;
        _ = geographicMapCellPosition;
        _ = &amp;self;
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        _ = Inheritance.call((Inheritance.cast(?*GDSliderAnimationBehavior, Inheritance.call(Inheritance.call(self, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }))).?, "setValue", .{ value });
    }
    

    pub fn Value(self: *Self) i32 {
        return Inheritance.call((Inheritance.cast(?*GDSliderAnimationBehavior, Inheritance.call(Inheritance.call(self, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }))).?, "Value", .{  });
    }
    

    pub fn handleLayout0(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn handleLayout1(self: *Self) void {
        _ = &amp;self;
    }
};</xsl:text></xsl:template>
</xsl:stylesheet>
