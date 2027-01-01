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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        
        JavaRc.store(&this.IS_COLLISION, String.literal("isCollision"));
    }
    

    pub fn create2(collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(collidableBehavior, collidable);
        return this;
    }

    pub fn jinit2(this: *Self, collidableBehavior: ?*GDConditionWithGroupActions, collidable: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ collidable }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.conditionWIthGroupActions, collidableBehavior);
        Inheritance.bindOverrides(this);
    }
    

    pub fn isCollision(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) bool {
        const JReturn_2 = bool;
        const gdWithAllBinaryCollidableBehavior: ?*GDWithAllBinaryCollidableBehavior = Inheritance.upcast(?*GDWithAllBinaryCollidableBehavior, ((Inheritance.jx(Inheritance.cast(?*GDWithAllBinaryCollidableBehavior, (Inheritance.jx((collisionLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getCollidableInferface()) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))));
        if (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((gdWithAllBinaryCollidableBehavior orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).conditionWIthGroupActions orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "groupWithActionsList").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).size()) orelse return Inheritance.none(JReturn_2)) > @as(i32, 0))) {
            if (!Object.same(JavaRc.rd((Inheritance.at((Inheritance.jx(Inheritance.call((ownerLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_2)), 0) orelse return Inheritance.none(JReturn_2)).*), JavaRc.rd((Inheritance.at((Inheritance.jx(Inheritance.call((collisionLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_2)), 0) orelse return Inheritance.none(JReturn_2)).*))) {
                if (!Object.same(ownerLayer, collisionLayer)) {
                    return self.base.isCollision(ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
    }
    

    // throws Exception
    pub fn collide(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) void {
        if ((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, collisionLayer)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
            return;
        }
        if ((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, ownerLayer)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
            return;
        }
        if (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.conditionWIthGroupActions orelse { Inheritance.raiseNull(); return; }), "groupWithActionsList").*) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) > @as(i32, 0))) {
            const groupInterfaceArray: []?*Group = (Inheritance.jx(Inheritance.call((collisionLayer orelse { Inheritance.raiseNull(); return; }), "getGroupInterface", .{  })) orelse return);
            const size: i32 = (Inheritance.arrayLength(groupInterfaceArray) orelse return);
            var indexOfGroup: i32 = 0;
            var node: ?*GDNode = null;
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N66913 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66913);
                indexOfGroup = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.conditionWIthGroupActions orelse { Inheritance.raiseNull(); return; }), "groupWithActionsList").*) orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ JavaRc.rd((Inheritance.at(groupInterfaceArray, index) orelse return).*) })) orelse return);
                if ((indexOfGroup >= @as(i32, 0))) {
                    node = JavaRc.hold(jrcl_N66913 - 1, Inheritance.upcast(@TypeOf(node), ((Inheritance.jx(Inheritance.cast(?*GDNode, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.conditionWIthGroupActions orelse { Inheritance.raiseNull(); return; }), "actionForGroupsList").*) orelse { Inheritance.raiseNull(); return; }).get(indexOfGroup)) orelse return))) orelse return))));
                    const tempGameLayerUtil: ?*TempGameLayerUtil = Inheritance.upcast(?*TempGameLayerUtil, (Inheritance.jx(TempGameLayerUtil.getInstance()) orelse return));
                    _ = (Inheritance.jx((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
                    JavaRc.store(&(Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }), "gameLayerArray").*), 0) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }), "gameLayerArray").*), 0) orelse return).*), ownerLayer));
                    JavaRc.store(&(Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }), "gameLayerArray").*), 1) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }), "gameLayerArray").*), 1) orelse return).*), collisionLayer));
                    _ = (Inheritance.jx(Inheritance.call((tempGameLayerUtil orelse { Inheritance.raiseNull(); return; }), "clear2", .{  })) orelse return);
                }
                }
            }
        } else {
        }
    }
    

    pub fn isCollisionInterface(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collidableInterfaceCompositeInterface: ?*CollidableInterfaceCompositeInterface) bool {
        _ = ownerLayer;
        _ = collidableInterfaceCompositeInterface;
        const JReturn_5 = bool;
        _ = (Inheritance.jx(Inheritance.callStatic(ForcedLogUtil, "log", .{ String.literal("No Longer Used"), self })) orelse return Inheritance.none(JReturn_5));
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
        const JReturn_7 = ?*String;
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, (Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_7)));
        var size: i32 = (Inheritance.arrayLength((Inheritance.jx(Inheritance.call((ownerLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_7))) orelse return Inheritance.none(JReturn_7));
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67967 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67967);
            _ = (Inheritance.jx(jcall_N67979: { const jcall_N67979_jo = stringBuilder; const jcall_N67979_ja = .{ (Inheritance.jx(jcall_N68006: { const jcall_N68006_jo = stringUtil; const jcall_N68006_ja = .{ JavaRc.rd((Inheritance.at((Inheritance.jx(Inheritance.call((ownerLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_7)), index) orelse return Inheritance.none(JReturn_7)).*) }; break :jcall_N68006 Inheritance.call((jcall_N68006_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "toString", jcall_N68006_ja); }) orelse return Inheritance.none(JReturn_7)) }; break :jcall_N67979 (jcall_N67979_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).append(jcall_N67979_ja[0]); }) orelse return Inheritance.none(JReturn_7));
            }
        }
        _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).append(String.literal(" != "))) orelse return Inheritance.none(JReturn_7));
        size = (Inheritance.arrayLength((Inheritance.jx(Inheritance.call((collisionLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_7))) orelse return Inheritance.none(JReturn_7));
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N68249 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68249);
            _ = (Inheritance.jx(jcall_N68261: { const jcall_N68261_jo = stringBuilder; const jcall_N68261_ja = .{ (Inheritance.jx(jcall_N68288: { const jcall_N68288_jo = stringUtil; const jcall_N68288_ja = .{ JavaRc.rd((Inheritance.at((Inheritance.jx(Inheritance.call((collisionLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getGroupInterface", .{  })) orelse return Inheritance.none(JReturn_7)), index) orelse return Inheritance.none(JReturn_7)).*) }; break :jcall_N68288 Inheritance.call((jcall_N68288_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "toString", jcall_N68288_ja); }) orelse return Inheritance.none(JReturn_7)) }; break :jcall_N68261 (jcall_N68261_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).append(jcall_N68261_ja[0]); }) orelse return Inheritance.none(JReturn_7));
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuilder)));
    }
};

