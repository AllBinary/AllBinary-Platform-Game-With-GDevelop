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
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GDGameMenuPaintable = @import("org/allbinary/game/canvas/GDGameMenuPaintable.zig").GDGameMenuPaintable;
// const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
// const NullCommandListener = @import("javax/microedition/lcdui/NullCommandListener.zig").NullCommandListener;
const GDGameStaticInitializerFactory = @import("org/allbinary/game/init/GDGameStaticInitializerFactory.zig").GDGameStaticInitializerFactory;
const GDGameLayerManager = @import("org/allbinary/game/layer/GDGameLayerManager.zig").GDGameLayerManager;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GameMode = @import("org/allbinary/game/GameMode.zig").GameMode;
const GameTypeFactory = @import("org/allbinary/game/GameTypeFactory.zig").GameTypeFactory;
const PlayerTypesFactory = @import("org/allbinary/game/PlayerTypesFactory.zig").PlayerTypesFactory;
const GameSpeed = @import("org/allbinary/game/configuration/GameSpeed.zig").GameSpeed;
const DemoCanvas = @import("org/allbinary/game/displayable/canvas/DemoCanvas.zig").DemoCanvas;
const GameCanvasRunnableInterface = @import("org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.zig").GameCanvasRunnableInterface;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const ColorFillPaintableFactory = @import("org/allbinary/game/paint/ColorFillPaintableFactory.zig").ColorFillPaintableFactory;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const FormPaintable = @import("org/allbinary/graphics/form/FormPaintable.zig").FormPaintable;
const NullInitUpdatePaintable = @import("org/allbinary/graphics/paint/NullInitUpdatePaintable.zig").NullInitUpdatePaintable;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const GDGameGameCanvas = @import("org/allbinary/game/canvas/GDGameGameCanvas.zig").GDGameGameCanvas;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameStartCanvas = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameStartCanvas";
    base: DemoCanvas = undefined,
    WAIT: i32 = 0,

    fn initFields(this: *Self) void {
        this.WAIT = ((Inheritance.arithmetic(.multiply, Inheritance.call(GameSpeed.getInstance().?, "getDelay", .{  }), 3)) >> @intCast(1));
    }
    

    pub fn create2(abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(abeClientInformation, commandListener);
        return this;
    }

    pub fn jinit2(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ abeClientInformation, commandListener, Inheritance.callStatic(BasicHighScoresFactory, "create2", .{ abeClientInformation, GDGameSoftwareInfo.getInstance() }), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), GDGameStaticInitializerFactory.create(), false });
        this.initFields();
        _ = Inheritance.call(this, "setWait", .{ this.WAIT });
        _ = Inheritance.callStatic(GD0SpecialAnimation, "getInstance", .{ this, AllBinaryGameLayerManager.getNullInstance() });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn initPostPaint(self: *Self) void {
        _ = Inheritance.call(self, "setBasicGameDemoPaintable", .{ Inheritance.callStatic(GDGameMenuPaintable, "create1", .{ Inheritance.callStatic(FormPaintable, "create1", .{ Inheritance.call(self, "getMenuForm", .{  }) }) }) });
        _ = Inheritance.call(self, "setSpecialAnimationInterface", .{ GD0SpecialAnimation.getInstance() });
        _ = Inheritance.call(self, "setDefaultPaintableInterface", .{ Inheritance.call(ColorFillPaintableFactory.getInstance().?, "getInstance", .{ Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*, false }) });
    }
    

    pub fn getNextRandom(self: *Self) i32 {
        _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("******************Demo Next Random Is Always 1"), self, String.literal("getNextRandom") });
        return 1;
    }
    

    // throws Exception
    pub fn createGameLayerManager(self: *Self, randomValue: i32) ?*AllBinaryGameLayerManager {
        _ = &self;
        const gameInfo: ?*GameInfo = Inheritance.callStatic(GameInfo, "create5", .{ Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "BOT").*, (jclinit_N66947: { Inheritance.clinit(GameMode); break :jclinit_N66947 Inheritance.Declaring(GameMode, "SERVER").SERVER; }), Inheritance.fieldPointer(PlayerTypesFactory.getInstance().?, "PLAYER_TYPE_ONE").*, (jclinit_N66987: { Inheritance.clinit(GDGameLayerManager); break :jclinit_N66987 Inheritance.Declaring(GDGameLayerManager, "MAX_LEVEL").MAX_LEVEL; }), randomValue });
        const basicColorFactory: ?*BasicColorFactory = Inheritance.upcast(?*BasicColorFactory, BasicColorFactory.getInstance());
        return Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.callStatic(GDGameLayerManager, "create3", .{ Inheritance.fieldPointer(basicColorFactory.?, "NULL_COLOR").*, Inheritance.fieldPointer(basicColorFactory.?, "NULL_COLOR").*, gameInfo }));
    }
    

    // throws Exception
    pub fn createRunnable(self: *Self, randomValue: i32) ?*GameCanvasRunnableInterface {
        _ = randomValue;
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.callStatic(GDGameGameCanvas, "create3", .{ Inheritance.fieldPointer(self, "abeClientInformation").*, (jclinit_N67233: { Inheritance.clinit(NullCommandListener); break :jclinit_N67233 Inheritance.Declaring(NullCommandListener, "NULL_COMMAND_LISTENER").NULL_COMMAND_LISTENER; }), Inheritance.call(self, "createGameLayerManager", .{ Inheritance.call(self, "getNextRandom", .{  }) }) }));
    }
};

