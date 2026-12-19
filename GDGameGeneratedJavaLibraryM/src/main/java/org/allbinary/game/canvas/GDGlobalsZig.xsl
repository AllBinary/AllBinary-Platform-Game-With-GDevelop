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
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const CustomTextAnimation = @import("org/allbinary/animation/text/CustomTextAnimation.zig").CustomTextAnimation;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GDGameLayerStrings = @import("org/allbinary/game/layer/GDGameLayerStrings.zig").GDGameLayerStrings;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const DestroyOutsideBehavior = @import("org/allbinary/game/layer/behavior/DestroyOutsideBehavior.zig").DestroyOutsideBehavior;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const HighScoresHelper2 = @import("org/allbinary/game/score/HighScoresHelper2.zig").HighScoresHelper2;
const HighScoresHelperBase = @import("org/allbinary/game/score/HighScoresHelperBase.zig").HighScoresHelperBase;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const </xsl:text><xsl:value-of select="/game/layouts[1]/objects[16]/name"/><xsl:text>MotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/</xsl:text><xsl:value-of select="/game/layouts[1]/objects[16]/name"/><xsl:text>MotionGestureEventListener.zig").</xsl:text><xsl:value-of select="/game/layouts[1]/objects[16]/name"/><xsl:text>MotionGestureEventListener;
const GDMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.zig").GDMotionGestureEventListener;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LayerManagerEvent = @import("org/allbinary/layer/event/LayerManagerEvent.zig").LayerManagerEvent;
const LayerManagerEventHandler = @import("org/allbinary/layer/event/LayerManagerEventHandler.zig").LayerManagerEventHandler;
const LayerManagerEventListener = @import("org/allbinary/layer/event/LayerManagerEventListener.zig").LayerManagerEventListener;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
pub const GDGameGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameGlobals";
    base: GDGlobals = undefined,
    logUtil: ?*LogUtil = null,
    stringUtil: ?*StringUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    gameLayerStrings: ?*GDGameLayerStrings = null,
    highScoresHelper: ?*HighScoresHelperBase = null,
</xsl:text><xsl:for-each select="$nodes"><xsl:text>    </xsl:text><xsl:if test="self::parameters">PARAM_</xsl:if>NODE_<xsl:value-of select="number(substring(generate-id(),2))-65536"/><xsl:text>: i32 = 0,
</xsl:text></xsl:for-each><xsl:text>    MAX_NODES: i32 = 0,
    nodeArray: []?*GDNode = &amp;.{},
    channelSoundArray: []?*BasicArrayList = &amp;.{},
    SPRITE: ?*String = null,
    TEXTOBJECT__TEXT: ?*String = null,
    eventListenerInterfaceLastPoint: ?*GDMotionGestureEventListener = null,
    </xsl:text><xsl:value-of select="/game/variables[1]/name"/><xsl:text>: i64 = 0,
    </xsl:text><xsl:value-of select="/game/variables[2]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="/game/variables[3]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="/game/variables[4]/name"/><xsl:text>: i64 = 0,
    </xsl:text><xsl:value-of select="/game/variables[5]/name"/><xsl:text>: ?*String = null,
    </xsl:text><xsl:value-of select="/game/variables[6]/name"/><xsl:text>: ?*String = null,
    </xsl:text><xsl:value-of select="/game/variables[7]/name"/><xsl:text>: ?*String = null,
    tempGameLayerArray: []?*GDGameLayer = &amp;.{},
    creationIndex: []i32 = &amp;.{},
    layerManagerEventListener: ?*LayerManagerEventListener = null,
    var instance: ?*GDGameGlobals = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDGameGlobals.create();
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
        Inheritance.clinit(GDGlobals);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.gameLayerStrings = Inheritance.upcast(?*GDGameLayerStrings, GDGameLayerStrings.getInstance());
        this.highScoresHelper = Inheritance.upcast(?*HighScoresHelperBase, HighScoresHelper2.create());
</xsl:text><xsl:for-each select="$nodes"><xsl:text>        this.</xsl:text><xsl:if test="self::parameters">PARAM_</xsl:if>NODE_<xsl:value-of select="number(substring(generate-id(),2))-65536"/><xsl:text> = </xsl:text><xsl:value-of select="position()-1"/><xsl:text>;
</xsl:text></xsl:for-each><xsl:text>        this.MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>;
        this.nodeArray = array_N93140: { const array_N93140_array = Inheritance.allocateArray(?*GDNode, @intCast(this.MAX_NODES)) catch unreachable; @memset(array_N93140_array, null); break :array_N93140 array_N93140_array; };
        this.channelSoundArray = array_N93209: { const array_N93209_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(16)) catch unreachable; @memset(array_N93209_array, null); break :array_N93209 array_N93209_array; };
        this.SPRITE = String.literal("Sprite");
        this.TEXTOBJECT__TEXT = String.literal("TextObject::Text");
        this.eventListenerInterfaceLastPoint = Inheritance.upcast(?*GDMotionGestureEventListener, (jclinit_N93351: { Inheritance.clinit(GDMotionGestureEventListener); break :jclinit_N93351 Inheritance.Declaring(GDMotionGestureEventListener, "NULL_GD_MOTION_GESTURE_EVENT_LISTENER").NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }));
        this.</xsl:text><xsl:value-of select="/game/variables[1]/name"/><xsl:text> = </xsl:text><xsl:value-of select="/game/variables[1]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="/game/variables[2]/name"/><xsl:text> = </xsl:text><xsl:value-of select="/game/variables[2]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="/game/variables[3]/name"/><xsl:text> = </xsl:text><xsl:value-of select="/game/variables[3]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="/game/variables[4]/name"/><xsl:text> = Inheritance.number(i64, </xsl:text><xsl:value-of select="/game/variables[4]/value"/><xsl:text>);
        this.</xsl:text><xsl:value-of select="/game/variables[5]/name"/><xsl:text> = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.</xsl:text><xsl:value-of select="/game/variables[6]/name"/><xsl:text> = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.</xsl:text><xsl:value-of select="/game/variables[7]/name"/><xsl:text> = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.tempGameLayerArray = array_N93705: { const array_N93705_array = Inheritance.allocateArray(?*GDGameLayer, @intCast(</xsl:text><xsl:value-of select="2*$count+1"/><xsl:text>)) catch unreachable; @memset(array_N93705_array, null); break :array_N93705 array_N93705_array; };
        this.creationIndex = array_N93767: { const array_N93767_array = Inheritance.allocateArray(i32, @intCast(</xsl:text><xsl:value-of select="$count+1"/><xsl:text>)) catch unreachable; @memset(array_N93767_array, 0); break :array_N93767 array_N93767_array; };
        
    }
    

    pub fn getInstance() ?*GDGameGlobals {
        Self.jclinit();
        return Inheritance.upcast(?*GDGameGlobals, Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.instance));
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
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const size: i32 = @as(i32, @intCast(this.channelSoundArray.len));
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            this.channelSoundArray[@intCast(index)] = Inheritance.upcast(@TypeOf(this.channelSoundArray[@intCast(index)]), BasicArrayListD.create());
            }
        }
        const layerManagerEventHandler: ?*LayerManagerEventHandler = Inheritance.upcast(?*LayerManagerEventHandler, LayerManagerEventHandler.getInstance());
        // Java local class GlobalsLayerManagerEventListener is declared with the class
        this.layerManagerEventListener = Inheritance.upcast(@TypeOf(this.layerManagerEventListener), Inheritance.createInner(GlobalsLayerManagerEventListener, "create1", .{ this }, this));
        _ = Inheritance.call(layerManagerEventHandler.?, "addListener", .{ this.layerManagerEventListener });
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    pub fn layerManagerEventListenerRemove(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        _ = layerInterface;
        _ = &amp;self;
    }
    

    pub fn reset(self: *Self) void {
        _ = &amp;self;
    }
    

    pub fn VariableString(self: *Self, string: ?*String) ?*String {
        _ = &amp;self;
        return Inheritance.upcast(?*String, string);
    }

            const GlobalsLayerManagerEventListener = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.GlobalsLayerManagerEventListener";
            base: LayerManagerEventListener = undefined,
            jouter: ?*Self = null,
            gdGameGlobals: ?*GDGameGlobals = null,

    fn initFields(this: *Self1) void {
        _ = this;
                
    }
            

            pub fn create1(gdGameGlobals: ?*GDGameGlobals) *Self1 {
                const this = allocator.create(Self1) catch unreachable;
                this.* = .{};
                Inheritance.setDynamic(this);
                this.jinit1(gdGameGlobals);
                return this;
            }

            pub fn jinit1(this: *Self1, gdGameGlobals: ?*GDGameGlobals) void {
                _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
                this.initFields();
                this.gdGameGlobals = gdGameGlobals;
                Inheritance.bindOverrides(this);
            }
            

            // throws Exception
            pub fn onDeleteLayerManagerEvent(self: *Self1, layerManagerEvent: ?*LayerManagerEvent) void {
                const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(layerManagerEvent.?, "getLayerInterface", .{  }));
                _ = Inheritance.call(self.gdGameGlobals.?, "layerManagerEventListenerRemove", .{ layerInterface });
            }
        };
};</xsl:text></xsl:template>
</xsl:stylesheet>
