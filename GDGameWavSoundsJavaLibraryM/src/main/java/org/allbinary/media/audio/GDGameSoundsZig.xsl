<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text>const GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory = @import("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.zig").GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory;
const GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = @import("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.zig").GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory;
</xsl:text>
</xsl:for-each><xsl:text>const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameSounds = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.GDGameSounds";
    base: BaseSoundsFactory = undefined,
    soundInterfaceArray: []?*Sound = &amp;.{},

    fn initFields(this: *Self) void {
        this.soundInterfaceArray = array_N65659: { const array_N65659_array = Inheritance.allocateArray(?*Sound, @intCast(0)) catch unreachable; @memset(array_N65659_array, null); break :array_N65659 array_N65659_array; };
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self) void {
        const index: i32 = 0; _ = index;
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(list.?, "add", .{ SelectSound.getInstance() });
        _ = Inheritance.call(list.?, "add", .{ ErrorSound.getInstance() });
</xsl:text>
<xsl:for-each select="layouts">
<xsl:variable name="layout"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="symbol" select="translate($layout,' ','')"/>
<xsl:variable name="upper" select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>
<xsl:text>        const gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory: ?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory, GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.getInstance());
        _ = Inheritance.call(list.?, "addAllList", .{ Inheritance.fieldPointer(gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.?, "soundList").* });
        const gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory: ?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory, GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.getInstance());
        _ = Inheritance.call(list.?, "addAllList", .{ Inheritance.fieldPointer(gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.?, "soundList").* });
</xsl:text>
</xsl:for-each><xsl:text>        const size: i32 = Inheritance.call(list.?, "size", .{  });
        self.soundInterfaceArray = Inheritance.upcast(@TypeOf(self.soundInterfaceArray), array_N66289: { const array_N66289_array = Inheritance.allocateArray(?*Sound, @intCast(size)) catch unreachable; @memset(array_N66289_array, null); break :array_N66289 array_N66289_array; });
        {
            var index2: i32 = 0;
            while (index2 &lt; size) : (index2 += 1) {
            self.soundInterfaceArray[@intCast(index2)] = Inheritance.upcast(@TypeOf(self.soundInterfaceArray[@intCast(index2)]), Inheritance.cast(?*Sound, Inheritance.call(list.?, "get", .{ index2 })));
            }
        }
    }
    

    // throws Exception
    pub fn getSoundInterfaceArray(self: *Self) []?*Sound {
        return self.soundInterfaceArray;
    }
};

</xsl:text></xsl:template></xsl:stylesheet>
