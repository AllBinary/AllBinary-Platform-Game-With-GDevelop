<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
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
// package org.allbinary.game

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Command = @import("javax/microedition/lcdui/Command.zig").Command;
// const Displayable = @import("javax/microedition/lcdui/Displayable.zig").Displayable;
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text>const GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas = @import("org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas.zig").GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas;
const GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnable = @import("org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnable.zig").GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnable;
</xsl:text>
</xsl:for-each><xsl:text>const RunnableCanvas = @import("org/allbinary/canvas/RunnableCanvas.zig").RunnableCanvas;
const GDGameInputMappingHelpPaintable = @import("org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.zig").GDGameInputMappingHelpPaintable;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const GDGameLayerManager = @import("org/allbinary/game/layer/GDGameLayerManager.zig").GDGameLayerManager;
const GDGameSoundsFactory = @import("org/allbinary/media/audio/GDGameSoundsFactory.zig").GDGameSoundsFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GameMode = @import("org/allbinary/game/GameMode.zig").GameMode;
const GameTypeFactory = @import("org/allbinary/game/GameTypeFactory.zig").GameTypeFactory;
const LicenseCheckRunnableFactory = @import("org/allbinary/game/midlet/LicenseCheckRunnableFactory.zig").LicenseCheckRunnableFactory;
const LicensedDemoSetupFactory = @import("org/allbinary/game/midlet/LicensedDemoSetupFactory.zig").LicensedDemoSetupFactory;
const PlayerTypesFactory = @import("org/allbinary/game/PlayerTypesFactory.zig").PlayerTypesFactory;
const HighScoresCanvasNoInputProcessorFactory = @import("org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.zig").HighScoresCanvasNoInputProcessorFactory;
const GameCanvasRunnableInterface = @import("org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.zig").GameCanvasRunnableInterface;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const LicenseLevelUtil = @import("org/allbinary/game/midlet/LicenseLevelUtil.zig").LicenseLevelUtil;
const LicenseLoadingTypeFactory = @import("org/allbinary/game/midlet/LicenseLoadingTypeFactory.zig").LicenseLoadingTypeFactory;
const SpecialDemoGameMidlet = @import("org/allbinary/game/midlet/SpecialDemoGameMidlet.zig").SpecialDemoGameMidlet;
const HelpPaintable = @import("org/allbinary/game/paint/help/HelpPaintable.zig").HelpPaintable;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const NoHighScoresFactory = @import("org/allbinary/game/score/NoHighScoresFactory.zig").NoHighScoresFactory;
const HighScoresPaintable = @import("org/allbinary/game/score/HighScoresPaintable.zig").HighScoresPaintable;
const HighScoresCanvas = @import("org/allbinary/game/score/displayable/HighScoresCanvas.zig").HighScoresCanvas;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const OpenGLESImageExclusionUtil = @import("org/allbinary/image/opengles/OpenGLESImageExclusionUtil.zig").OpenGLESImageExclusionUtil;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ClientInformationFactory = @import("org/allbinary/logic/system/security/licensing/ClientInformationFactory.zig").ClientInformationFactory;
const AllBinaryMediaManagerShutdown = @import("org/allbinary/media/audio/AllBinaryMediaManagerShutdown.zig").AllBinaryMediaManagerShutdown;
const EarlySoundsFactory = @import("org/allbinary/media/audio/EarlySoundsFactory.zig").EarlySoundsFactory;
const MidletStrings = @import("org/allbinary/midlet/MidletStrings.zig").MidletStrings;
const PrimaryThreadPool = @import("org/allbinary/thread/PrimaryThreadPool.zig").PrimaryThreadPool;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const GDGameCommandFactory = SpecialDemoGameMidlet.GDGameCommandFactory;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameMIDlet = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.GDGameMIDlet";
    base: SpecialDemoGameMidlet = undefined,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,

    fn initFields(this: *Self) void {
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
    }
    

    pub fn create1(clientInformationFactory: ?*ClientInformationFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(clientInformationFactory);
        return this;
    }

    pub fn jinit1(this: *Self, clientInformationFactory: ?*ClientInformationFactory) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create4", .{ clientInformationFactory, Inheritance.fieldPointer(LicenseLoadingTypeFactory.getIntance().?, "OTHER").*, LicensedDemoSetupFactory.create(), LicenseCheckRunnableFactory.create() });
        this.initFields();
        const SIZE: i32 = 26;
        const groupNames: []?*String = array_N67278: { const array_N67278_array = Inheritance.allocateArray(?*String, @intCast(SIZE)) catch unreachable; @memset(array_N67278_array, null); break :array_N67278 array_N67278_array; };
        const GROUP_: ?*String = String.literal("Group ");
        const stringBuilder: ?*StringMaker = StringMaker.create();
        {
            var index: i32 = 0;
            while (index &lt; SIZE) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "delete", .{ 0, Inheritance.call(stringBuilder.?, "length", .{  }) });
            groupNames[@intCast(index)] = Inheritance.upcast(@TypeOf(groupNames[@intCast(index)]), Object.toString(Object.of(Inheritance.call(Inheritance.call(stringBuilder.?, "append", .{ GROUP_ }).?, "appendint", .{ index }))));
            }
        }
        _ = Inheritance.call(GroupFactory.getInstance().?, "init", .{ Inheritance.number(i16, SIZE), groupNames });
        _ = Inheritance.call(GroupLayerManagerListener.getInstance().?, "init", .{ SIZE });
        const openGLESImageExclusionUtil: ?*OpenGLESImageExclusionUtil = Inheritance.upcast(?*OpenGLESImageExclusionUtil, OpenGLESImageExclusionUtil.getInstance()); _ = openGLESImageExclusionUtil;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getHelpPaintable(self: *Self) ?*HelpPaintable {
        _ = &amp;self;
        return Inheritance.upcast(?*HelpPaintable, GDGameInputMappingHelpPaintable.getInstance());
    }
    

    // throws Exception
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text></xsl:text><xsl:if test="position()=1"><xsl:text>    pub fn createDemoGameCanvasRunnableInterface(self: *Self) ?*GameCanvasRunnableInterface {
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.call(self, "createGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface", .{  }));
    }
    

    // throws Exception
</xsl:text></xsl:if><xsl:text></xsl:text><xsl:if test="position()=2 or last()=1"><xsl:text>    pub fn createGameCanvasRunnable(self: *Self, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) ?*GameCanvasRunnableInterface {
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.call(self, "createGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface", .{ allBinaryGameLayerManager }));
    }
    

    // throws Exception
</xsl:text></xsl:if><xsl:text>    pub fn createGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface(self: *Self) ?*GameCanvasRunnableInterface {
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.callStatic(GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas, "create3", .{ Inheritance.fieldPointer(self, "abeClientInformation").*, self, Inheritance.call(self, "createGameLayerManager", .{  }) }));
    }
    

    // throws Exception
    pub fn createGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface1(self: *Self, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) ?*GameCanvasRunnableInterface {
        return Inheritance.upcast(?*GameCanvasRunnableInterface, Inheritance.callStatic(GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas, "create3", .{ Inheritance.fieldPointer(self, "abeClientInformation").*, self, allBinaryGameLayerManager }));
    }
    

    // throws Exception
    pub fn setGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("setGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>Canvas") });
        _ = Inheritance.call(ProgressCanvasFactory.getInstance().?, "start", .{  });
        const hashtable: ?*ABHashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(self, "getStartStateHashtable", .{  }));
        _ = Inheritance.call(self, "setStartStateHashtable", .{ Inheritance.fieldPointer(StdUtil.getInstance().?, "NULL_TABLE").* });
        _ = Inheritance.call(PrimaryThreadPool.getInstance().?, "runTask", .{ Inheritance.callStatic(GDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnable, "create2", .{ self, hashtable }) });
    }
    

    // throws Exception
</xsl:text>
</xsl:for-each><xsl:text>    pub fn createHighScoresCanvas(self: *Self) ?*HighScoresCanvas {
        const layerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.call(self, "createGameLayerManager", .{  }));
        return Inheritance.callStatic(HighScoresCanvas, "create6", .{ self, layerManager, Inheritance.call(layerManager.?, "getGameInfo", .{  }), HighScoresPaintable.create(), NoHighScoresFactory.getInstance(), HighScoresCanvasNoInputProcessorFactory.create() });
    }
    

    pub fn getHighestLevel(self: *Self) i32 {
        _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("******************Demo Level Limited To: 6"), self, String.literal("getMaxLevel") });
        return Inheritance.call(LicenseLevelUtil.getInstance().?, "getMaxLevel", .{ (jclinit_N69262: { Inheritance.clinit(GDGameLayerManager); break :jclinit_N69262 Inheritance.Declaring(GDGameLayerManager, "MAX_LEVEL").MAX_LEVEL; }), 6 });
    }
    

    pub fn createGameLayerManager(self: *Self) ?*AllBinaryGameLayerManager {
        const gameInfo: ?*GameInfo = Inheritance.callStatic(GameInfo, "create5", .{ Inheritance.fieldPointer(GameTypeFactory.getInstance().?, "SINGLE_PLAYER").*, (jclinit_N69377: { Inheritance.clinit(GameMode); break :jclinit_N69377 Inheritance.Declaring(GameMode, "SERVER").SERVER; }), Inheritance.fieldPointer(PlayerTypesFactory.getInstance().?, "PLAYER_TYPE_ONE").*, Inheritance.call(self, "getHighestLevel", .{  }), 1 });
        const basicColorFactory: ?*BasicColorFactory = Inheritance.upcast(?*BasicColorFactory, BasicColorFactory.getInstance());
        const backgroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(basicColorFactory.?, "BLACK").*);
        const foregroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(basicColorFactory.?, "WHITE").*);
        return Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.callStatic(GDGameLayerManager, "create3", .{ backgroundBasicColor, foregroundBasicColor, gameInfo }));
    }
    

    // throws Exception
    pub fn mediaShutdown(self: *Self) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("mediaShutdown - postStopGameCanvasRunnableInterface") });
        _ = Inheritance.callStatic(AllBinaryMediaManagerShutdown, "shutdown", .{ EarlySoundsFactory.getInstance() });
        _ = Inheritance.callStatic(AllBinaryMediaManagerShutdown, "shutdown", .{ GDGameSoundsFactory.getInstance() });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, self, String.literal("mediaShutdown - postStopGameCanvasRunnableInterface") });
    }
    

    pub fn setDisplay(self: *Self, newDisplay: ?*Displayable) void {
        Inheritance.fieldPointer(self.gameGlobalsFactory.?, "newDisplaybleTime").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "newDisplaybleTime").*), std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds());
        _ = Inheritance.callSuper(&amp;self.base, "setDisplay", .{ newDisplay });
    }
    

    // throws Exception
    pub fn startGameCanvasRunnableInterface(self: *Self) void {
        Inheritance.fieldPointer(self.gameGlobalsFactory.?, "newCanvas").* = true;
        _ = Inheritance.callSuper(&amp;self.base, "startGameCanvasRunnableInterface", .{  });
    }
    

    pub fn commandAction(self: *Self, command: ?*Command, displayable2: ?*Displayable) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const gdGameCommandFactory: ?*GDGameCommandFactory = Inheritance.upcast(?*GDGameCommandFactory, GDGameCommandFactory.getInstance());
            const displayable: ?*Displayable = Inheritance.upcast(?*Displayable, Inheritance.call(self, "getCurrentDisplayable", .{  }));
            if (Object.instanceOf(Object.of(displayable), RunnableCanvas)) {
                const runnableCanvas: ?*RunnableCanvas = Inheritance.upcast(?*RunnableCanvas, Inheritance.cast(?*RunnableCanvas, displayable));
                _ = Inheritance.call(runnableCanvas.?, "end2", .{  });
            }
            </xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text></xsl:text><xsl:if test="position()!=1"><xsl:text>} else </xsl:text></xsl:if><xsl:text>if (Object.equals(Object.of(command), Inheritance.fieldPointer(gdGameCommandFactory.?, "</xsl:text><xsl:value-of select="$upper"/><xsl:text>_GD_LAYOUT").*)) {
                if (Inheritance.call(Inheritance.fieldPointer(self, "gameStartTimeHelper").*.?, "isTimeTNT", .{  })) {
                    _ = Inheritance.call(self, "setGDGame</xsl:text><xsl:value-of select="$symbol"/><xsl:text>CanvasRunnableInterface", .{  });
                } else {
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("Starting Game Too Often"), self, Inheritance.fieldPointer(MidletStrings.getInstance().?, "COMMAND_ACTION").* });
                }
            </xsl:text>
</xsl:for-each><xsl:text>} else {
                _ = Inheritance.callSuper(&amp;self.base, "commandAction", .{ command, displayable2 });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(MidletStrings.getInstance().?, "COMMAND_ACTION").*, e });
//             if (!Object.same(command, Inheritance.fieldPointer(GameCommandsFactory.getInstance().?, "EXIT_COMMAND").*)) {
//                 _ = Inheritance.call(self, "exitProgress", .{ false });
//             }
    }
};

</xsl:text></xsl:template></xsl:stylesheet>
