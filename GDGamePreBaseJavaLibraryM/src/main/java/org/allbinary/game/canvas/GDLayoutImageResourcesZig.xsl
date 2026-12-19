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
<xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources;
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const PlatformAssetManager = @import("org/allbinary/logic/system/PlatformAssetManager.zig").PlatformAssetManager;
const ImageCopyUtil = @import("org/allbinary/media/image/ImageCopyUtil.zig").ImageCopyUtil;
const ImageScaleUtil = @import("org/allbinary/media/image/ImageScaleUtil.zig").ImageScaleUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources";
    base: SpecialAnimation = undefined,
    imageCopyUtil: ?*ImageCopyUtil = null,
    imageScaleUtil: ?*ImageScaleUtil = null,
    imageCache: ?*ImageCache = null,
    gdResources: ?*GDResources = null,
    platformAssetManager: ?*PlatformAssetManager = null,
    animationInterfaceFactoryInterfaceFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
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
        this.imageCopyUtil = Inheritance.upcast(?*ImageCopyUtil, ImageCopyUtil.getInstance());
        this.imageScaleUtil = Inheritance.upcast(?*ImageScaleUtil, ImageScaleUtil.getInstance());
        this.imageCache = Inheritance.upcast(?*ImageCache, ImageCacheFactory.getInstance());
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.platformAssetManager = Inheritance.upcast(?*PlatformAssetManager, PlatformAssetManager.getInstance());
        this.animationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance());
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    }
    

    // throws Exception
    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance)));
    }
    

    pub fn getEnemyWidth(self: *Self, createIndex: i32) i32 {
        return Inheritance.number(i32, (Inheritance.call((Inheritance.cast([]?*Image, Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList.?, "get", .{ createIndex })))[@intCast(0)].?, "getWidth", .{  })));
    }
    

    pub fn getEnemyHeight(self: *Self, createIndex: i32) i32 {
        return Inheritance.number(i32, (Inheritance.call((Inheritance.cast([]?*Image, Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList.?, "get", .{ createIndex })))[@intCast(0)].?, "getHeight", .{  })));
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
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
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        const hashTable: ?*ABHashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(this.imageCache.?, "getHashtableP", .{  }));
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
        const size: i32 = 0; _ = size;
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "A18_25_SPACE_</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>S_05").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "A18_25_SPACE_</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>S_29").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "A18_25_SPACE_</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>S_44").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "PLAYER_18_25_SPACE_</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>S_46").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "BG_2").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "LASER").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "SPACESTATION_002").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>ImageArrayList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray });
        Inheritance.bindOverrides(this);
    }
    

    pub fn validateSprites(self: *Self, name: ?*String, resourceArray: []?*String, imageArray: []?*Image) void {
        _ = resourceArray;
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const size: i32 = @as(i32, @intCast(imageArray.len));
        var image: ?*Image = null;
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            image = Inheritance.upcast(@TypeOf(image), imageArray[@intCast(index)]);
            if (Inheritance.arithmetic(.greater, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) and @rem(Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) != 0) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "appendint", .{ index }).?, "append", .{ name }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getWidth", .{  })) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getHeight", .{  })) }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, error.Exception });
            }
            }
        }
    }
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources;
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const PlatformAssetManager = @import("org/allbinary/logic/system/PlatformAssetManager.zig").PlatformAssetManager;
const ImageCopyUtil = @import("org/allbinary/media/image/ImageCopyUtil.zig").ImageCopyUtil;
const ImageScaleUtil = @import("org/allbinary/media/image/ImageScaleUtil.zig").ImageScaleUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources";
    base: SpecialAnimation = undefined,
    imageCopyUtil: ?*ImageCopyUtil = null,
    imageScaleUtil: ?*ImageScaleUtil = null,
    imageCache: ?*ImageCache = null,
    gdResources: ?*GDResources = null,
    platformAssetManager: ?*PlatformAssetManager = null,
    animationInterfaceFactoryInterfaceFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray: []?*Image = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray: []?*String = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle: ?*Rectangle = null,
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
        this.imageCopyUtil = Inheritance.upcast(?*ImageCopyUtil, ImageCopyUtil.getInstance());
        this.imageScaleUtil = Inheritance.upcast(?*ImageScaleUtil, ImageScaleUtil.getInstance());
        this.imageCache = Inheritance.upcast(?*ImageCache, ImageCacheFactory.getInstance());
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.platformAssetManager = Inheritance.upcast(?*PlatformAssetManager, PlatformAssetManager.getInstance());
        this.animationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance());
        
        
        
        
        
        
        
    }
    

    // throws Exception
    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance)));
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Width(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getWidth", .{  });
    }
    

    pub fn </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Height(self: *Self, index: i32) i32 {
        return Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(index)].?, "getHeight", .{  });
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
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        const hashTable: ?*ABHashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(this.imageCache.?, "getHashtableP", .{  }));
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
        const size: i32 = 0; _ = size;
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray), (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gdResources.?, "BG_2").*) }) catch unreachable));
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Image0: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(this.imageCache.?, "getWithKey", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ResourceArray[@intCast(0)] }));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray), (allocator.dupe(?*Image, &amp;[_]?*Image{ Inheritance.upcast(?*Image, </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Image0) }) catch unreachable));
        _ = Inheritance.call(hashTable.?, "put", .{ Inheritance.fieldPointer(this.animationInterfaceFactoryInterfaceFactory.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME").*, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray });
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(pointFactory.?, "ZERO_ZERO").*, 0, 0 });
        Inheritance.bindOverrides(this);
    }
    

    pub fn validateSprites(self: *Self, name: ?*String, resourceArray: []?*String, imageArray: []?*Image) void {
        _ = resourceArray;
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const size: i32 = @as(i32, @intCast(imageArray.len));
        var image: ?*Image = null;
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            image = Inheritance.upcast(@TypeOf(image), imageArray[@intCast(index)]);
            if (Inheritance.arithmetic(.greater, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) and @rem(Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) != 0) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "appendint", .{ index }).?, "append", .{ name }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getWidth", .{  })) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getHeight", .{  })) }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, error.Exception });
            }
            }
        }
    }
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
