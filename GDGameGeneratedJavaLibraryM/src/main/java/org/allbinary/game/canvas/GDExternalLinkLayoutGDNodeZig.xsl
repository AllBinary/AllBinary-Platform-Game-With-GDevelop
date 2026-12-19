<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[position()=$external+1]">
<xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/>
<xsl:text>//externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text>// Generated Code Do Not Modify
</xsl:text><xsl:text>// package org.allbinary.game.canvas
</xsl:text><xsl:text>
</xsl:text><xsl:text>const std = @import("std");
</xsl:text><xsl:text>const allocator = std.heap.page_allocator;
</xsl:text><xsl:text>const String = @import("java/lang/String.zig").String;
</xsl:text><xsl:text>const Object = @import("java/lang/Object.zig").Object;
</xsl:text><xsl:text>const Inheritance = @import("zig/Inheritance.zig");
</xsl:text><xsl:text>// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
</xsl:text><xsl:text>const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
</xsl:text><xsl:text>const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
</xsl:text><xsl:text>const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
</xsl:text><xsl:text>const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
</xsl:text><xsl:text>const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
</xsl:text><xsl:text>const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
</xsl:text><xsl:text>const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
</xsl:text><xsl:text>const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
</xsl:text><xsl:text>const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
</xsl:text><xsl:text>const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
</xsl:text><xsl:text>const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
</xsl:text><xsl:text>const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
</xsl:text><xsl:text>const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
</xsl:text><xsl:text>const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
</xsl:text><xsl:text>const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
</xsl:text><xsl:text>const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
</xsl:text><xsl:text>const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
</xsl:text><xsl:text>const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
</xsl:text><xsl:text>const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
</xsl:text><xsl:text>const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
</xsl:text><xsl:text>const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
</xsl:text><xsl:text>const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
</xsl:text><xsl:text>const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
</xsl:text><xsl:text>const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
</xsl:text><xsl:text>const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
</xsl:text><xsl:text>const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
</xsl:text><xsl:text>const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
</xsl:text><xsl:text>const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
</xsl:text><xsl:text>const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
</xsl:text><xsl:for-each select="instances"><xsl:text>const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance;
</xsl:text></xsl:for-each>
<xsl:text>const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
</xsl:text><xsl:text>const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
</xsl:text><xsl:text>const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
</xsl:text><xsl:text>const Exception = @import("java/lang/Exception.zig").Exception;
</xsl:text><xsl:text>const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;
</xsl:text><xsl:text>
</xsl:text><xsl:text>//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
</xsl:text><xsl:text>pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = struct {
</xsl:text><xsl:text>    const Self = @This();
</xsl:text><xsl:text>    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode";
</xsl:text><xsl:text>    pub const java_virtual = true;
</xsl:text><xsl:text>    jdynamic: ?Object = null,
</xsl:text><xsl:text>    logUtil: ?*LogUtil = null,
</xsl:text><xsl:text>    commonStrings: ?*CommonStrings = null,
</xsl:text><xsl:text>    stringUtil: ?*StringUtil = null,
</xsl:text><xsl:text>    nullUtil: ?*NullUtil = null,
</xsl:text><xsl:text>    arrayUtil: ?*ArrayUtil = null,
</xsl:text><xsl:text>    gdUtil: ?*GDUtil = null,
</xsl:text><xsl:text>    gameGlobals: ?*GDGameGlobals = null,
</xsl:text><xsl:text>    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
</xsl:text><xsl:text>    gdObjectsFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null,
</xsl:text><xsl:text>    var instance: ?Object = null;
</xsl:text><xsl:text>
</xsl:text><xsl:text>    // Static fields with runtime initializers: call staticInit once at startup
</xsl:text><xsl:text>    pub fn staticInit() void {
</xsl:text><xsl:text>        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>
</xsl:text><xsl:text>    var jclinit_state: u8 = 0;
</xsl:text><xsl:text>    pub fn jclinit() void {
</xsl:text><xsl:text>        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
</xsl:text><xsl:text>        Inheritance.classInitEnter();
</xsl:text><xsl:text>        if (jclinit_state != 0) {
</xsl:text><xsl:text>            Inheritance.classInitExit();
</xsl:text><xsl:text>            return;
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        jclinit_state = 1;
</xsl:text><xsl:text>        defer {
</xsl:text><xsl:text>            @atomicStore(u8, &amp;jclinit_state, 2, .release);
</xsl:text><xsl:text>            Inheritance.classInitExit();
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        staticInit();
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>
</xsl:text><xsl:text>    fn initFields(this: *Self) void {
</xsl:text><xsl:text>        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
</xsl:text><xsl:text>        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
</xsl:text><xsl:text>        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
</xsl:text><xsl:text>        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
</xsl:text><xsl:text>        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
</xsl:text><xsl:text>        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
</xsl:text><xsl:text>        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
</xsl:text><xsl:text>        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
</xsl:text><xsl:text>        this.gdObjectsFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance());
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>
</xsl:text><xsl:text>    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode {
</xsl:text><xsl:text>        Self.jclinit();
</xsl:text><xsl:text>        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.create());
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance)));
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>
</xsl:text><xsl:text>    pub fn create() *Self {
</xsl:text><xsl:text>        Self.jclinit();
</xsl:text><xsl:text>        const this = allocator.create(Self) catch unreachable;
</xsl:text><xsl:text>        this.* = .{};
</xsl:text><xsl:text>        Inheritance.setDynamic(this);
</xsl:text><xsl:text>        this.jinit();
</xsl:text><xsl:text>        return this;
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>
</xsl:text><xsl:text>    pub fn jinit(this: *Self) void {
</xsl:text><xsl:text>        _ = &amp;this;
</xsl:text><xsl:text>        this.initFields();
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>
</xsl:text><xsl:text>    pub fn init(self: *Self, imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) void {
</xsl:text><xsl:text>        _ = imageResources;
</xsl:text><xsl:text>        _ = resources;
</xsl:text><xsl:text>        { // try
</xsl:text><xsl:text>            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
</xsl:text><xsl:text>            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
</xsl:text><xsl:text>            const scaleLayout: i32 = 1; _ = scaleLayout;
</xsl:text><xsl:text>            const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
</xsl:text><xsl:text>            if (!Object.isNull(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>").*)])) {
</xsl:text><xsl:text>                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id"/><xsl:text>") }; break :exception error.RuntimeException; }});
</xsl:text><xsl:text>            }
</xsl:text><xsl:text>            const NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous1.create(self, </xsl:text><xsl:value-of select="$id"/><xsl:text>));
</xsl:text><xsl:text>            Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>);
</xsl:text><xsl:text>            Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode").*), NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>);
</xsl:text><xsl:text>            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        // catch (Exception e):
</xsl:text><xsl:text>//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").*, e });
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>
</xsl:text><xsl:text>    // Java anonymous class body: new GDNode() { ... }
</xsl:text><xsl:text>    pub const Anonymous1 = struct {
</xsl:text><xsl:text>        const Self1 = @This();
</xsl:text><xsl:text>        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode$1";
</xsl:text><xsl:text>        base: GDNode = undefined,
</xsl:text><xsl:text>        jouter: ?*Self = null,
</xsl:text><xsl:text>        imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null,
</xsl:text><xsl:text>        resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null,
</xsl:text><xsl:text>        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>: ?*String = null,
</xsl:text><xsl:text>
</xsl:text><xsl:text>        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
</xsl:text><xsl:text>            const this = allocator.create(Self1) catch unreachable;
</xsl:text><xsl:text>            this.* = .{};
</xsl:text><xsl:text>            this.jouter = jouter;
</xsl:text><xsl:text>            Inheritance.setDynamic(this);
</xsl:text><xsl:text>            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
</xsl:text><xsl:text>            const self = jouter.?;
</xsl:text><xsl:text>            _ = &amp;self;
</xsl:text><xsl:text>            this.imageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance());
</xsl:text><xsl:text>            this.resources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance());
</xsl:text><xsl:text>            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable=");
</xsl:text><xsl:text>            Inheritance.bindOverrides(this);
</xsl:text><xsl:text>            return this;
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>                
</xsl:text><xsl:text>
</xsl:text><xsl:text>                // throws Exception
</xsl:text><xsl:text>                pub fn process(jself: *Self1) bool {
</xsl:text><xsl:text>                    const self = jself.jouter.?;
</xsl:text><xsl:text>                    _ = &amp;self;
</xsl:text><xsl:text>                    _ = &amp;jself;
</xsl:text><xsl:text>                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(jself.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>, String.literal("</xsl:text><xsl:value-of select="name"/><xsl:text>")), self, Inheritance.fieldPointer(self.commonStrings.?, "PROCESS").* });
</xsl:text><xsl:for-each select="instances"><xsl:text>                    _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance().?, "init", .{ jself.imageResources, jself.resources });
</xsl:text></xsl:for-each>
<xsl:text>                    return true;
</xsl:text><xsl:text>                }
</xsl:text><xsl:text>    };
</xsl:text><xsl:text>};
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
