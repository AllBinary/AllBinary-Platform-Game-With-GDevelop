//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollidableBaseBehavior = @import("org/allbinary/game/collision/CollidableBaseBehavior.zig").CollidableBaseBehavior;
const CollidableInterfaceCompositeInterface = @import("org/allbinary/game/collision/CollidableInterfaceCompositeInterface.zig").CollidableInterfaceCompositeInterface;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupInterface = @import("org/allbinary/game/identification/GroupInterface.zig").GroupInterface;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CollidableDestroyableDamageableLayer = CollidableBaseBehavior.CollidableDestroyableDamageableLayer;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDWithAllBinaryCollidableBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior";
    base: CollidableBaseBehavior = undefined,
    conditionWIthGroupActions: ?*GDConditionWithGroupActions = null,
    IS_COLLISION: ?*String = null,

    fn initFields(this: *Self) void {
        
        this.IS_COLLISION = String.literal("isCollision");
    }
    

    pub fn create2(collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(collidableBehavior, collidable);
        return this;
    }

    pub fn jinit2(this: *Self, collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ collidable });
        this.initFields();
        this.conditionWIthGroupActions = collidableBehavior;
        Inheritance.bindOverrides(this);
    }
    

    pub fn isCollision(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) bool {
        const gdWithAllBinaryCollidableBehavior: ?*GDWithAllBinaryCollidableBehavior = Inheritance.upcast(?*GDWithAllBinaryCollidableBehavior, (Inheritance.cast(?*GDWithAllBinaryCollidableBehavior, Inheritance.call(collisionLayer.?, "getCollidableInferface", .{  }))));
        if (Inheritance.call(Inheritance.fieldPointer(gdWithAllBinaryCollidableBehavior.?.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "size", .{  }) > 0) {
            if (!Object.same(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(collisionLayer.?, "getGroupInterface", .{  })[@intCast(0)])) {
                if (!Object.same(ownerLayer, collisionLayer)) {
                    return Inheritance.callSuper(&self.base, "isCollision", .{ ownerLayer, collisionLayer });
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
        if (Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "size", .{  }) > 0) {
            const groupInterfaceArray: []?*Group = Inheritance.call(collisionLayer.?, "getGroupInterface", .{  });
            const size: i32 = @as(i32, @intCast(groupInterfaceArray.len));
            var indexOfGroup: i32 = 0;
            var node: ?*GDNode = null;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                indexOfGroup = Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "groupWithActionsList").*.?, "indexOf", .{ groupInterfaceArray[@intCast(index)] });
                if (indexOfGroup >= 0) {
                    node = Inheritance.upcast(@TypeOf(node), (Inheritance.cast(?*GDNode, Inheritance.call(Inheritance.fieldPointer(self.conditionWIthGroupActions.?, "actionForGroupsList").*.?, "get", .{ indexOfGroup }))));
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
    

    pub fn toString(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer, stringBuilder: ?*StringMaker) ?*String {
        _ = &self;
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        var size: i32 = @as(i32, @intCast(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  }).len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(index)] }) });
            }
        }
        _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal(" != ") });
        size = @as(i32, @intCast(Inheritance.call(collisionLayer.?, "getGroupInterface", .{  }).len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(collisionLayer.?, "getGroupInterface", .{  })[@intCast(index)] }) });
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuilder)));
    }
};

