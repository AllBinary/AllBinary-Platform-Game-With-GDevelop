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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDGameStaticInitializerFactory = @import("org/allbinary/game/init/GDGameStaticInitializerFactory.zig").GDGameStaticInitializerFactory;
const GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = @import("org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.zig").GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
const AccelerometerSensorFactory = @import("org/allbinary/input/accelerometer/AccelerometerSensorFactory.zig").AccelerometerSensorFactory;
const AllBinaryOrientationSensor = @import("org/allbinary/input/gyro/AllBinaryOrientationSensor.zig").AllBinaryOrientationSensor;
const GyroSensorFactory = @import("org/allbinary/input/gyro/GyroSensorFactory.zig").GyroSensorFactory;
const GDGameSoundsFactory = @import("org/allbinary/media/audio/GDGameSoundsFactory.zig").GDGameSoundsFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = @import("org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.zig").OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GameTypeFactory = @import("org/allbinary/game/GameTypeFactory.zig").GameTypeFactory;
const IntermissionFactory = @import("org/allbinary/game/IntermissionFactory.zig").IntermissionFactory;
const FullScreenUtil = @import("org/allbinary/canvas/FullScreenUtil.zig").FullScreenUtil;
const DebugFactory = @import("org/allbinary/debug/DebugFactory.zig").DebugFactory;
const NoDebug = @import("org/allbinary/debug/NoDebug.zig").NoDebug;
const GDGameCommandFactory = @import("org/allbinary/game/GDGameCommandFactory.zig").GDGameCommandFactory;
const OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = @import("org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.zig").OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
const GameSpeed = @import("org/allbinary/game/configuration/GameSpeed.zig").GameSpeed;
const ChangedGameFeatureListener = @import("org/allbinary/game/configuration/event/ChangedGameFeatureListener.zig").ChangedGameFeatureListener;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GameFeature = @import("org/allbinary/game/configuration/feature/GameFeature.zig").GameFeature;
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const CombatGameCanvas = @import("org/allbinary/game/combat/canvas/CombatGameCanvas.zig").CombatGameCanvas;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const BaseMenuBehavior = @import("org/allbinary/game/displayable/canvas/BaseMenuBehavior.zig").BaseMenuBehavior;
const GamePerformanceInitUpdatePaintable = @import("org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.zig").GamePerformanceInitUpdatePaintable;
const StartIntermissionPaintable = @import("org/allbinary/game/displayable/canvas/StartIntermissionPaintable.zig").StartIntermissionPaintable;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const DownKeyEventHandler = @import("org/allbinary/game/input/event/DownKeyEventHandler.zig").DownKeyEventHandler;
const UpKeyEventHandler = @import("org/allbinary/game/input/event/UpKeyEventHandler.zig").UpKeyEventHandler;
const OptimizedGameInputLayerProcessorForCollidableLayer = @import("org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.zig").OptimizedGameInputLayerProcessorForCollidableLayer;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const PaintableLayerComposite = @import("org/allbinary/game/layer/PaintableLayerComposite.zig").PaintableLayerComposite;
const PlayerGameInputGameLayer = @import("org/allbinary/game/layer/PlayerGameInputGameLayer.zig").PlayerGameInputGameLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDGeographicMap = @import("org/allbinary/game/map/GDGeographicMap.zig").GDGeographicMap;
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;
const GDLazyResources = @import("org/allbinary/game/gd/resource/GDLazyResources.zig").GDLazyResources;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const NoHighScoresFactory = @import("org/allbinary/game/score/NoHighScoresFactory.zig").NoHighScoresFactory;
const GameState = @import("org/allbinary/game/state/GameState.zig").GameState;
const OptimizedTickableLayerProcessor = @import("org/allbinary/game/tick/OptimizedTickableLayerProcessor.zig").OptimizedTickableLayerProcessor;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const MusicManagerFactory = @import("org/allbinary/media/audio/music/MusicManagerFactory.zig").MusicManagerFactory;
const GameNotificationEventHandler = @import("org/allbinary/game/layer/hud/event/GameNotificationEventHandler.zig").GameNotificationEventHandler;
const CurrentDisplayableFactory = @import("org/allbinary/graphics/opengles/CurrentDisplayableFactory.zig").CurrentDisplayableFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const InitUpdatePaintable = @import("org/allbinary/graphics/paint/InitUpdatePaintable.zig").InitUpdatePaintable;
const NullInitUpdatePaintable = @import("org/allbinary/graphics/paint/NullInitUpdatePaintable.zig").NullInitUpdatePaintable;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const PaintableInterface = @import("org/allbinary/graphics/paint/PaintableInterface.zig").PaintableInterface;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const LayerManagerEventHandler = @import("org/allbinary/layer/event/LayerManagerEventHandler.zig").LayerManagerEventHandler;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const AllBinaryVibration = @import("org/allbinary/media/AllBinaryVibration.zig").AllBinaryVibration;
const AllBinaryMediaManager = @import("org/allbinary/media/audio/AllBinaryMediaManager.zig").AllBinaryMediaManager;
const GameProcessor = @import("org/allbinary/game/displayable/canvas/GameProcessor.zig").GameProcessor;
const InitGameProcessor = @import("org/allbinary/game/displayable/canvas/InitGameProcessor.zig").InitGameProcessor;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory = @import("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.zig").GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory;
const PlayerQueue = @import("org/allbinary/media/audio/PlayerQueue.zig").PlayerQueue;
const PrimaryPlayerQueueFactory = @import("org/allbinary/media/audio/PrimaryPlayerQueueFactory.zig").PrimaryPlayerQueueFactory;
const SecondaryPlayerQueueFactory = @import("org/allbinary/media/audio/SecondaryPlayerQueueFactory.zig").SecondaryPlayerQueueFactory;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const MusicManager = @import("org/allbinary/media/audio/music/MusicManager.zig").MusicManager;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const BasicGeographicMapUtil = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.zig").BasicGeographicMapUtil;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const GDGameInputProcessor = CombatGameCanvas.GDGameInputProcessor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas";
    pub const java_numeric_methods = .{ .{ "end2", "end2" }, };
    base: CombatGameCanvas = undefined,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    imageCache: ?*ImageCache = null,
    GD_LAYOUT_COLOR: ?*String = null,
    WAIT: i32 = 0,
    portion: i32 = 0,
    gdResources: ?*GDResources = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    stringBuilder: ?*StringMaker = null,
    specialAnimation: ?*SpecialAnimation = null,
    tileLayerPaintable: ?*PaintableInterface = null,
    gdGameInputProcessor: ?*GDGameInputProcessor = null,
    downKeyEventHandler: ?*DownKeyEventHandler = null,
    upKeyEventHandler: ?*UpKeyEventHandler = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    musicManager: ?*MusicManager = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    initGameProcessor: ?*InitGameProcessor = null,
    gamePerformanceInitUpdatePaintable: ?*InitUpdatePaintable = null,
    gyroOrientationSensor: ?*AllBinaryOrientationSensor = null,
    accelerometerOrientationSensor: ?*AllBinaryOrientationSensor = null,
    playerTimeDelayHelper: ?*TimeDelayHelper = null,
    primaryPlayerQueue: ?*PlayerQueue = null,
    secondaryPlayerQueue: ?*PlayerQueue = null,
    features: ?*Features = null,
    soundGameFeature: ?*GameFeature = null,

    fn initFields(this: *Self) void {
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.imageCache = Inheritance.upcast(?*ImageCache, ImageCacheFactory.getInstance());
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        this.GD_LAYOUT_COLOR = String.literal("GDLayout1Color");
        this.WAIT = Inheritance.call(GameSpeed.getInstance().?, "getDelay", .{  });
        this.portion = 4;
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.stringBuilder = StringMaker.create();
        this.specialAnimation = Inheritance.upcast(?*SpecialAnimation, SpecialAnimation.getInstance());
        this.tileLayerPaintable = Inheritance.upcast(?*PaintableInterface, NullPaintable.getInstance());
        this.gdGameInputProcessor = GDGameInputProcessor.create();
        this.downKeyEventHandler = Inheritance.upcast(?*DownKeyEventHandler, DownKeyEventHandler.getInstance());
        this.upKeyEventHandler = Inheritance.upcast(?*UpKeyEventHandler, UpKeyEventHandler.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        
        
        this.initGameProcessor = Inheritance.callStatic(InitGameProcessor, "create1", .{ this });
        this.gamePerformanceInitUpdatePaintable = Inheritance.upcast(?*InitUpdatePaintable, GamePerformanceInitUpdatePaintable.create());
        this.gyroOrientationSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, GyroSensorFactory.getInstance());
        this.accelerometerOrientationSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, AccelerometerSensorFactory.getInstance());
        this.playerTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 2000 });
        this.primaryPlayerQueue = Inheritance.upcast(?*PlayerQueue, PrimaryPlayerQueueFactory.getInstance());
        this.secondaryPlayerQueue = Inheritance.upcast(?*PlayerQueue, SecondaryPlayerQueueFactory.getInstance());
        this.features = Inheritance.upcast(?*Features, Features.getInstance());
        this.soundGameFeature = Inheritance.upcast(?*GameFeature, Inheritance.fieldPointer(GameFeatureFactory.getInstance().?, "SOUND").*);
    }
    

    pub fn create3(abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(abeClientInformation, commandListener, allBinaryGameLayerManager);
        return this;
    }

    pub fn jinit3(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create5", .{ commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.create(), false });
        this.initFields();
        Inheritance.fieldPointer(this.gdResources.?, "currentLayoutRequiredTotal").* = 0;
        this.abeClientInformation = abeClientInformation;
        this.musicManager = Inheritance.upcast(@TypeOf(this.musicManager), Inheritance.callStatic(MusicManagerFactory, "createMusicManager", .{ Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().?, "soundList").* }));
        _ = Inheritance.call(this, "cleanupGame", .{  });
        _ = Inheritance.call(LayerManagerEventHandler.getInstance().?, "addListener", .{ GroupLayerManagerListener.getInstance() });
        const backgroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 99, 99, 99 }) }));
        const foregroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "red").*), Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "green").*), Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "blue").*) }) }));
        _ = Inheritance.call(Inheritance.fieldPointer(this, "gameLayerManager").*.?, "setBackgroundBasicColor", .{ backgroundBasicColor });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "gameLayerManager").*.?, "setForegroundBasicColor", .{ foregroundBasicColor });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInGameMenuBehavior(self: *Self) ?*BaseMenuBehavior {
        _ = &amp;self;
        return Inheritance.upcast(?*BaseMenuBehavior, BaseMenuBehavior.getInstance());
    }
    

    pub fn setProcessGameProcessorInit(self: *Self) void {
        if (Inheritance.call(ProgressCanvasFactory.getInstance().?, "isInGame", .{  })) {
            _ = Inheritance.call(self, "setProcessGameProcessor", .{ Inheritance.callStatic(GameProcessor, "create1", .{ self }) });
            if (Object.same(Inheritance.call(self, "getMainStateProcessor", .{  }), self.initGameProcessor)) {
                if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").*)) {
                    _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
                }
            }
        } else {
            _ = Inheritance.call(self, "setProcessGameProcessor", .{ self.initGameProcessor });
        }
    }
    

    pub fn setPlayingGameState(self: *Self) void {
        _ = Inheritance.call(self, "setWait", .{ self.WAIT });
        _ = Inheritance.call(self, "setGameSpecificPaintableP", .{ Inheritance.upcast(?*Paintable, Anonymous1.create(self)) });
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "open", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "open", .{  });
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "close", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "close", .{  });
    }
    

    pub fn initSpecialPaint(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "initSpecialPaint", .{  });
        Inheritance.fieldPointer(GameNotificationEventHandler.getInstance().?, "enabled").* = false;
        _ = Inheritance.call(self, "setStartIntermissionPaintable", .{ NullInitUpdatePaintable.getInstance() });
    }
    

    // throws Exception
    pub fn mediaInit(self: *Self) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("mediaInit") });
        _ = Inheritance.callStatic(AllBinaryMediaManager, "init", .{ GDGameSoundsFactory.getInstance() });
    }
    

    // throws Exception
    pub fn updateTouch(self: *Self) void {
        const gameInfo: ?*GameInfo = Inheritance.upcast(?*GameInfo, Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  })); _ = gameInfo;
    }
    

    // throws Exception
    pub fn initConfigurable(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
            if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChanged", .{  })) {
                _ = Inheritance.callSuper(&amp;self.base, "initConfigurable", .{ abeClientInformation });
                _ = AllBinaryVibration.init();
                _ = Inheritance.callSuper(&amp;self.base, "initConfigurablePortion", .{ self.portion });
                _ = Inheritance.call(ChangedGameFeatureListener.getInstance().?, "setChanged", .{ false });
                if (!Inheritance.call(self, "isRunning", .{  })) {
                    return;
                }
            } else {
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ 4, String.literal("Skipping Configurable") });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("initConfigurable"), e });
    }
    

    // throws Exception
    pub fn threadInit(self: *Self) void {
        { // try
            const portion: i32 = 60; _ = portion;
            _ = Inheritance.callSuper(&amp;self.base, "initApp", .{ self.abeClientInformation });
            if (!Inheritance.call(self, "isRunning", .{  })) {
                return;
            }
            if (!Inheritance.call(self, "isInitialized", .{  })) {
                if (!Inheritance.call(self, "isRunning", .{  })) {
                    return;
                }
                const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Main Processors") });
                _ = Inheritance.call(self, "setWait", .{ self.WAIT });
                _ = Inheritance.call(self, "loadState", .{  });
                const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
                const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
                const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, GameFeatureFactory.getInstance());
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "ARTIFICIAL_INTELLEGENCE_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.create() });
                }
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "GAME_INPUT_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedGameInputLayerProcessorForCollidableLayer.create() });
                }
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "TICKABLE_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedTickableLayerProcessor.create() });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "setLayerProcessorList", .{ list });
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Initializing Game") });
            }
            _ = Inheritance.call(self, "addPlayerGameInput", .{ Inheritance.call(self.gdGameInputProcessor.?, "getPlayerGameInput", .{  }) });
            _ = Inheritance.call(self, "buildGame", .{ false });
            _ = Inheritance.call(FullScreenUtil.getInstance().?, "initOnRun", .{ self, Inheritance.call(self, "getCustomCommandListener", .{  }) });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("_init"), e });
    }
    

    // throws Exception
    pub fn buildGame(self: *Self, isProgress: bool) void {
        self.specialAnimation = Inheritance.upcast(@TypeOf(self.specialAnimation), Inheritance.callStatic(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation, "getInstance", .{ self, Inheritance.fieldPointer(self, "gameLayerManager").* }));
        _ = Inheritance.call(self, "setPlayingGameState", .{  });
        _ = Inheritance.call(self, "loadResources", .{ Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }).?, "getCurrentLevel", .{  }) });
        const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
        var portion: i32 = 30;
        if (isProgress and Inheritance.call(self, "isMainCanvas", .{  })) {
            _ = Inheritance.call(progressCanvas.?, "start", .{  });
            _ = Inheritance.call(Inheritance.call(self, "getCustomCommandListener", .{  }).?, "commandAction", .{ Inheritance.fieldPointer(MyCommandsFactory.getInstance().?, "SET_DISPLAYABLE").*, progressCanvas });
            portion = 4;
        }
        _ = Inheritance.call(PrimaryPlayerQueueFactory.getInstance().?, "clear", .{  });
        _ = Inheritance.call(SecondaryPlayerQueueFactory.getInstance().?, "clear", .{  });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Building Game Level") });
        const layerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.call(self, "getLayerManager", .{  }));
        _ = Inheritance.callStatic(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, "create1", .{ layerManager }).build();
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Set Background") });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Ending Custom Build") });
        if (!Object.same(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }).?, "getGameType", .{  }), Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "BOT").*)) {
        }
        _ = Inheritance.callSuper(&amp;self.base, "buildGame", .{ self.portion });
        _ = Inheritance.call(Inheritance.call(self, "getStartIntermissionInterface", .{  }).?, "setEnabled", .{ true });
        _ = Inheritance.call(Inheritance.call(self, "getEndLevelIntermissionInterface", .{  }).?, "setEnabled", .{ false });
        _ = Inheritance.call(self, "setGameState", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").* });
    }
    

    // throws Exception
    pub fn setGameState(self: *Self, gameState: ?*GameState) void {
        _ = Inheritance.callSuper(&amp;self.base, "setGameState", .{ gameState });
        const intermissionFactory: ?*IntermissionFactory = Inheritance.upcast(?*IntermissionFactory, IntermissionFactory.getInstance());
        if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").*)) {
            _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
        } else if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "WAIT_LEVEL_INTERMISSION_GAME_STATE").*) or Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE").*) or Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE").*)) {
        } else {
            _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
        }
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self, "clear", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "basicSetColorUtil").*.?, "setBasicColorP", .{ graphics, Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getForegroundBasicColor", .{  }) });
        _ = Inheritance.call(self.tileLayerPaintable.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "paint", .{ graphics, 0, 0 });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "nonBotPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameSpecificPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "touchPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "screenCapture").*.?, "saveFrame", .{  });
        _ = Inheritance.call(Inheritance.call(self, "getTouchPaintableP", .{  }).?, "paint", .{ graphics });
    }
    

    // throws Exception
    pub fn processGame(self: *Self) void {
        if (Inheritance.call(self.playerTimeDelayHelper.?, "isTimeTNT", .{  })) {
            if (Inheritance.call(self.features.?, "isFeature", .{ self.soundGameFeature })) {
            }
        }
        _ = Inheritance.callSuper(&amp;self.base, "processGame", .{  });
        _ = Inheritance.call(self.gamePerformanceInitUpdatePaintable.?, "update", .{  });
    }
    

    // throws Exception
    pub fn processPlayingGame(self: *Self) void {
        _ = Inheritance.call(self.gdNodeStatsFactory.?, "reset", .{  });
        _ = Inheritance.call(self.musicManager.?, "process", .{  });
        _ = Inheritance.call(self.gdGameInputProcessor.?, "process", .{ Inheritance.fieldPointer(self, "gameLayerManager").*, self.specialAnimation });
        _ = Inheritance.callSuper(&amp;self.base, "processPlayingGame", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "process", .{  });
        _ = Inheritance.call(self.gdNodeStatsFactory.?, "log", .{ self.stringBuilder, self });
    }
    

    pub fn nextSong(self: *Self, nextSongSound: ?*Sound, leftVolume: i32, rightVolume: i32) void {
        _ = Inheritance.call(self.musicManager.?, "nextSong", .{ nextSongSound, leftVolume, rightVolume });
    }
    

    // throws Exception
    pub fn endGameThread(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "endGameThread", .{  });
        _ = Inheritance.call(self.musicManager.?, "stop", .{  });
    }
    

    pub fn addCommands(self: *Self) void {
        const gdGameCommandFactory: ?*GDGameCommandFactory = Inheritance.upcast(?*GDGameCommandFactory, GDGameCommandFactory.getInstance()); _ = gdGameCommandFactory;
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        const myCommandsFactory: ?*MyCommandsFactory = Inheritance.upcast(?*MyCommandsFactory, MyCommandsFactory.getInstance());
        if (!Object.same(DebugFactory.getInstance(), NoDebug.getInstance())) {
            _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "START_TRACE").* });
        }
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "RESTART_COMMAND").* });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(myCommandsFactory.?, "PAUSE_COMMAND").* });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "QUIT_COMMAND").* });
    }
    

    // throws Exception
    pub fn handleRawKey(self: *Self, keyCode: i32, deviceId: i32, repeated: bool) void {
        _ = keyCode;
        _ = deviceId;
        _ = repeated;
        _ = &amp;self;
    }
    

    pub fn addKeyInputListener(self: *Self, playerGameInput: ?*PlayerGameInput) void {
        _ = Inheritance.callSuper(&amp;self.base, "addKeyInputListener", .{ playerGameInput });
        _ = Inheritance.call(Inheritance.call(self.downKeyEventHandler.?, "getInstanceForPlayer", .{ Inheritance.call(playerGameInput.?, "getPlayerInputId", .{  }) }).?, "addListenerSingleThreaded", .{ playerGameInput });
        _ = Inheritance.call(Inheritance.call(self.upKeyEventHandler.?, "getInstanceForPlayer", .{ Inheritance.call(playerGameInput.?, "getPlayerInputId", .{  }) }).?, "addListenerSingleThreaded", .{ playerGameInput });
    }
    

    pub fn removeAllGameKeyInputListenersOnBuild(self: *Self) void {
        _ = &amp;self;
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        this.GD_LAYOUT_COLOR = String.literal("GDLayout2Color");
        this.WAIT = Inheritance.call(GameSpeed.getInstance().?, "getDelay", .{  });
        this.portion = 4;
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.stringBuilder = StringMaker.create();
        this.specialAnimation = Inheritance.upcast(?*SpecialAnimation, SpecialAnimation.getInstance());
        this.tileLayerPaintable = Inheritance.upcast(?*PaintableInterface, NullPaintable.getInstance());
        this.gdGameInputProcessor = GDGameInputProcessor.create();
        this.downKeyEventHandler = Inheritance.upcast(?*DownKeyEventHandler, DownKeyEventHandler.getInstance());
        this.upKeyEventHandler = Inheritance.upcast(?*UpKeyEventHandler, UpKeyEventHandler.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        
        
        this.initGameProcessor = Inheritance.callStatic(InitGameProcessor, "create1", .{ this });
        this.gamePerformanceInitUpdatePaintable = Inheritance.upcast(?*InitUpdatePaintable, GamePerformanceInitUpdatePaintable.create());
        this.gyroOrientationSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, GyroSensorFactory.getInstance());
        this.accelerometerOrientationSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, AccelerometerSensorFactory.getInstance());
        this.playerTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 2000 });
        this.primaryPlayerQueue = Inheritance.upcast(?*PlayerQueue, PrimaryPlayerQueueFactory.getInstance());
        this.secondaryPlayerQueue = Inheritance.upcast(?*PlayerQueue, SecondaryPlayerQueueFactory.getInstance());
        this.features = Inheritance.upcast(?*Features, Features.getInstance());
        this.soundGameFeature = Inheritance.upcast(?*GameFeature, Inheritance.fieldPointer(GameFeatureFactory.getInstance().?, "SOUND").*);
    }
    

    pub fn create3(abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(abeClientInformation, commandListener, allBinaryGameLayerManager);
        return this;
    }

    pub fn jinit3(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create5", .{ commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.create(), false });
        this.initFields();
        _ = Inheritance.call(this.imageCache.?, "initProgress", .{  });
        const resourceStringArray: []?*String = Inheritance.fieldPointer(this.gdResources.?, "resourceStringArray").*;
        Inheritance.fieldPointer(this.gdResources.?, "currentLayoutRequiredTotal").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gdResources.?, "currentLayoutRequiredTotal").*), @as(i32, @intCast(resourceStringArray.len)));
        this.abeClientInformation = abeClientInformation;
        this.musicManager = Inheritance.upcast(@TypeOf(this.musicManager), Inheritance.callStatic(MusicManagerFactory, "createMusicManager", .{ Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().?, "soundList").* }));
        _ = Inheritance.call(this, "cleanupGame", .{  });
        _ = Inheritance.call(LayerManagerEventHandler.getInstance().?, "addListener", .{ GroupLayerManagerListener.getInstance() });
        const backgroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 209, 209, 209 }) }));
        const foregroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "red").*), Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "green").*), Inheritance.arithmetic(.subtract, 255, Inheritance.fieldPointer(backgroundBasicColor.?, "blue").*) }) }));
        _ = Inheritance.call(Inheritance.fieldPointer(this, "gameLayerManager").*.?, "setBackgroundBasicColor", .{ backgroundBasicColor });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "gameLayerManager").*.?, "setForegroundBasicColor", .{ foregroundBasicColor });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInGameMenuBehavior(self: *Self) ?*BaseMenuBehavior {
        _ = &amp;self;
        return Inheritance.upcast(?*BaseMenuBehavior, BaseMenuBehavior.getInstance());
    }
    

    pub fn setProcessGameProcessorInit(self: *Self) void {
        if (Inheritance.call(ProgressCanvasFactory.getInstance().?, "isInGame", .{  })) {
            _ = Inheritance.call(self, "setProcessGameProcessor", .{ Inheritance.callStatic(GameProcessor, "create1", .{ self }) });
            if (Object.same(Inheritance.call(self, "getMainStateProcessor", .{  }), self.initGameProcessor)) {
                if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").*)) {
                    _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
                }
            }
        } else {
            _ = Inheritance.call(self, "setProcessGameProcessor", .{ self.initGameProcessor });
        }
    }
    

    pub fn setPlayingGameState(self: *Self) void {
        _ = Inheritance.call(self, "setWait", .{ self.WAIT });
        _ = Inheritance.call(self, "setGameSpecificPaintableP", .{ Inheritance.upcast(?*Paintable, Anonymous1.create(self)) });
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "open", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "open", .{  });
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "close", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "close", .{  });
    }
    

    pub fn initSpecialPaint(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "initSpecialPaint", .{  });
        Inheritance.fieldPointer(GameNotificationEventHandler.getInstance().?, "enabled").* = false;
        _ = Inheritance.call(self, "setStartIntermissionPaintable", .{ NullInitUpdatePaintable.getInstance() });
    }
    

    // throws Exception
    pub fn mediaInit(self: *Self) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("mediaInit") });
        _ = Inheritance.callStatic(AllBinaryMediaManager, "init", .{ GDGameSoundsFactory.getInstance() });
    }
    

    // throws Exception
    pub fn updateTouch(self: *Self) void {
        const gameInfo: ?*GameInfo = Inheritance.upcast(?*GameInfo, Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  })); _ = gameInfo;
    }
    

    // throws Exception
    pub fn initConfigurable(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
            if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChanged", .{  })) {
                _ = Inheritance.callSuper(&amp;self.base, "initConfigurable", .{ abeClientInformation });
                _ = AllBinaryVibration.init();
                _ = Inheritance.callSuper(&amp;self.base, "initConfigurablePortion", .{ self.portion });
                _ = Inheritance.call(ChangedGameFeatureListener.getInstance().?, "setChanged", .{ false });
                if (!Inheritance.call(self, "isRunning", .{  })) {
                    return;
                }
            } else {
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ 4, String.literal("Skipping Configurable") });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("initConfigurable"), e });
    }
    

    // throws Exception
    pub fn threadInit(self: *Self) void {
        { // try
            const portion: i32 = 60; _ = portion;
            _ = Inheritance.callSuper(&amp;self.base, "initApp", .{ self.abeClientInformation });
            if (!Inheritance.call(self, "isRunning", .{  })) {
                return;
            }
            if (!Inheritance.call(self, "isInitialized", .{  })) {
                if (!Inheritance.call(self, "isRunning", .{  })) {
                    return;
                }
                const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Main Processors") });
                _ = Inheritance.call(self, "setWait", .{ self.WAIT });
                _ = Inheritance.call(self, "loadState", .{  });
                const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
                const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
                const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, GameFeatureFactory.getInstance());
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "ARTIFICIAL_INTELLEGENCE_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.create() });
                }
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "GAME_INPUT_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedGameInputLayerProcessorForCollidableLayer.create() });
                }
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "TICKABLE_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedTickableLayerProcessor.create() });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "setLayerProcessorList", .{ list });
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Initializing Game") });
            }
            _ = Inheritance.call(self, "addPlayerGameInput", .{ Inheritance.call(self.gdGameInputProcessor.?, "getPlayerGameInput", .{  }) });
            _ = Inheritance.call(self, "buildGame", .{ false });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("_init"), e });
    }
    

    // throws Exception
    pub fn buildGame(self: *Self, isProgress: bool) void {
        self.specialAnimation = Inheritance.upcast(@TypeOf(self.specialAnimation), Inheritance.callStatic(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation, "getInstance", .{ self, Inheritance.fieldPointer(self, "gameLayerManager").* }));
        _ = Inheritance.call(self, "setPlayingGameState", .{  });
        _ = Inheritance.call(self, "loadResources", .{ Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }).?, "getCurrentLevel", .{  }) });
        const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
        var portion: i32 = 30;
        if (isProgress and Inheritance.call(self, "isMainCanvas", .{  })) {
            _ = Inheritance.call(progressCanvas.?, "start", .{  });
            _ = Inheritance.call(Inheritance.call(self, "getCustomCommandListener", .{  }).?, "commandAction", .{ Inheritance.fieldPointer(MyCommandsFactory.getInstance().?, "SET_DISPLAYABLE").*, progressCanvas });
            portion = 4;
        }
        _ = Inheritance.call(PrimaryPlayerQueueFactory.getInstance().?, "clear", .{  });
        _ = Inheritance.call(SecondaryPlayerQueueFactory.getInstance().?, "clear", .{  });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Building Game Level") });
        const layerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.call(self, "getLayerManager", .{  }));
        _ = Inheritance.callStatic(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, "create1", .{ layerManager }).build();
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Set Background") });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Ending Custom Build") });
        if (!Object.same(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }).?, "getGameType", .{  }), Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "BOT").*)) {
        }
        _ = Inheritance.callSuper(&amp;self.base, "buildGame", .{ self.portion });
        _ = Inheritance.call(Inheritance.call(self, "getStartIntermissionInterface", .{  }).?, "setEnabled", .{ true });
        _ = Inheritance.call(Inheritance.call(self, "getEndLevelIntermissionInterface", .{  }).?, "setEnabled", .{ false });
        _ = Inheritance.call(self, "setGameState", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").* });
    }
    

    // throws Exception
    pub fn setGameState(self: *Self, gameState: ?*GameState) void {
        _ = Inheritance.callSuper(&amp;self.base, "setGameState", .{ gameState });
        const intermissionFactory: ?*IntermissionFactory = Inheritance.upcast(?*IntermissionFactory, IntermissionFactory.getInstance());
        if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").*)) {
            _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
        } else if (Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "WAIT_LEVEL_INTERMISSION_GAME_STATE").*) or Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE").*) or Object.same(Inheritance.call(self, "getGameState", .{  }), Inheritance.fieldPointer(intermissionFactory.?, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE").*)) {
        } else {
            _ = Inheritance.call(self, "setMainStateProcessor", .{ Inheritance.call(self, "getProcessGameProcessor", .{  }) });
        }
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self, "clear", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "basicSetColorUtil").*.?, "setBasicColorP", .{ graphics, Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getForegroundBasicColor", .{  }) });
        _ = Inheritance.call(self.tileLayerPaintable.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "paint", .{ graphics, 0, 0 });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "nonBotPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameSpecificPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "touchPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "screenCapture").*.?, "saveFrame", .{  });
        _ = Inheritance.call(Inheritance.call(self, "getTouchPaintableP", .{  }).?, "paint", .{ graphics });
    }
    

    // throws Exception
    pub fn processGame(self: *Self) void {
        if (Inheritance.call(self.playerTimeDelayHelper.?, "isTimeTNT", .{  })) {
            if (Inheritance.call(self.features.?, "isFeature", .{ self.soundGameFeature })) {
            }
        }
        _ = Inheritance.callSuper(&amp;self.base, "processGame", .{  });
        _ = Inheritance.call(self.gamePerformanceInitUpdatePaintable.?, "update", .{  });
    }
    

    // throws Exception
    pub fn processPlayingGame(self: *Self) void {
        _ = Inheritance.call(self.gdNodeStatsFactory.?, "reset", .{  });
        _ = Inheritance.call(self.musicManager.?, "process", .{  });
        _ = Inheritance.call(self.gdGameInputProcessor.?, "process", .{ Inheritance.fieldPointer(self, "gameLayerManager").*, self.specialAnimation });
        _ = Inheritance.callSuper(&amp;self.base, "processPlayingGame", .{  });
        _ = Inheritance.call(self.specialAnimation.?, "process", .{  });
        _ = Inheritance.call(self.gdNodeStatsFactory.?, "log", .{ self.stringBuilder, self });
    }
    

    pub fn nextSong(self: *Self, nextSongSound: ?*Sound, leftVolume: i32, rightVolume: i32) void {
        _ = Inheritance.call(self.musicManager.?, "nextSong", .{ nextSongSound, leftVolume, rightVolume });
    }
    

    // throws Exception
    pub fn endGameThread(self: *Self) void {
        _ = Inheritance.callSuper(&amp;self.base, "endGameThread", .{  });
        _ = Inheritance.call(self.musicManager.?, "stop", .{  });
    }
    

    pub fn addCommands(self: *Self) void {
        const gdGameCommandFactory: ?*GDGameCommandFactory = Inheritance.upcast(?*GDGameCommandFactory, GDGameCommandFactory.getInstance()); _ = gdGameCommandFactory;
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        const myCommandsFactory: ?*MyCommandsFactory = Inheritance.upcast(?*MyCommandsFactory, MyCommandsFactory.getInstance());
        if (!Object.same(DebugFactory.getInstance(), NoDebug.getInstance())) {
            _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "START_TRACE").* });
        }
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "RESTART_COMMAND").* });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(myCommandsFactory.?, "PAUSE_COMMAND").* });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "QUIT_COMMAND").* });
    }
    

    // throws Exception
    pub fn handleRawKey(self: *Self, keyCode: i32, deviceId: i32, repeated: bool) void {
        _ = keyCode;
        _ = deviceId;
        _ = repeated;
        _ = &amp;self;
    }
    

    pub fn addKeyInputListener(self: *Self, playerGameInput: ?*PlayerGameInput) void {
        _ = Inheritance.callSuper(&amp;self.base, "addKeyInputListener", .{ playerGameInput });
        _ = Inheritance.call(Inheritance.call(self.downKeyEventHandler.?, "getInstanceForPlayer", .{ Inheritance.call(playerGameInput.?, "getPlayerInputId", .{  }) }).?, "addListenerSingleThreaded", .{ playerGameInput });
        _ = Inheritance.call(Inheritance.call(self.upKeyEventHandler.?, "getInstanceForPlayer", .{ Inheritance.call(playerGameInput.?, "getPlayerInputId", .{  }) }).?, "addListenerSingleThreaded", .{ playerGameInput });
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>    }
    

    pub fn removeKeyInputListener(self: *Self, playerGameInput: ?*PlayerGameInput) void {
        _ = Inheritance.callSuper(&amp;self.base, "removeKeyInputListener", .{ playerGameInput });
        _ = Inheritance.call(self.downKeyEventHandler.?, "removeListener", .{ playerGameInput });
        _ = Inheritance.call(self.upKeyEventHandler.?, "removeListener", .{ playerGameInput });
    }
    

    pub fn setRunning(self: *Self, running: bool) void {
        _ = Inheritance.callSuper(&amp;self.base, "setRunning", .{ running });
        { // try
            const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
            if ((Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* }) or J2MEUtil.isHTML()) and !running) {
                const currentDisplayableFactory: ?*CurrentDisplayableFactory = Inheritance.upcast(?*CurrentDisplayableFactory, CurrentDisplayableFactory.getInstance());
                _ = Inheritance.call(currentDisplayableFactory.?, "clearRunnable", .{  });
                _ = Inheritance.call(self, "end", .{  });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.Declaring(Self, "SET_RUNNING").SET_RUNNING, e });
    }
    

    pub fn end2(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn end(self: *Self) void {
        { // try
            _ = Inheritance.callSuper(&amp;self.base, "end", .{  });
            _ = Inheritance.call(self.musicManager.?, "stop", .{  });
            _ = Inheritance.call(self, "cleanupManager", .{  });
            _ = Inheritance.call(self.specialAnimation.?, "reset", .{  });
            _ = Inheritance.call(GDGameGlobals.getInstance().?, "reset", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, e });
    }

    // Java anonymous class body: new Paintable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas$1";
        base: Paintable = undefined,
        jouter: ?*Self = null,
        specialAnimation: ?*SpecialAnimation = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.specialAnimation = Inheritance.upcast(?*SpecialAnimation, GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn paint(jself: *Self1, graphics: ?*Graphics) void {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                _ = Inheritance.call(jself.specialAnimation.?, "paintXY", .{ graphics, 0, 0 });
            }
            

            pub fn paintThreed(jself: *Self1, graphics: ?*Graphics) void {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                _ = Inheritance.call(jself.specialAnimation.?, "paintThreedXYZ", .{ graphics, 0, 0, 0 });
            }
    };
};

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
