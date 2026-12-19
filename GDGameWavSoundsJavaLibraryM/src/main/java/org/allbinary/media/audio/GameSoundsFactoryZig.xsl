<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts"><xsl:if test="position()-1 = <GD_CURRENT_INDEX>"><xsl:variable name="used" select=".//events/actions[type/value='PlaySound' or type/value='PlaySoundCanal' or type/value='PreloadSound' or type/value='PlaySoundOnChannel']/parameters[2]"/><xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
</xsl:text><xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
<xsl:variable name="fileName">
  <xsl:call-template name="after-lastIndexOf"><xsl:with-param name="string" select="file"/><xsl:with-param name="char" select="'/'"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="camel">
  <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="sound" select="translate($camel, ' ', '')"/>
<xsl:if test="$sound != 'Select' and $sound != 'Error'">
<xsl:text>const GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound = @import("org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.zig").GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound;
</xsl:text></xsl:if></xsl:for-each><xsl:text>const Exception = @import("java/lang/Exception.zig").Exception;

//Layout name=</xsl:text><xsl:value-of select="name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    soundList: ?*BasicArrayList = null,
    var instance: ?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.soundList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory, GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.instance));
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
        { // try
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
</xsl:text><xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
<xsl:variable name="fileName">
  <xsl:call-template name="after-lastIndexOf"><xsl:with-param name="string" select="file"/><xsl:with-param name="char" select="'/'"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="camel">
  <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="sound" select="translate($camel, ' ', '')"/>
<xsl:if test="$sound != 'Select' and $sound != 'Error'">
<xsl:text>            _ = Inheritance.call(this.soundList.?, "add", .{ GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance() });
</xsl:text></xsl:if></xsl:for-each><xsl:text>        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
    }
};
</xsl:text></xsl:if></xsl:for-each></xsl:template></xsl:stylesheet>
