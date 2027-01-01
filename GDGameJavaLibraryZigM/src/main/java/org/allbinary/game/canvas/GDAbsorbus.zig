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
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDPhysicsWorld = @import("org/allbinary/game/canvas/GDPhysicsWorld.zig").GDPhysicsWorld;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Native implementation of the supplied Absorbus event functions. 
pub const GDAbsorbus = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDAbsorbus";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub const REFERENCE_DIAMETER: f32 = @as(f32, 124.0);
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn selected(candidates: ?*ArrayList, picked: []?*GDGameLayer, slot: i32, newest: bool) ?*GDGameLayer {
        const JReturn_2 = ?*GDGameLayer;
        if ((((slot >= @as(i32, 0)) and (slot < (Inheritance.arrayLength(picked) orelse return Inheritance.none(JReturn_2)))) and (Inheritance.jx(Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "contains", .{ JavaRc.rd((Inheritance.at(picked, slot) orelse return Inheritance.none(JReturn_2)).*) })) orelse return Inheritance.none(JReturn_2)))) {
            return Inheritance.upcast(?*GDGameLayer, JavaRc.rd((Inheritance.at(picked, slot) orelse return Inheritance.none(JReturn_2)).*));
        }
        for ((Inheritance.notNull(picked) orelse return Inheritance.none(JReturn_2))) |candidate| {
            const jrcl_N65907 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65907);
            _ = JavaRc.rd(candidate);
            if ((!Object.isNull(candidate) and (Inheritance.jx(Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "contains", .{ candidate })) orelse return Inheritance.none(JReturn_2)))) {
                return JavaRc.hold(jrcl_N65907 - 1, Inheritance.upcast(?*GDGameLayer, candidate));
            }
        }
        return Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, jcall_N66054: { const jcall_N66054_jo = candidates; const jcall_N66054_ja = .{ (if (newest) ((Inheritance.jx(Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "size", .{  })) orelse return Inheritance.none(JReturn_2)) -% @as(i32, 1)) else @as(i32, 0)) }; break :jcall_N66054 Inheritance.call((jcall_N66054_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", jcall_N66054_ja); }));
    }
    

    // throws Exception
    pub fn execute(data: ?*GDInstruction, action: ?*String, picked: []?*GDGameLayer, sourceSlot: i32, targetSlot: i32) bool {
        const JReturn_4 = bool;
        const place: bool = (Inheritance.jx(Inheritance.call((action orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "equals", .{ String.literal("Absorbus::PlaceImage") })) orelse return Inheritance.none(JReturn_4));
        const remove: bool = (Inheritance.jx(Inheritance.call((action orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "equals", .{ String.literal("Absorbus::RemoveWithImage") })) orelse return Inheritance.none(JReturn_4));
        const sources: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_4));
        const targets: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx(jcall_N66542: { const jcall_N66542_jo = data; const jcall_N66542_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).p(1)) orelse return Inheritance.none(JReturn_4)), sources }; break :jcall_N66542 (jcall_N66542_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.collect(jcall_N66542_ja[0], jcall_N66542_ja[1]); }) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx(jcall_N66620: { const jcall_N66620_jo = data; const jcall_N66620_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).p((if ((place or remove)) @as(i32, 2) else @as(i32, 3)))) orelse return Inheritance.none(JReturn_4)), targets }; break :jcall_N66620 (jcall_N66620_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.collect(jcall_N66620_ja[0], jcall_N66620_ja[1]); }) orelse return Inheritance.none(JReturn_4));
        if (((Inheritance.jx(Inheritance.call((sources orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_4)) or (Inheritance.jx(Inheritance.call((targets orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_4)))) {
            return false;
        }
        const first: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(GDAbsorbus.selected(sources, picked, sourceSlot, place)) orelse return Inheritance.none(JReturn_4)));
        if ((Inheritance.jx((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isDestroyed()) orelse return Inheritance.none(JReturn_4))) {
            return false;
        }
        if (remove) {
            var attached: bool = false;
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, targets)) orelse return Inheritance.none(JReturn_4))) |image| {
                const jrcl_N67004 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67004);
                _ = JavaRc.rd(image);
                if ((!(Inheritance.jx((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isDestroyed()) orelse return Inheritance.none(JReturn_4)) and (Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).attached(image, first)) orelse return Inheritance.none(JReturn_4)))) {
                    _ = (Inheritance.jx((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).setDestroyed(true)) orelse return Inheritance.none(JReturn_4));
                    attached = true;
                }
            }
            if (attached) {
                _ = (Inheritance.jx((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).setDestroyed(true)) orelse return Inheritance.none(JReturn_4));
            }
            return attached;
        }
        const second: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(GDAbsorbus.selected(targets, picked, targetSlot, place)) orelse return Inheritance.none(JReturn_4)));
        if ((Object.same(second, first) or (Inheritance.jx((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isDestroyed()) orelse return Inheritance.none(JReturn_4)))) {
            return false;
        }
        if (place) {
            const scale: f32 = (@as(f32, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "width").*)) / GDAbsorbus.REFERENCE_DIAMETER);
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "scaleX").* = scale;
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "scaleY").* = scale;
            _ = (Inheritance.jx((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).setScalable()) orelse return Inheritance.none(JReturn_4));
            _ = (Inheritance.jx(GDAbsorbus.center(second, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterX()) orelse return Inheritance.none(JReturn_4)), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterY()) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4));
            return true;
        }
        const physics: ?*GDPhysicsWorld = Inheritance.upcast(?*GDPhysicsWorld, (Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).physics()) orelse return Inheritance.none(JReturn_4)));
        if (!(Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).ready()) orelse return Inheritance.none(JReturn_4))) {
            return false;
        }
        const dx: f64 = @as(f64, @floatFromInt(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterX()) orelse return Inheritance.none(JReturn_4)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterX()) orelse return Inheritance.none(JReturn_4)))));
        const dy: f64 = @as(f64, @floatFromInt(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterY()) orelse return Inheritance.none(JReturn_4)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterY()) orelse return Inheritance.none(JReturn_4)))));
        const vx: f64 = (Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).velocity(first, true)) orelse return Inheritance.none(JReturn_4));
        const vy: f64 = (Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).velocity(first, false)) orelse return Inheritance.none(JReturn_4));
        const otherX: f64 = (Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).velocity(second, true)) orelse return Inheritance.none(JReturn_4));
        const otherY: f64 = (Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).velocity(second, false)) orelse return Inheritance.none(JReturn_4));
        if ((Inheritance.jx(Inheritance.call((action orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "equals", .{ String.literal("Absorbus::AreGoingNearer") })) orelse return Inheritance.none(JReturn_4))) {
            return (((dx * ((vx - otherX))) + (dy * ((vy - otherY)))) > @as(f64, @floatFromInt(@as(i32, 0))));
        }
        const diameter: f64 = Inheritance.number(f64, @as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "width").*)));
        const other: f64 = Inheritance.number(f64, @as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "width").*)));
        const reduced: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), ((@as(f64, @floatFromInt(@as(i32, 2))) * Inheritance.callStatic(Math, "hypot", .{ dx, dy })) - diameter));
        if (((reduced >= other) or (diameter <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return false;
        }
        const original: f64 = (diameter * diameter);
        const transferred: f64 = ((other * other) - (reduced * reduced));
        const total: f64 = (original + transferred);
        _ = (Inheritance.jx(GDAbsorbus.resize(physics, first, Inheritance.number(i32, Inheritance.rounded(i64, @sqrt(total))))) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx(GDAbsorbus.resize(physics, second, Inheritance.number(i32, Inheritance.rounded(i64, reduced)))) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx((physics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).velocity3(first, ((((vx * original) + (otherX * transferred))) / total), ((((vy * original) + (otherY * transferred))) / total))) orelse return Inheritance.none(JReturn_4));
        return true;
    }
    

    // throws Exception
    pub fn center(layer: ?*GDGameLayer, x: i32, y: i32) void {
        _ = (Inheritance.jx(jcall_N69853: { const jcall_N69853_jo = layer; const jcall_N69853_ja = .{ (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% x) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return)), (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% y) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return)), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N69853 (jcall_N69853_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N69853_ja[0], jcall_N69853_ja[1], jcall_N69853_ja[2]); }) orelse return);
        _ = (layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
    }
    

    // throws Exception
    pub fn resize(physics: ?*GDPhysicsWorld, layer: ?*GDGameLayer, size: i32) void {
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        const x: i32 = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return);
        const y: i32 = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return);
        Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleX").* = (Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleX").* * (@as(f32, @floatFromInt(size)) / @as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "width").*)))));
        Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleY").* = (Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "scaleY").* * (@as(f32, @floatFromInt(size)) / @as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "height").*)))));
        _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).updateSize(size, size)) orelse return);
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateSize()) orelse return);
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).setScalable()) orelse return);
        _ = (Inheritance.jx(GDAbsorbus.center(layer, x, y)) orelse return);
        _ = (physics orelse { Inheritance.raiseNull(); return; }).resizeCircle(layer, size);
    }
};

