<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/template"><xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;

pub const GDLazyResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.resource.GDLazyResources";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    gdResources: ?*GDResources = null,
    imageResourceWidthArray: []i32 = &amp;.{},
    imageResourceHeightArray: []i32 = &amp;.{},
    requiredResourcesBeforeLoadingArray: []?*String = &amp;.{},
    var instance: ?*GDLazyResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDLazyResources.create();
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
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.imageResourceWidthArray = (allocator.dupe(i32, &amp;[_]i32{ 32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> }) catch unreachable);
        this.imageResourceHeightArray = (allocator.dupe(i32, &amp;[_]i32{ 32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> }) catch unreachable);
        this.requiredResourcesBeforeLoadingArray = (allocator.dupe(?*String, &amp;[_]?*String{ </xsl:text>
<xsl:for-each select="required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>Inheritance.upcast(?*String, this.gdResources.?.</xsl:text><xsl:value-of select="@name"/><xsl:text>)</xsl:text></xsl:for-each>
<xsl:text> }) catch unreachable);
    }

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
    

    pub fn getInstance() ?*GDLazyResources {
        Self.jclinit();
        return Inheritance.upcast(?*GDLazyResources, Inheritance.upcast(?*GDLazyResources, GDLazyResources.instance));
    }
};

</xsl:text></xsl:template>
</xsl:stylesheet>
