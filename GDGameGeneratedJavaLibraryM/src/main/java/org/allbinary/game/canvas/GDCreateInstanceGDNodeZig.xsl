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
<xsl:for-each select="$scene/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>//layoutIndex=</xsl:text><xsl:value-of select="$index"/><xsl:text>
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const </xsl:text><xsl:value-of select="name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="name"/><xsl:text>;

//CreateInstance name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    stringUtil: ?*StringUtil = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance());
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance)));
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
    

    pub fn init(self: *Self, imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) void {
</xsl:text><xsl:if test="number(width)!=0 and number(height)!=0"><xsl:text>        _ = imageResources;
</xsl:text></xsl:if><xsl:text>        { // try
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*);
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text> })</xsl:text></xsl:when><xsl:otherwise>1.0</xsl:otherwise></xsl:choose><xsl:text>; _ = scaleTouchButtons;
            const baseLayerScale: f32 = scale;
            const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
            const allBinaryGameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*);
            if (true) {
</xsl:text>
<xsl:choose>
<xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                const width: i32 = </xsl:text><xsl:value-of select="width"/><xsl:text>;
                const height: i32 = </xsl:text><xsl:value-of select="height"/><xsl:text>;
</xsl:text></xsl:when>
<xsl:otherwise><xsl:text>                const width: i32 = Inheritance.number(i32, Inheritance.call(Inheritance.fieldPointer(imageResources.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle").*.?, "getWidth", .{  }));
                const height: i32 = Inheritance.number(i32, Inheritance.call(Inheritance.fieldPointer(imageResources.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle").*.?, "getHeight", .{  }));
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                const customScale: f32 = 1.0;
                const tempX: f32 = </xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>Inheritance.number(f32, @as(f32, @floatFromInt(</xsl:text><xsl:value-of select="x"/><xsl:text>)))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale;
                const tempY: f32 = </xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>Inheritance.number(f32, @as(f32, @floatFromInt(</xsl:text><xsl:value-of select="y"/><xsl:text>)))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale;
                const </xsl:text><xsl:value-of select="name"/><xsl:text>X: i32 = @as(i32, @intFromFloat(tempX));
                const </xsl:text><xsl:value-of select="name"/><xsl:text>Y: i32 = @as(i32, @intFromFloat(tempY));
                if (Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                    _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList").*.?, "ensureCapacity", .{ 1 });
                }
                const </xsl:text><xsl:value-of select="name"/><xsl:text>: ?*</xsl:text><xsl:value-of select="name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="name"/><xsl:text>, Inheritance.call(Inheritance.fieldPointer(self.gdObjectsFactory.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory").*.?, "get", .{ width, height, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME").* })));
                _ = Inheritance.call(</xsl:text><xsl:value-of select="name"/><xsl:text>.?, "set", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text> });
                Inheritance.fieldPointer(</xsl:text><xsl:value-of select="name"/><xsl:text>.?, "customScale").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="name"/><xsl:text>.?, "customScale").*), customScale);
                const index: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                const stringBuilder: ?*StringMaker = StringMaker.create();
                const </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(resources.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory").*.?, "create_Method", .{ </xsl:text><xsl:value-of select="$index"/><xsl:text>, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME").* }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "appendint", .{ index }))), </xsl:text><xsl:value-of select="name"/><xsl:text>, scale, scale, (jclinit_N68394: { Inheritance.clinit(GDConditionWithGroupActions); break :jclinit_N68394 Inheritance.Declaring(GDConditionWithGroupActions, "NULL_GD_CONDITION_WITH_GROUP_ACTIONS").NULL_GD_CONDITION_WITH_GROUP_ACTIONS; }) }));
                _ = Inheritance.call(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList").*.?, "add", .{ </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer });
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "add", .{ </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer });
                _ = Inheritance.call(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.?, "updateGDObject", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").*, e });
    }
};

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
