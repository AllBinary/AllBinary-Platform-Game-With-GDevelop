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
// package org.allbinary.game.midlet

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameMIDlet = @import("org/allbinary/game/GDGameMIDlet.zig").GDGameMIDlet;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable";
    pub const java_virtual = true;
    pub const java_interfaces = .{ Runnable };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    demoGameMidlet: ?*GDGameMIDlet = null,
    hashtable: ?*ABHashtable = null,
    startGameMidletEvent: ?*DemoGameMidletEvent = null,
    // Implements Runnable

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        
    }
    

    pub fn create2(demoGameMidlet: ?*DemoGameMidlet, hashtable: ?*ABHashtable) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(demoGameMidlet, hashtable);
        return this;
    }

    pub fn jinit2(this: *Self, demoGameMidlet: ?*DemoGameMidlet, hashtable: ?*ABHashtable) void {
        _ = &amp;this;
        this.initFields();
        this.demoGameMidlet = Inheritance.upcast(@TypeOf(this.demoGameMidlet), Inheritance.cast(?*GDGameMIDlet, demoGameMidlet));
        this.hashtable = hashtable;
        this.startGameMidletEvent = Inheritance.callStatic(DemoGameMidletEvent, "create2", .{ this, Inheritance.fieldPointer(DemoGameMidletStateFactory.getInstance().?, "START_GAME").* });
    }
    

    pub fn run(self: *Self) void {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START_RUNNABLE").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self.demoGameMidlet.?, "commandAction", .{ Inheritance.fieldPointer(MyCommandsFactory.getInstance().?, "SET_DISPLAYABLE").*, ProgressCanvasFactory.getInstance() });
            _ = Inheritance.call(self.demoGameMidlet.?, "stopGameCanvasRunnableInterface", .{  });
            _ = Inheritance.call(self.demoGameMidlet.?, "setGameCanvasRunnableInterface", .{ Inheritance.call(self.demoGameMidlet.?, "createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface", .{  }) });
            _ = Inheritance.call(Inheritance.call(self.demoGameMidlet.?, "getGameCanvasRunnableInterface", .{  }).?, "setLoadStateHashtable", .{ self.hashtable });
            _ = Inheritance.call(self.demoGameMidlet.?, "startGameCanvasRunnableInterface", .{  });
            _ = Inheritance.call(DemoGameMidletEventHandler.getInstance().?, "fireEvent", .{ self.startGameMidletEvent });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END_RUNNABLE").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
    }
};

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
