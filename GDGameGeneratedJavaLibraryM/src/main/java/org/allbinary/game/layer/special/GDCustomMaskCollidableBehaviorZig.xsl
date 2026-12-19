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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const CollidableBaseBehavior = @import("org/allbinary/game/collision/CollidableBaseBehavior.zig").CollidableBaseBehavior;
const CollidableInterfaceCompositeInterface = @import("org/allbinary/game/collision/CollidableInterfaceCompositeInterface.zig").CollidableInterfaceCompositeInterface;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupInterface = @import("org/allbinary/game/identification/GroupInterface.zig").GroupInterface;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorSetUtil = @import("org/allbinary/graphics/color/BasicColorSetUtil.zig").BasicColorSetUtil;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const GDConditionWithGroupActions = CollidableBaseBehavior.GDConditionWithGroupActions;
const CollidableDestroyableDamageableLayer = CollidableBaseBehavior.CollidableDestroyableDamageableLayer;
const TempGameLayerUtil = CollidableBaseBehavior.TempGameLayerUtil;
const GDCustomCollidableBehavior = @import("org/allbinary/game/layer/special/GDCustomCollidableBehavior.zig").GDCustomCollidableBehavior;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDCustomMaskCollidableBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior";
    pub const java_numeric_methods = .{ .{ "isCollision2", "isCollision2" }, };
    base: CollidableBaseBehavior = undefined,
    stringUtil: ?*StringUtil = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    conditionWIthGroupActions: ?*GDConditionWithGroupActions = null,
    COLLISION_MASK_COLOR: ?*BasicColor = null,
    basicColorUtil: ?*BasicColorSetUtil = null,

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        
        this.COLLISION_MASK_COLOR = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").*);
        this.basicColorUtil = Inheritance.upcast(?*BasicColorSetUtil, BasicColorSetUtil.getInstance());
    }
    

    pub fn create2(collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(collidableBehavior, collidable);
        return this;
    }

    pub fn jinit2(this: *Self, collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create1", .{ collidable });
        this.initFields();
        this.conditionWIthGroupActions = collidableBehavior;
        Inheritance.bindOverrides(this);
    }
    

    pub fn update(self: *Self) void {
        std.debug.panic("{any}", .{exception: { _ = .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "NOT_IMPLEMENTED").* }; break :exception error.RuntimeException; }});
    }
    

    pub fn isCollision(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) bool {
        if (Object.same(ownerLayer, collisionLayer)) {
            return false;
        }
        const gameGlobals: ?*GDGameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance()); _ = gameGlobals;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, (Inheritance.cast(?*GDCustomGameLayer, collisionLayer)));
        const collisionMaskCustomGameLayer2: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, ownerLayer));
        const frame: i32 = Inheritance.call(Inheritance.call(collisionMaskCustomGameLayer2.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
        const ownerMaskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(collisionMaskCustomGameLayer2.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(collisionMaskCustomGameLayer2.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
        const ownerMaskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(ownerMaskRectangle.?, "getPoint", .{  }));
        const ownerViewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(ownerLayer.?, "getViewPosition", .{  }));
        const ownerViewX: i32 = Inheritance.call(ownerViewPosition.?, "getX", .{  });
        const ownerViewY: i32 = Inheritance.call(ownerViewPosition.?, "getY", .{  });
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(customGameLayer.?, "getViewPosition", .{  }));
        const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
        const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
        if (Inheritance.call(customGameLayer.?, "hasCollisionMask", .{  })) {
            const frame2: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
            const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame2)]);
            const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(maskRectangle.?, "getPoint", .{  }));
            return Inheritance.call(self.rectangleCollisionUtil.?, "isCollision", .{ ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.plus(ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), Inheritance.call(ownerMaskRectangle.?, "getWidth", .{  })), Inheritance.plus(ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.call(ownerMaskRectangle.?, "getHeight", .{  })), viewX + Inheritance.call(maskPoint.?, "getX", .{  }), viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.plus(viewX + Inheritance.call(maskPoint.?, "getX", .{  }), Inheritance.call(maskRectangle.?, "getWidth", .{  })), Inheritance.plus(viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.call(maskRectangle.?, "getHeight", .{  })) });
        } else {
            return Inheritance.call(self.rectangleCollisionUtil.?, "isCollision", .{ ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.plus(ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), Inheritance.call(ownerMaskRectangle.?, "getWidth", .{  })), Inheritance.plus(ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.call(ownerMaskRectangle.?, "getHeight", .{  })), viewX, viewY, viewX + Inheritance.call(customGameLayer.?, "getWidth", .{  }), viewY + Inheritance.call(customGameLayer.?, "getHeight", .{  }) });
        }
    }
    

    pub fn isCollision2(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) bool {
        if (Object.same(ownerLayer, collisionLayer)) {
            return false;
        }
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, (Inheritance.cast(?*GDCustomGameLayer, collisionLayer)));
        if (Inheritance.call(Inheritance.fieldPointer((Inheritance.cast(?*GDCustomCollidableBehavior, Inheritance.call(customGameLayer.?, "getCollidableInferface", .{  }))).?.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "size", .{  }) &gt; 0) {
            if (!Object.same(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(collisionLayer.?, "getGroupInterface", .{  })[@intCast(0)])) {
                const collisionMackCustomGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, ownerLayer));
                const frame: i32 = Inheritance.call(Inheritance.call(collisionMackCustomGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
                const ownerMaskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(collisionMackCustomGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(collisionMackCustomGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
                const ownerMaskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(ownerMaskRectangle.?, "getPoint", .{  }));
                const ownerViewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(ownerLayer.?, "getViewPosition", .{  }));
                const ownerViewX: i32 = Inheritance.call(ownerViewPosition.?, "getX", .{  });
                const ownerViewY: i32 = Inheritance.call(ownerViewPosition.?, "getY", .{  });
                const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(customGameLayer.?, "getViewPosition", .{  }));
                const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
                const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
                if (Inheritance.call(customGameLayer.?, "hasCollisionMask", .{  })) {
                    const frame2: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
                    const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame2)]);
                    const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(maskRectangle.?, "getPoint", .{  }));
                    return Inheritance.call(self.rectangleCollisionUtil.?, "isCollision", .{ ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.plus(ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), Inheritance.call(ownerMaskRectangle.?, "getWidth", .{  })), Inheritance.plus(ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.call(ownerMaskRectangle.?, "getHeight", .{  })), viewX + Inheritance.call(maskPoint.?, "getX", .{  }), viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.plus(viewX + Inheritance.call(maskPoint.?, "getX", .{  }), Inheritance.call(maskRectangle.?, "getWidth", .{  })), Inheritance.plus(viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.call(maskRectangle.?, "getHeight", .{  })) });
                } else {
                    return Inheritance.call(self.rectangleCollisionUtil.?, "isCollision", .{ ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.plus(ownerViewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), Inheritance.call(ownerMaskRectangle.?, "getWidth", .{  })), Inheritance.plus(ownerViewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.call(ownerMaskRectangle.?, "getHeight", .{  })), viewX, viewY, viewX + Inheritance.call(customGameLayer.?, "getWidth", .{  }), viewY + Inheritance.call(customGameLayer.?, "getHeight", .{  }) });
                }
            }
        } else {
        }
        return false;
    }
    

    // throws Exception
    pub fn collide(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) void {
        if (Inheritance.call((Inheritance.cast(?*CollidableDestroyableDamageableLayer, collisionLayer)).?, "isDestroyed", .{  })) {
            return;
        }
        if (Inheritance.call((Inheritance.cast(?*CollidableDestroyableDamageableLayer, ownerLayer)).?, "isDestroyed", .{  })) {
            return;
        }
        if (Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "size", .{  }) &gt; 0) {
            const groupInterfaceArray: []?*Group = Inheritance.call(collisionLayer.?, "getGroupInterface", .{  });
            const size: i32 = @as(i32, @intCast(groupInterfaceArray.len));
            var indexOfGroup: i32 = 0;
            var node: ?*GDNode = null;
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                indexOfGroup = Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "indexOf", .{ groupInterfaceArray[@intCast(index)] });
                if (indexOfGroup &gt;= 0) {
                    node = Inheritance.upcast(@TypeOf(node), (Inheritance.cast(?*GDNode, Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "actionForGroupsList").*.?, "get", .{ indexOfGroup }))));
                    if (true) {
                        std.debug.panic("{any}", .{error.RuntimeException});
                    }
                    const tempGameLayerUtil: ?*TempGameLayerUtil = Inheritance.upcast(?*TempGameLayerUtil, TempGameLayerUtil.getInstance());
                    _ = Inheritance.call(tempGameLayerUtil.?, "clear", .{  });
                    Inheritance.fieldPointer(tempGameLayerUtil.?, "gameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(tempGameLayerUtil.?, "gameLayerArray").*[@intCast(0)]), ownerLayer);
                    Inheritance.fieldPointer(tempGameLayerUtil.?, "gameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(tempGameLayerUtil.?, "gameLayerArray").*[@intCast(1)]), collisionLayer);
                    _ = Inheritance.call(tempGameLayerUtil.?, "clear2", .{  });
                }
                }
            }
        } else {
        }
    }
    

    pub fn isCollisionInterface(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collidableInterfaceCompositeInterface: ?*CollidableInterfaceCompositeInterface) bool {
        _ = ownerLayer;
        _ = collidableInterfaceCompositeInterface;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ String.literal("No Longer Used"), self });
        return false;
    }
    

    // throws Exception
    pub fn collideInterface(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collidableInterfaceCompositeInterface: ?*CollidableInterfaceCompositeInterface) void {
        _ = ownerLayer;
        _ = collidableInterfaceCompositeInterface;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ String.literal("No Longer Used"), self });
    }
    

    pub fn paint(self: *Self, ownerLayer: ?*CollidableCompositeLayer, graphics: ?*Graphics) void {
        { // try
            const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, ownerLayer));
            const frame: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
            const ownerMaskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
            const ownerMaskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(ownerMaskRectangle.?, "getPoint", .{  }));
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(ownerLayer.?, "getViewPosition", .{  }));
            const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
            const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
            _ = Inheritance.call(self.basicColorUtil.?, "setBasicColorP", .{ graphics, self.COLLISION_MASK_COLOR });
            _ = Inheritance.call(graphics.?, "drawRect", .{ viewX + Inheritance.call(ownerMaskPoint.?, "getX", .{  }), viewY + Inheritance.call(ownerMaskPoint.?, "getY", .{  }), Inheritance.call(ownerMaskRectangle.?, "getWidth", .{  }), Inheritance.call(ownerMaskRectangle.?, "getHeight", .{  }) });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, Inheritance.call(ownerLayer.?, "getName", .{  })), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
    }
    

    pub fn toString(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer, stringBuilder: ?*StringMaker) ?*String {
        var size: i32 = @as(i32, @intCast(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  }).len));
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.call(self.stringUtil.?, "toString", .{ Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(index)] }) });
            }
        }
        _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal(" != ") });
        size = @as(i32, @intCast(Inheritance.call(collisionLayer.?, "getGroupInterface", .{  }).len));
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.call(self.stringUtil.?, "toString", .{ Inheritance.call(collisionLayer.?, "getGroupInterface", .{  })[@intCast(index)] }) });
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuilder)));
    }
};</xsl:text></xsl:template>
</xsl:stylesheet>
