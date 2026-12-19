<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>//objectsGroupsAsString=,Enemy,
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
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalAction name=Phase1
pub const GD0SpecialAnimationExternalActionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes";
    base: SpecialAnimation = undefined,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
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
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N67105: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N67105 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
    }
    

    pub fn getInstance() ?*GD0SpecialAnimationExternalActionGDNodes {
        Self.jclinit();
        if (Object.same(GD0SpecialAnimationExternalActionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0SpecialAnimationExternalActionGDNodes.instance = Inheritance.upcast(@TypeOf(GD0SpecialAnimationExternalActionGDNodes.instance), GD0SpecialAnimationExternalActionGDNodes.create());
        }
        return Inheritance.upcast(?*GD0SpecialAnimationExternalActionGDNodes, Inheritance.upcast(?*GD0SpecialAnimationExternalActionGDNodes, Inheritance.cast(?*GD0SpecialAnimationExternalActionGDNodes, GD0SpecialAnimationExternalActionGDNodes.instance)));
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
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD0LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>//objectsGroupsAsString=,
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
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalAction name=Title
pub const GD1SpecialAnimationExternalActionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes";
    base: SpecialAnimation = undefined,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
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
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N67105: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N67105 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
    }
    

    pub fn getInstance() ?*GD1SpecialAnimationExternalActionGDNodes {
        Self.jclinit();
        if (Object.same(GD1SpecialAnimationExternalActionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1SpecialAnimationExternalActionGDNodes.instance = Inheritance.upcast(@TypeOf(GD1SpecialAnimationExternalActionGDNodes.instance), GD1SpecialAnimationExternalActionGDNodes.create());
        }
        return Inheritance.upcast(?*GD1SpecialAnimationExternalActionGDNodes, Inheritance.upcast(?*GD1SpecialAnimationExternalActionGDNodes, Inheritance.cast(?*GD1SpecialAnimationExternalActionGDNodes, GD1SpecialAnimationExternalActionGDNodes.instance)));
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
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD1LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
