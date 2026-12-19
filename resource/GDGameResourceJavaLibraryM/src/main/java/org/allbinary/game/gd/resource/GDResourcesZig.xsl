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

pub const GDResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.resource.GDResources";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    currentLayoutRequiredTotal: i32 = 0,
    BLANK: ?*String = null,
</xsl:text>
<xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>    </xsl:text><xsl:value-of select="@name"/><xsl:text>: ?*String = null,
</xsl:text></xsl:for-each>
<xsl:text>    resourceStringArray: []?*String = &amp;.{},
    var instance: ?*GDResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDResources.create();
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
        this.currentLayoutRequiredTotal = 0;
        this.BLANK = String.literal("blank.png");
</xsl:text>
<xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>        this.</xsl:text><xsl:value-of select="@name"/><xsl:text> = String.literal("</xsl:text><xsl:value-of select="@value"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>        this.resourceStringArray = (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, this.BLANK)</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>, Inheritance.upcast(?*String, this.</xsl:text><xsl:value-of select="@name"/><xsl:text>)</xsl:text></xsl:for-each>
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
    

    pub fn getInstance() ?*GDResources {
        Self.jclinit();
        return Inheritance.upcast(?*GDResources, Inheritance.upcast(?*GDResources, GDResources.instance));
    }
};

</xsl:text></xsl:template>
</xsl:stylesheet>
