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
        this.WAIT = (((((Inheritance.jx(((Inheritance.jx(GameSpeed.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getDelay()) orelse return) *% @as(i32, 3))) >> 1));
    }
    

    pub fn create2(abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(abeClientInformation, commandListener);
        return this;
    }

    pub fn jinit2(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ abeClientInformation, commandListener, (Inheritance.jx(BasicHighScoresFactory.create2(abeClientInformation, (Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return))) orelse return), (Inheritance.jx(NullPaintable.getInstance()) orelse return), (Inheritance.jx(NullInitUpdatePaintable.getInstance()) orelse return), (Inheritance.jx(GDGameStaticInitializerFactory.create()) orelse return), false }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        _ = (Inheritance.jx(this.base.base.setWait(this.WAIT)) orelse return);
        _ = Inheritance.callStatic(GD0SpecialAnimation, "getInstance", .{ this, (Inheritance.jx(AllBinaryGameLayerManager.getNullInstance()) orelse return) });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn initPostPaint(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call(self, "setBasicGameDemoPaintable", .{ (Inheritance.jx(Inheritance.callStatic(GDGameMenuPaintable, "create1", .{ (Inheritance.jx(Inheritance.callStatic(FormPaintable, "create1", .{ (Inheritance.jx(self.base.getMenuForm()) orelse return) })) orelse return) })) orelse return) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setSpecialAnimationInterface", .{ (Inheritance.jx(GD0SpecialAnimation.getInstance()) orelse return) })) orelse return);
        _ = Inheritance.call(self, "setDefaultPaintableInterface", .{ (Inheritance.jx(jcall_N66865: { const jcall_N66865_jo = (Inheritance.jx(ColorFillPaintableFactory.getInstance()) orelse return); const jcall_N66865_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "RED").*), false }; break :jcall_N66865 (jcall_N66865_jo orelse { Inheritance.raiseNull(); return; }).getInstance2(jcall_N66865_ja[0], jcall_N66865_ja[1]); }) orelse return) });
    }
    

    pub fn getNextRandom(self: *Self) i32 {
        const JReturn_3 = i32;
        _ = (Inheritance.jx(Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("******************Demo Next Random Is Always 1"), self, String.literal("getNextRandom") })) orelse return Inheritance.none(JReturn_3));
        return 1;
    }
    

    // throws Exception
    pub fn createGameLayerManager(self: *Self, randomValue: i32) ?*AllBinaryGameLayerManager {
        _ = &self;
        const JReturn_4 = ?*AllBinaryGameLayerManager;
        const gameInfo: ?*GameInfo = (Inheritance.jx(GameInfo.create5(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GameTypeFactory.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "BOT").*), JavaRc.rd((jclinit_N67165: { if (Inheritance.initialize(GameMode)) return Inheritance.none(JReturn_4); break :jclinit_N67165 Inheritance.Declaring(GameMode, "SERVER").SERVER; })), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(PlayerTypesFactory.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "PLAYER_TYPE_ONE").*), (jclinit_N67218: { if (Inheritance.initialize(GDGameLayerManager)) return Inheritance.none(JReturn_4); break :jclinit_N67218 Inheritance.Declaring(GDGameLayerManager, "MAX_LEVEL").MAX_LEVEL; }), randomValue)) orelse return Inheritance.none(JReturn_4));
        const basicColorFactory: ?*BasicColorFactory = Inheritance.upcast(?*BasicColorFactory, (Inheritance.jx(BasicColorFactory.getInstance()) orelse return Inheritance.none(JReturn_4)));
        return Inheritance.upcast(?*AllBinaryGameLayerManager, GDGameLayerManager.create3(JavaRc.rd(Inheritance.fieldPointer((basicColorFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "NULL_COLOR").*), JavaRc.rd(Inheritance.fieldPointer((basicColorFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "NULL_COLOR").*), gameInfo));
    }
    

    // throws Exception
    pub fn createRunnable(self: *Self, randomValue: i32) ?*GameCanvasRunnableInterface {
        _ = randomValue;
        const JReturn_5 = ?*GameCanvasRunnableInterface;
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.callStatic(GDGameGameCanvas, "create3", .{ JavaRc.rd(self.base.abeClientInformation), JavaRc.rd((jclinit_N67511: { if (Inheritance.initialize(NullCommandListener)) return Inheritance.none(JReturn_5); break :jclinit_N67511 Inheritance.Declaring(NullCommandListener, "NULL_COMMAND_LISTENER").NULL_COMMAND_LISTENER; })), (Inheritance.jx(self.createGameLayerManager((Inheritance.jx(self.getNextRandom()) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)) }));
    }
};

