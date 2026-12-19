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
const allocator = std.heap.page_allocator;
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
        this.WAIT = Inheritance.call(GameSpeed.getInstance().?, "getDelay", .{  });
        this.portion = 4;
        
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable.create();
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
        _ = &this;
        Inheritance.construct(&this.base, "create5", .{ commandListener, allBinaryGameLayerManager, Inheritance.callStatic(BasicHighScoresFactory, "create2", .{ abeClientInformation, GDGameSoftwareInfo.getInstance() }), GDGameStaticInitializerFactory.create(), false });
        this.initFields();
        this.abeClientInformation = abeClientInformation;
        Inheritance.bindOverrides(this);
    }
    

    pub fn initSpecialPaint(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "initSpecialPaint", .{  });
        // Java local class GDStartIntermissionPaintable is declared with the class
        _ = Inheritance.call(self, "setStartIntermissionPaintable", .{ Inheritance.createInner(GDStartIntermissionPaintable, "create1", .{ self }, self) });
    }
    

    // throws Exception
    pub fn mediaInit(self: *Self) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("mediaInit") });
        _ = Inheritance.callStatic(AllBinaryMediaManager, "init", .{ GDGameSoundsFactory.getInstance() });
    }
    

    // throws Exception
    pub fn updateTouch(self: *Self) void {
        const gameInfo: ?*GameInfo = Inheritance.upcast(?*GameInfo, Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }));
        if (!Object.same(Inheritance.call(gameInfo.?, "getGameType", .{  }), Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "BOT").*)) {
            var nextTouchInputFactory: ?*BaseTouchInput = Inheritance.upcast(?*BaseTouchInput, Inheritance.callStatic(GDGameTouchButtonsBuilder, "getInstance", .{ Inheritance.call(self, "getSensorGameUpdateProcessor", .{  }) }));
            if (Inheritance.call(Features.getInstance().?, "isFeature", .{ Inheritance.fieldPointer(TouchFeatureFactory.getInstance().?, "AUTO_HIDE_SHOW_SCREEN_BUTTONS").* })) {
                if (Inheritance.arithmetic(.greater_equal, Inheritance.arithmetic(.subtract, Inheritance.call(gameInfo.?, "getCurrentLevel", .{  }), Inheritance.call(self, "getStartLevel", .{  })), 1)) {
                    nextTouchInputFactory = Inheritance.upcast(@TypeOf(nextTouchInputFactory), Inheritance.callStatic(GDGameNeededTouchButtonsBuilder, "getInstance", .{ Inheritance.call(self, "getSensorGameUpdateProcessor", .{  }) }));
                }
            }
            _ = Inheritance.call(self, "updateCurrentTouchInputFactory", .{ nextTouchInputFactory });
        }
    }
    

    // throws Exception
    pub fn initConfigurable(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
            if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChanged", .{  })) {
                _ = Inheritance.callSuper(&self.base, "initConfigurable", .{ abeClientInformation });
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Group Manager") });
                _ = Inheritance.call(GroupLayerManagerListener.getInstance().?, "init", .{ 3 });
                _ = AllBinaryVibration.init();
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
            _ = Inheritance.callSuper(&self.base, "initApp", .{ self.abeClientInformation });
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
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "COLLIDABLE_INTERFACE_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.create() });
                }
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "TICKABLE_LAYER_PROCESSOR").* })) {
                    _ = Inheritance.call(list.?, "add", .{ OptimizedTickableLayerProcessor.create() });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "setLayerProcessorList", .{ list });
                _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Initializing Game") });
            }
            _ = Inheritance.call(self, "buildGameInit", .{ false });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("_init"), e });
    }
    

    // throws Exception
    pub fn buildGameInit(self: *Self, isProgress: bool) void {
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
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "cleanup", .{  });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Building Game Level") });
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Set Background") });
        if (!Inheritance.call(self, "isRunning", .{  })) {
            return;
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "append", .{ Inheritance.callStatic(PlayerGameInputGameLayer, "create1", .{ 0 }) });
        _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ self.portion, String.literal("Ending Custom Build") });
        if (!Object.same(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "getGameInfo", .{  }).?, "getGameType", .{  }), Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "BOT").*)) {
        }
        _ = Inheritance.callSuper(&self.base, "buildGame", .{ self.portion });
        _ = Inheritance.call(Inheritance.call(self, "getStartIntermissionInterface", .{  }).?, "setEnabled", .{ true });
        _ = Inheritance.call(Inheritance.call(self, "getEndLevelIntermissionInterface", .{  }).?, "setEnabled", .{ false });
        _ = Inheritance.call(self, "setGameState", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameStateFactory").*.?, "PLAYING_GAME_STATE").* });
    }
    

    // throws Exception
    pub fn setGameState(self: *Self, gameState: ?*GameState) void {
        _ = Inheritance.callSuper(&self.base, "setGameState", .{ gameState });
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
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameLayerManager").*.?, "paint", .{ graphics, 0, 0 });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "nonBotPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "gameSpecificPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(self.gamePerformanceInitUpdatePaintable.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "touchPaintable").*.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "screenCapture").*.?, "saveFrame", .{  });
        const halfHeight: i32 = Inheritance.call(GameTickDisplayInfoSingleton.getInstance().?, "getLastHalfHeight", .{  });
        _ = Inheritance.call(graphics.?, "drawString", .{ Object.toString(Object.of(self.gyroOrientationSensor)), 0, halfHeight + 30 + 60, 0 });
        _ = Inheritance.call(graphics.?, "drawString", .{ Object.toString(Object.of(self.accelerometerOrientationSensor)), 0, halfHeight + 30 + 75, 0 });
        _ = Inheritance.call(Inheritance.call(self, "getTouchPaintableP", .{  }).?, "paint", .{ graphics });
    }
    

    // throws Exception
    pub fn processGame(self: *Self) void {
        if (Inheritance.call(self.playerTimeDelayHelper.?, "isTimeTNT", .{  })) {
            if (Inheritance.call(self.features.?, "isFeature", .{ self.soundGameFeature })) {
            }
        }
        _ = Inheritance.callSuper(&self.base, "processGame", .{  });
        _ = Inheritance.call(self.gamePerformanceInitUpdatePaintable.?, "update", .{  });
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
                this.jinit1(combatGameCanvas);
                return this;
            }

            pub fn jinit1(this: *Self1, combatGameCanvas: ?*AllBinaryGameCanvas) void {
                _ = &this;
                Inheritance.construct(&this.base, "create4", .{ combatGameCanvas, (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*) }) catch unreachable), Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*, Font.getDefaultFont() });
                Inheritance.fieldPointer(this, "lineYOffsetArray").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "lineYOffsetArray").*), (allocator.dupe(i32, &[_]i32{ 0 }) catch unreachable));
                Inheritance.bindOverrides(this);
            }
        };
};

