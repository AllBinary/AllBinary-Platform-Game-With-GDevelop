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
<xsl:choose>
<xsl:when test="$index=0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes";
    base: SpecialAnimation = undefined,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    layoutNameList: ?*BasicArrayList = null,
    layoutGDNodeList: ?*BasicArrayList = null,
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
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.layoutNameList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.layoutGDNodeList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance)));
    }
    

    pub fn createSpecialAnimationImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationGDResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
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
            const imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.call(this, "createSpecialAnimationImageResources", .{  }));
            const resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.call(this, "createSpecialAnimationGDResources", .{  }));
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(this.layoutNameList.?, "add", .{ String.literal("</xsl:text><xsl:value-of select="/game/externalLayouts[1]/name"/><xsl:text>") });
            _ = Inheritance.call(this.layoutGDNodeList.?, "add", .{ Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="/game/externalLayouts[1]/name"/><xsl:text>GDNode").* });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(this.layoutNameList.?, "add", .{ String.literal("</xsl:text><xsl:value-of select="/game/externalLayouts[2]/name"/><xsl:text>") });
            _ = Inheritance.call(this.layoutGDNodeList.?, "add", .{ Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="/game/externalLayouts[2]/name"/><xsl:text>GDNode").* });
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes";
    base: SpecialAnimation = undefined,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    layoutNameList: ?*BasicArrayList = null,
    layoutGDNodeList: ?*BasicArrayList = null,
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
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.layoutNameList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.layoutGDNodeList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance)));
    }
    

    pub fn createSpecialAnimationImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationGDResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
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
            const imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.call(this, "createSpecialAnimationImageResources", .{  })); _ = imageResources;
            const resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.call(this, "createSpecialAnimationGDResources", .{  })); _ = resources;
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
