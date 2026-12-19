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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDGameCommandFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.GDGameCommandFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text>    </xsl:text><xsl:value-of select="$upper"/><xsl:text>_GD_LAYOUT: ?*Command = null,
</xsl:text>
</xsl:for-each><xsl:text>    var instance: ?*GDGameCommandFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDGameCommandFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text>        this.</xsl:text><xsl:value-of select="$upper"/><xsl:text>_GD_LAYOUT = Inheritance.callStatic(Command, "create4", .{ String.literal("</xsl:text><xsl:value-of select="name"/><xsl:text>"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65801: { Inheritance.clinit(Command); break :jclinit_N65801 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
</xsl:text>
</xsl:for-each><xsl:text>    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDGameCommandFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDGameCommandFactory, Inheritance.upcast(?*GDGameCommandFactory, GDGameCommandFactory.instance));
    }
};
</xsl:text></xsl:template></xsl:stylesheet>
