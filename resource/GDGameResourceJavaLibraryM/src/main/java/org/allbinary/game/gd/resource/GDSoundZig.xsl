<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const CompositeSound = @import("org/allbinary/media/audio/CompositeSound.zig").CompositeSound;

pub const GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound";
    base: CompositeSound = undefined,
    var soundInterface: ?*Sound = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        soundInterface = Inheritance.upcast(?*Sound, GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.create());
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
        Inheritance.clinit(CompositeSound);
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
        Inheritance.construct(&amp;this.base, "create1", .{ String.literal("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*Sound {
        Self.jclinit();
        return Inheritance.upcast(?*Sound, Inheritance.upcast(?*Sound, GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface));
    }
    

    pub fn getDuration(self: *Self) i32 {
        _ = &amp;self;
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
