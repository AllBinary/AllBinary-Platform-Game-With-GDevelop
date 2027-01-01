// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Per-emitter history in update frames, independent of render frequency. 
pub const GDShadowClones = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDShadowClones";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    owner: ?*GDGameLayer = null,
    clones: ?*ArrayList = null,
    history: ?*ArrayList = null,
    head: i32 = 0,

    fn initFields(this: *Self) void {
        
        JavaRc.store(&this.clones, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.history, (Inheritance.jx(ArrayList.create()) orelse return));
        
    }
    

    pub fn create1(owner: ?*GDGameLayer) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(owner);
        return this;
    }

    pub fn jinit1(this: *Self, owner: ?*GDGameLayer) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.owner, owner);
    }
    

    // throws Exception
    pub fn trim(self: *Self, count: i32) void {
        while (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) > count)) {
            const jrcl_N66629 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66629);
            const clone: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(jcall_N66658: { const jcall_N66658_jo = JavaRc.rd(self.clones); const jcall_N66658_ja = .{ ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1)) }; break :jcall_N66658 Inheritance.call((jcall_N66658_jo orelse { Inheritance.raiseNull(); return; }), "remove", jcall_N66658_ja); }) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.owner orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "remove", .{ clone })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((clone orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "remove", .{ JavaRc.rd(self.owner) })) orelse return);
            if (!(Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).setDestroyed(true)) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn expired(self: *Self) bool {
        const JReturn_5 = bool;
        if (!(Inheritance.jx((JavaRc.rd(self.owner) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).isDestroyed()) orelse return Inheritance.none(JReturn_5))) {
            return false;
        }
        _ = (Inheritance.jx(self.trim(0)) orelse return Inheritance.none(JReturn_5));
        return true;
    }
    

    pub fn scale(value: f32, end: f64, ratio: f64, copyScale: bool, copyFlip: bool) f32 {
        const magnitude: f64 = (if ((end != @as(f64, @floatFromInt(@as(i32, 1))))) ((@as(f64, @floatCast(Inheritance.abs(value))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - ratio))) + (end * ratio)) else @as(f64, @floatCast((if (copyScale) Inheritance.abs(value) else @as(f32, @floatFromInt(@as(i32, 1)))))));
        return @as(f32, @floatCast(((if ((copyFlip and (value < @as(f32, @floatFromInt(@as(i32, 0)))))) (-magnitude) else magnitude))));
    }
    

    // throws Exception
    pub fn animate(self: *Self, state: ?*GDInstructionState, factory: ?*GDExtensionObjectList, count: i32, gap: i32, start: f64, end: f64, targetScale: f64, scaleX: bool, scaleY: bool, angle: bool, animation: bool, frame: bool, horizontal: bool, vertical: bool) void {
        if ((((count < @as(i32, 0)) or (gap < @as(i32, 0))) or ((@as(i64, count) *% @as(i64, Inheritance.larger(i32, gap, @as(i32, 1)))) >= @as(i64, @as(i32, std.math.maxInt(i32)))))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid shadow history size") })) orelse return)); return; }
        }
        const source: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((self.owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        const size: i32 = ((count *% gap) +% @as(i32, 1));
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.history) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) != size)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.history) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            self.head = 0;
            {
                var i: i32 = 0;
                while ((i < size)) : (i +%= 1) {
                const jrcl_N68082 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68082);
                const initial: ?*Pose = (Inheritance.jx(Pose.create()) orelse return);
                _ = (Inheritance.jx((initial orelse { Inheritance.raiseNull(); return; }).read(JavaRc.rd(self.owner))) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.history) orelse { Inheritance.raiseNull(); return; }), "add", .{ initial })) orelse return);
                }
            }
        }
        _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Pose, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.history) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.head })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "read", .{ JavaRc.rd(self.owner) })) orelse return);
        _ = (Inheritance.jx(self.trim(count)) orelse return);
        const lastOpacity: f64 = Inheritance.larger(f64, end, (((start - end)) / @as(f64, @floatFromInt(((count +% @as(i32, 1)))))));
        const lastScale: f64 = Inheritance.larger(f64, targetScale, (@as(f64, 1.0) / @as(f64, @floatFromInt(((count +% @as(i32, 1)))))));
        {
            var i: i32 = 0;
            while ((i < count)) : (i +%= 1) {
            const jrcl_N68681 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68681);
            const pose: ?*Pose = Inheritance.upcast(?*Pose, Inheritance.cast(?*Pose, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.history) orelse { Inheritance.raiseNull(); return; }), "get", .{ (Inheritance.remainder(i32, (((self.head +% size) -% (((i +% @as(i32, 1))) *% gap))), size) orelse return) })) orelse return)));
            if ((((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) == i) or (Inheritance.jx(Inheritance.call((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return))) {
                const next: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((factory orelse { Inheritance.raiseNull(); return; }), "create_Method", .{ state, (pose orelse { Inheritance.raiseNull(); return; }).x, (pose orelse { Inheritance.raiseNull(); return; }).y, JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*) })) orelse return));
                if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) == i)) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "add", .{ next })) orelse return);
                } else {
                    _ = (Inheritance.jx(jcall_N69169: { const jcall_N69169_jo = JavaRc.rd(Inheritance.fieldPointer((self.owner orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*); const jcall_N69169_ja = .{ Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "set", .{ i, next })) orelse return)) }; break :jcall_N69169 Inheritance.call((jcall_N69169_jo orelse { Inheritance.raiseNull(); return; }), "remove", jcall_N69169_ja); }) orelse return);
                }
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.owner orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ next })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd(self.owner) })) orelse return);
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = (Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% @as(i32, 1));
                _ = (Inheritance.jx(jcall_N69509: { const jcall_N69509_jo = next; const jcall_N69509_ja = .{ 0, 0, (Inheritance.fieldPointer((Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% (Inheritance.jx(Inheritance.call((next orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return)) }; break :jcall_N69509 Inheritance.call((jcall_N69509_jo orelse { Inheritance.raiseNull(); return; }), "moveDXYZ", jcall_N69509_ja); }) orelse return);
                _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).updateDepth(next)) orelse return);
            }
            const clone: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clones) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)));
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((clone orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            const ratio: f64 = (((@as(f64, @floatFromInt(i)) + @as(f64, 1.0))) / @as(f64, @floatFromInt(count)));
            _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).setPosition((pose orelse { Inheritance.raiseNull(); return; }).x, (pose orelse { Inheritance.raiseNull(); return; }).y, Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "zOrder").*)) orelse return);
            Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "opacity").* = @as(f32, @floatCast(((@as(f64, @floatCast(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return; }), "opacity").*)) * (((start * ((@as(f64, @floatFromInt(@as(i32, 1))) - ratio))) + (lastOpacity * ratio)))))));
            _ = value_N70133: { const value_N70133_jo = anyType; const value_N70133_jv = (Inheritance.jx(GDShadowClones.scale((pose orelse { Inheritance.raiseNull(); return; }).scaleX, lastScale, ratio, scaleX, horizontal)) orelse return); Inheritance.fieldPointer((value_N70133_jo orelse { Inheritance.raiseNull(); return; }), "scaleX").* = value_N70133_jv; break :value_N70133 {}; };
            _ = value_N70252: { const value_N70252_jo = anyType; const value_N70252_jv = (Inheritance.jx(GDShadowClones.scale((pose orelse { Inheritance.raiseNull(); return; }).scaleY, lastScale, ratio, scaleY, vertical)) orelse return); Inheritance.fieldPointer((value_N70252_jo orelse { Inheritance.raiseNull(); return; }), "scaleY").* = value_N70252_jv; break :value_N70252 {}; };
            if (angle) {
                _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setAngle2((pose orelse { Inheritance.raiseNull(); return; }).angle, clone)) orelse return);
            }
            if ((animation and (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setAnimationByIndex((pose orelse { Inheritance.raiseNull(); return; }).animation)) orelse return))) {
                _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
            }
            if (frame) {
                _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).pauseAnimation()) orelse return);
                _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).changeFrame((pose orelse { Inheritance.raiseNull(); return; }).frame)) orelse return);
            }
            _ = (Inheritance.jx((clone orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            }
        }
        self.head = (Inheritance.remainder(i32, ((self.head +% @as(i32, 1))), size) orelse return);
    }
    pub const Pose = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Pose";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        x: i32 = 0,
        y: i32 = 0,
        angle: i16 = 0,
        scaleX: f32 = 0.0,
        scaleY: f32 = 0.0,
        animation: i32 = 0,
        frame: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        this.initFields();
    }
        

        pub fn read(self: *Self1, owner: ?*GDGameLayer) void {
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            self.x = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return);
            self.y = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return);
            self.angle = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return);
            self.scaleX = Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleX").*;
            self.scaleY = Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleY").*;
            self.animation = Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "animation").*;
            self.frame = (Inheritance.jx(Inheritance.call(((Inheritance.jx((owner orelse { Inheritance.raiseNull(); return; }).getIndexedAnimationInterface()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return);
        }
    };
};

