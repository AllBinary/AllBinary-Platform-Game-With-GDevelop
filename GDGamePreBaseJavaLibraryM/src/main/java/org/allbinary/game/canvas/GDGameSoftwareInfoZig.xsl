<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const SoftwareInformation = @import("org/allbinary/logic/system/SoftwareInformation.zig").SoftwareInformation;
const ClientInformation = @import("org/allbinary/logic/system/security/licensing/ClientInformation.zig").ClientInformation;

pub const GDGameSoftwareInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameSoftwareInfo";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pub var TEMP_HACK_CLIENT_INFORMATION: ?Object = null;
    var SINGLETON: ?*SoftwareInformation = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        TEMP_HACK_CLIENT_INFORMATION = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
        SINGLETON = Inheritance.callStatic(SoftwareInformation, "create3", .{ String.literal("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame"), String.literal("1.2.0"), String.literal("</xsl:text><xsl:value-of select="$shortName"/><xsl:text>") });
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
    }
    

    pub fn setTempClientInformation(clientInformation: ?*ClientInformation) void {
        Self.jclinit();
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = Inheritance.upcast(@TypeOf(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION), clientInformation);
    }
    

    pub fn getInstance() ?*SoftwareInformation {
        Self.jclinit();
        return Inheritance.upcast(?*SoftwareInformation, Inheritance.upcast(?*SoftwareInformation, GDGameSoftwareInfo.SINGLETON));
    }
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
