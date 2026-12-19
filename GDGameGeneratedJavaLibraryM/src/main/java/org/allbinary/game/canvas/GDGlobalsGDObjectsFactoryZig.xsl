<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:variable name="count" select="count(//objectsGroups | //objects)"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:template match="/game">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;

pub const GDGlobalsGDObjectsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    stringUtil: ?*StringUtil = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    var instance: ?*GDGlobalsGDObjectsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDGlobalsGDObjectsFactory.create();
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
    }
    

    pub fn getInstanceOrCreate() ?*GDGlobalsGDObjectsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDGlobalsGDObjectsFactory, Inheritance.upcast(?*GDGlobalsGDObjectsFactory, GDGlobalsGDObjectsFactory.instance));
    }
    

    pub fn getInstance() ?*GDGlobalsGDObjectsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDGlobalsGDObjectsFactory, Inheritance.upcast(?*GDGlobalsGDObjectsFactory, GDGlobalsGDObjectsFactory.instance));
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
    //ObjectsGroups - GDObject
    pub const </xsl:text><xsl:value-of select="/game/layouts[1]/objectsGroups[1]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="/game/layouts[1]/objectsGroups[1]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn create4(width: i32, height: i32, name: ?*String, @"type": ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit4(width, height, name, @"type");
            return this;
        }

        pub fn jinit4(this: *Self1, width: i32, height: i32, name: ?*String, @"type": ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, @"type" });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
    };
};</xsl:text></xsl:template>
</xsl:stylesheet>
