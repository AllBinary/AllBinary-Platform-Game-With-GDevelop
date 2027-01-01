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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const NullCommandListener = @import("javax/microedition/lcdui/NullCommandListener.zig").NullCommandListener;
const GDGameStaticInitializerFactory = @import("org/allbinary/game/init/GDGameStaticInitializerFactory.zig").GDGameStaticInitializerFactory;
const GameStateFactory = @import("org/allbinary/game/state/GameStateFactory.zig").GameStateFactory;
const AccelerometerSensorFactory = @import("org/allbinary/input/accelerometer/AccelerometerSensorFactory.zig").AccelerometerSensorFactory;
const AllBinaryOrientationSensor = @import("org/allbinary/input/gyro/AllBinaryOrientationSensor.zig").AllBinaryOrientationSensor;
const GyroSensorFactory = @import("org/allbinary/input/gyro/GyroSensorFactory.zig").GyroSensorFactory;
const GDGameSoundsFactory = @import("org/allbinary/media/audio/GDGameSoundsFactory.zig").GDGameSoundsFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = @import("org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.zig").OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GameTypeFactory = @import("org/allbinary/game/GameTypeFactory.zig").GameTypeFactory;
const IntermissionFactory = @import("org/allbinary/game/IntermissionFactory.zig").IntermissionFactory;
const OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = @import("org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.zig").OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
const CombatGameCanvas = @import("org/allbinary/game/combat/canvas/CombatGameCanvas.zig").CombatGameCanvas;
const GameSpeed = @import("org/allbinary/game/configuration/GameSpeed.zig").GameSpeed;
const ChangedGameFeatureListener = @import("org/allbinary/game/configuration/event/ChangedGameFeatureListener.zig").ChangedGameFeatureListener;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GameFeature = @import("org/allbinary/game/configuration/feature/GameFeature.zig").GameFeature;
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const TouchFeatureFactory = @import("org/allbinary/game/configuration/feature/TouchFeatureFactory.zig").TouchFeatureFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GamePerformanceInitUpdatePaintable = @import("org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.zig").GamePerformanceInitUpdatePaintable;
const StartIntermissionPaintable = @import("org/allbinary/game/displayable/canvas/StartIntermissionPaintable.zig").StartIntermissionPaintable;
const OptimizedGameInputLayerProcessorForCollidableLayer = @import("org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.zig").OptimizedGameInputLayerProcessorForCollidableLayer;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const PlayerGameInputGameLayer = @import("org/allbinary/game/layer/PlayerGameInputGameLayer.zig").PlayerGameInputGameLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const GameState = @import("org/allbinary/game/state/GameState.zig").GameState;
const OptimizedTickableLayerProcessor = @import("org/allbinary/game/tick/OptimizedTickableLayerProcessor.zig").OptimizedTickableLayerProcessor;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const BaseTouchInput = @import("org/allbinary/input/motion/button/BaseTouchInput.zig").BaseTouchInput;
const GDGameNeededTouchButtonsBuilder = @import("org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.zig").GDGameNeededTouchButtonsBuilder;
const GDGameTouchButtonsBuilder = @import("org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.zig").GDGameTouchButtonsBuilder;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const AllBinaryVibration = @import("org/allbinary/media/AllBinaryVibration.zig").AllBinaryVibration;
const AllBinaryMediaManager = @import("org/allbinary/media/audio/AllBinaryMediaManager.zig").AllBinaryMediaManager;
const PlayerQueue = @import("org/allbinary/media/audio/PlayerQueue.zig").PlayerQueue;
const PrimaryPlayerQueueFactory = @import("org/allbinary/media/audio/PrimaryPlayerQueueFactory.zig").PrimaryPlayerQueueFactory;
const SecondaryPlayerQueueFactory = @import("org/allbinary/media/audio/SecondaryPlayerQueueFactory.zig").SecondaryPlayerQueueFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameGameCanvas = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameGameCanvas";
    base: AllBinaryGameCanvas = undefined,
    WAIT: i32 = 0,
    portion: i32 = 0,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    gamePerformanceInitUpdatePaintable: ?*GamePerformanceInitUpdatePaintable = null,
    gyroOrientationSensor: ?*AllBinaryOrientationSensor = null,
    accelerometerOrientationSensor: ?*AllBinaryOrientationSensor = null,
    playerTimeDelayHelper: ?*TimeDelayHelper = null,
    primaryPlayerQueue: ?*PlayerQueue = null,
    secondaryPlayerQueue: ?*PlayerQueue = null,
    features: ?*Features = null,
    soundGameFeature: ?*GameFeature = null,

    fn initFields(this: *Self) void {
        this.WAIT = (Inheritance.jx(((Inheritance.jx(GameSpeed.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getDelay()) orelse return);
        this.portion = 4;
        
        JavaRc.store(&this.gamePerformanceInitUpdatePaintable, (Inheritance.jx(GamePerformanceInitUpdatePaintable.create()) orelse return));
        JavaRc.store(&this.gyroOrientationSensor, Inheritance.upcast(?*AllBinaryOrientationSensor, (Inheritance.jx(GyroSensorFactory.getInstance()) orelse return)));
        JavaRc.store(&this.accelerometerOrientationSensor, Inheritance.upcast(?*AllBinaryOrientationSensor, (Inheritance.jx(AccelerometerSensorFactory.getInstance()) orelse return)));
        JavaRc.store(&this.playerTimeDelayHelper, (Inheritance.jx(TimeDelayHelper.create1(2000)) orelse return));
        JavaRc.store(&this.primaryPlayerQueue, Inheritance.upcast(?*PlayerQueue, (Inheritance.jx(PrimaryPlayerQueueFactory.getInstance()) orelse return)));
        JavaRc.store(&this.secondaryPlayerQueue, Inheritance.upcast(?*PlayerQueue, (Inheritance.jx(SecondaryPlayerQueueFactory.getInstance()) orelse return)));
        JavaRc.store(&this.features, Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return)));
        JavaRc.store(&this.soundGameFeature, Inheritance.upcast(?*GameFeature, Inheritance.fieldPointer(((Inheritance.jx(GameFeatureFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "SOUND").*));
    }
    

    pub fn create3(abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(abeClientInformation, commandListener, allBinaryGameLayerManager);
        return this;
    }

    pub fn jinit3(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        _ = &this;
        Inheritance.construct(&this.base, "create5", .{ commandListener, allBinaryGameLayerManager, (Inheritance.jx(BasicHighScoresFactory.create2(abeClientInformation, (Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return))) orelse return), (Inheritance.jx(GDGameStaticInitializerFactory.create()) orelse return), false }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.abeClientInformation, abeClientInformation);
        Inheritance.bindOverrides(this);
    }
    

    pub fn initSpecialPaint(self: *Self) void {
        _ = (Inheritance.jx(self.base.initSpecialPaint()) orelse return);
        // Java local class GDStartIntermissionPaintable is declared with the class
        _ = Inheritance.call(self, "setStartIntermissionPaintable", .{ (Inheritance.jx(Inheritance.createInner(GDStartIntermissionPaintable, "create1", .{ self }, self)) orelse return) });
    }
    

    // throws Exception
    pub fn mediaInit(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "START").*), self, String.literal("mediaInit") })) orelse return);
        _ = AllBinaryMediaManager.init((Inheritance.jx(GDGameSoundsFactory.getInstance()) orelse return));
    }
    

    // throws Exception
    pub fn updateTouch(self: *Self) void {
        const gameInfo: ?*GameInfo = Inheritance.upcast(?*GameInfo, (Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).getGameInfo()) orelse return));
        if (!Object.same((Inheritance.jx((gameInfo orelse { Inheritance.raiseNull(); return; }).getGameType()) orelse return), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GameTypeFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "BOT").*))) {
            var nextTouchInputFactory: ?*BaseTouchInput = Inheritance.upcast(?*BaseTouchInput, (Inheritance.jx(GDGameTouchButtonsBuilder.getInstance((Inheritance.jx(self.base.getSensorGameUpdateProcessor()) orelse return))) orelse return));
            if ((Inheritance.jx(jcall_N68328: { const jcall_N68328_jo = (Inheritance.jx(Features.getInstance()) orelse return); const jcall_N68328_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(TouchFeatureFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "AUTO_HIDE_SHOW_SCREEN_BUTTONS").*) }; break :jcall_N68328 Inheritance.call((jcall_N68328_jo orelse { Inheritance.raiseNull(); return; }), "isFeature", jcall_N68328_ja); }) orelse return)) {
                if ((((Inheritance.jx((gameInfo orelse { Inheritance.raiseNull(); return; }).getCurrentLevel()) orelse return) -% (Inheritance.jx(self.base.getStartLevel()) orelse return)) >= @as(i32, 1))) {
                    nextTouchInputFactory = Inheritance.upcast(@TypeOf(nextTouchInputFactory), (Inheritance.jx(GDGameNeededTouchButtonsBuilder.getInstance((Inheritance.jx(self.base.getSensorGameUpdateProcessor()) orelse return))) orelse return));
                }
            }
            _ = (Inheritance.jx(self.base.updateCurrentTouchInputFactory(nextTouchInputFactory)) orelse return);
        }
    }
    

    // throws Exception
    pub fn initConfigurable(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            jtry_7: {
            const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, (Inheritance.jx(ProgressCanvasFactory.getInstance()) orelse break :jtry_7));
            if ((Inheritance.jx(((Inheritance.jx(ChangedGameFeatureListener.getInstance()) orelse break :jtry_7) orelse { Inheritance.raiseNull(); break :jtry_7; }).base.isChanged()) orelse break :jtry_7)) {
                _ = (Inheritance.jx(self.base.initConfigurable(abeClientInformation)) orelse break :jtry_7);
                _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); break :jtry_7; }), "addNormalPortion", .{ self.portion, String.literal("Group Manager") })) orelse break :jtry_7);
                _ = (Inheritance.jx(((Inheritance.jx(GroupLayerManagerListener.getInstance()) orelse break :jtry_7) orelse { Inheritance.raiseNull(); break :jtry_7; }).init(3)) orelse break :jtry_7);
                _ = (Inheritance.jx(AllBinaryVibration.init()) orelse break :jtry_7);
                _ = (Inheritance.jx(((Inheritance.jx(ChangedGameFeatureListener.getInstance()) orelse break :jtry_7) orelse { Inheritance.raiseNull(); break :jtry_7; }).base.setChanged(false)) orelse break :jtry_7);
                if (!(Inheritance.jx(self.base.base.isRunning()) orelse break :jtry_7)) {
                    return;
                }
            } else {
                _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); break :jtry_7; }), "addNormalPortion", .{ 4, String.literal("Skipping Configurable") })) orelse break :jtry_7);
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("initConfigurable"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    // throws Exception
    pub fn threadInit(self: *Self) void {
        { // try
            jtry_9: {
            const portion: i32 = 60; _ = portion;
            _ = (Inheritance.jx(self.base.initApp(JavaRc.rd(self.abeClientInformation))) orelse break :jtry_9);
            if (!(Inheritance.jx(self.base.base.isRunning()) orelse break :jtry_9)) {
                return;
            }
            if (!(Inheritance.jx(self.base.isInitialized()) orelse break :jtry_9)) {
                if (!(Inheritance.jx(self.base.base.isRunning()) orelse break :jtry_9)) {
                    return;
                }
                const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, (Inheritance.jx(ProgressCanvasFactory.getInstance()) orelse break :jtry_9));
                _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); break :jtry_9; }), "addNormalPortion", .{ self.portion, String.literal("Main Processors") })) orelse break :jtry_9);
                _ = (Inheritance.jx(self.base.base.setWait(self.WAIT)) orelse break :jtry_9);
                _ = (Inheritance.jx(self.base.loadState()) orelse break :jtry_9);
                const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse break :jtry_9));
                const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse break :jtry_9));
                const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, (Inheritance.jx(GameFeatureFactory.getInstance()) orelse break :jtry_9));
                if ((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_9; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_9; }), "ARTIFICIAL_INTELLEGENCE_PROCESSOR").*) })) orelse break :jtry_9)) {
                    _ = (Inheritance.jx(jcall_N69875: { const jcall_N69875_jo = list; const jcall_N69875_ja = .{ (Inheritance.jx(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.create()) orelse break :jtry_9) }; break :jcall_N69875 Inheritance.call((jcall_N69875_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "add", jcall_N69875_ja); }) orelse break :jtry_9);
                }
                if ((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_9; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_9; }), "GAME_INPUT_LAYER_PROCESSOR").*) })) orelse break :jtry_9)) {
                    _ = (Inheritance.jx(jcall_N69980: { const jcall_N69980_jo = list; const jcall_N69980_ja = .{ (Inheritance.jx(OptimizedGameInputLayerProcessorForCollidableLayer.create()) orelse break :jtry_9) }; break :jcall_N69980 Inheritance.call((jcall_N69980_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "add", jcall_N69980_ja); }) orelse break :jtry_9);
                }
                if ((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_9; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_9; }), "COLLIDABLE_INTERFACE_LAYER_PROCESSOR").*) })) orelse break :jtry_9)) {
                    _ = (Inheritance.jx(jcall_N70085: { const jcall_N70085_jo = list; const jcall_N70085_ja = .{ (Inheritance.jx(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.create()) orelse break :jtry_9) }; break :jcall_N70085 Inheritance.call((jcall_N70085_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "add", jcall_N70085_ja); }) orelse break :jtry_9);
                }
                if ((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_9; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_9; }), "TICKABLE_LAYER_PROCESSOR").*) })) orelse break :jtry_9)) {
                    _ = (Inheritance.jx(jcall_N70190: { const jcall_N70190_jo = list; const jcall_N70190_ja = .{ (Inheritance.jx(OptimizedTickableLayerProcessor.create()) orelse break :jtry_9) }; break :jcall_N70190 Inheritance.call((jcall_N70190_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "add", jcall_N70190_ja); }) orelse break :jtry_9);
                }
                _ = (Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); break :jtry_9; }).setLayerProcessorList(list)) orelse break :jtry_9);
                _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); break :jtry_9; }), "addNormalPortion", .{ self.portion, String.literal("Initializing Game") })) orelse break :jtry_9);
            }
            _ = (Inheritance.jx(self.buildGameInit(false)) orelse break :jtry_9);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("_init"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    // throws Exception
    pub fn buildGameInit(self: *Self, isProgress: bool) void {
        _ = (Inheritance.jx(self.base.loadResources((Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).getGameInfo()) orelse return) orelse { Inheritance.raiseNull(); return; }).getCurrentLevel()) orelse return))) orelse return);
        const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, (Inheritance.jx(ProgressCanvasFactory.getInstance()) orelse return));
        var portion: i32 = 30;
        if ((isProgress and (Inheritance.jx(self.base.base.isMainCanvas()) orelse return))) {
            _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); return; }), "start", .{  })) orelse return);
            _ = (Inheritance.jx(jcall_N70777: { const jcall_N70777_jo = (Inheritance.jx(self.base.base.base.getCustomCommandListener()) orelse return); const jcall_N70777_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(MyCommandsFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "SET_DISPLAYABLE").*), progressCanvas }; break :jcall_N70777 Inheritance.call((jcall_N70777_jo orelse { Inheritance.raiseNull(); return; }), "commandAction", jcall_N70777_ja); }) orelse return);
            portion = 4;
        }
        _ = (Inheritance.jx(((Inheritance.jx(PrimaryPlayerQueueFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(((Inheritance.jx(SecondaryPlayerQueueFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).base.cleanup()) orelse return);
        if (!(Inheritance.jx(self.base.base.isRunning()) orelse return)) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); return; }), "addNormalPortion", .{ self.portion, String.literal("Building Game Level") })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); return; }), "addNormalPortion", .{ self.portion, String.literal("Set Background") })) orelse return);
        if (!(Inheritance.jx(self.base.base.isRunning()) orelse return)) {
            return;
        }
        _ = (Inheritance.jx(jcall_N71220: { const jcall_N71220_jo = JavaRc.rd(self.base.gameLayerManager); const jcall_N71220_ja = .{ (Inheritance.jx(PlayerGameInputGameLayer.create1(0)) orelse return) }; break :jcall_N71220 Inheritance.call((jcall_N71220_jo orelse { Inheritance.raiseNull(); return; }), "append", jcall_N71220_ja); }) orelse return);
        _ = (Inheritance.jx(Inheritance.call((progressCanvas orelse { Inheritance.raiseNull(); return; }), "addNormalPortion", .{ self.portion, String.literal("Ending Custom Build") })) orelse return);
        if (!Object.same((Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).getGameInfo()) orelse return) orelse { Inheritance.raiseNull(); return; }).getGameType()) orelse return), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GameTypeFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "BOT").*))) {
        }
        _ = (Inheritance.jx(self.base.buildGame(self.portion)) orelse return);
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.getStartIntermissionInterface()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setEnabled", .{ true })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.getEndLevelIntermissionInterface()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setEnabled", .{ false })) orelse return);
        _ = self.setGameState(JavaRc.rd(Inheritance.fieldPointer((self.base.gameStateFactory orelse { Inheritance.raiseNull(); return; }), "PLAYING_GAME_STATE").*));
    }
    

    // throws Exception
    pub fn setGameState(self: *Self, gameState: ?*GameState) void {
        _ = (Inheritance.jx(self.base.setGameState(gameState)) orelse return);
        const intermissionFactory: ?*IntermissionFactory = Inheritance.upcast(?*IntermissionFactory, (Inheritance.jx(IntermissionFactory.getInstance()) orelse return));
        if (Object.same((Inheritance.jx(self.base.getGameState()) orelse return), JavaRc.rd(Inheritance.fieldPointer((self.base.gameStateFactory orelse { Inheritance.raiseNull(); return; }), "PLAYING_GAME_STATE").*))) {
            _ = (Inheritance.jx(self.base.setMainStateProcessor((Inheritance.jx(self.base.getProcessGameProcessor()) orelse return))) orelse return);
        } else if (((Object.same((Inheritance.jx(self.base.getGameState()) orelse return), JavaRc.rd(Inheritance.fieldPointer((intermissionFactory orelse { Inheritance.raiseNull(); return; }), "WAIT_LEVEL_INTERMISSION_GAME_STATE").*)) or Object.same((Inheritance.jx(self.base.getGameState()) orelse return), JavaRc.rd(Inheritance.fieldPointer((intermissionFactory orelse { Inheritance.raiseNull(); return; }), "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE").*))) or Object.same((Inheritance.jx(self.base.getGameState()) orelse return), JavaRc.rd(Inheritance.fieldPointer((intermissionFactory orelse { Inheritance.raiseNull(); return; }), "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE").*)))) {
        } else {
            _ = (Inheritance.jx(self.base.setMainStateProcessor((Inheritance.jx(self.base.getProcessGameProcessor()) orelse return))) orelse return);
        }
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics) void {
        _ = (Inheritance.jx(self.base.clear(graphics)) orelse return);
        _ = (Inheritance.jx(jcall_N72405: { const jcall_N72405_jo = JavaRc.rd(self.base.basicSetColorUtil); const jcall_N72405_ja = .{ graphics, (Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).getForegroundBasicColor()) orelse return) }; break :jcall_N72405 Inheritance.call((jcall_N72405_jo orelse { Inheritance.raiseNull(); return; }), "setBasicColorP", jcall_N72405_ja); }) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.base.gameLayerManager) orelse { Inheritance.raiseNull(); return; }).base.base.paint(graphics, 0, 0)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.nonBotPaintable) orelse { Inheritance.raiseNull(); return; }), "paint", .{ graphics })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.gameSpecificPaintable) orelse { Inheritance.raiseNull(); return; }), "paint", .{ graphics })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.gamePerformanceInitUpdatePaintable) orelse { Inheritance.raiseNull(); return; }).paint(graphics)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.touchPaintable) orelse { Inheritance.raiseNull(); return; }), "paint", .{ graphics })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.screenCapture) orelse { Inheritance.raiseNull(); return; }), "saveFrame", .{  })) orelse return);
        const halfHeight: i32 = (Inheritance.jx(((Inheritance.jx(GameTickDisplayInfoSingleton.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getLastHalfHeight()) orelse return);
        _ = (Inheritance.jx(jcall_N72838: { const jcall_N72838_jo = graphics; const jcall_N72838_ja = .{ (Inheritance.jx(Object.toString(Object.of(JavaRc.rd(self.gyroOrientationSensor)))) orelse return), 0, ((halfHeight +% @as(i32, 30)) +% @as(i32, 60)), 0 }; break :jcall_N72838 Inheritance.call((jcall_N72838_jo orelse { Inheritance.raiseNull(); return; }), "drawString", jcall_N72838_ja); }) orelse return);
        _ = (Inheritance.jx(jcall_N72943: { const jcall_N72943_jo = graphics; const jcall_N72943_ja = .{ (Inheritance.jx(Object.toString(Object.of(JavaRc.rd(self.accelerometerOrientationSensor)))) orelse return), 0, ((halfHeight +% @as(i32, 30)) +% @as(i32, 75)), 0 }; break :jcall_N72943 Inheritance.call((jcall_N72943_jo orelse { Inheritance.raiseNull(); return; }), "drawString", jcall_N72943_ja); }) orelse return);
        _ = Inheritance.call(((Inheritance.jx(self.base.getTouchPaintableP()) orelse return) orelse { Inheritance.raiseNull(); return; }), "paint", .{ graphics });
    }
    

    // throws Exception
    pub fn processGame(self: *Self) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.playerTimeDelayHelper) orelse { Inheritance.raiseNull(); return; }), "isTimeTNT", .{  })) orelse return)) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.features) orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(self.soundGameFeature) })) orelse return)) {
            }
        }
        _ = (Inheritance.jx(self.base.processGame()) orelse return);
        _ = (JavaRc.rd(self.gamePerformanceInitUpdatePaintable) orelse { Inheritance.raiseNull(); return; }).update();
    }

            const GDStartIntermissionPaintable = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.GDStartIntermissionPaintable";
            base: StartIntermissionPaintable = undefined,
            jouter: ?*Self = null,
            

            pub fn create1(combatGameCanvas: ?*AllBinaryGameCanvas) *Self1 {
                const this = allocator.create(Self1) catch unreachable;
                this.* = .{};
                Inheritance.setDynamic(this);
                JavaRc.born(this);
                this.jinit1(combatGameCanvas);
                return this;
            }

            pub fn jinit1(this: *Self1, combatGameCanvas: ?*AllBinaryGameCanvas) void {
                _ = &this;
                Inheritance.construct(&this.base, "create4", .{ combatGameCanvas, Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*)) }), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "RED").*), (Inheritance.jx(Font.getDefaultFont()) orelse return) }); if (Inheritance.thrown()) return;
                JavaRc.store(&Inheritance.fieldPointer(this, "lineYOffsetArray").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "lineYOffsetArray").*), Inheritance.arrayDupe(i32, &[_]i32{ 0 })));
                Inheritance.bindOverrides(this);
            }
        };
};

