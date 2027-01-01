// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const Random = @import("java/util/Random.zig").Random;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
pub const GDInstanceSelection = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDInstanceSelection";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    members: ?*IdentityHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.members, (Inheritance.jx(IdentityHashMap.create()) orelse return));
    }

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
        this.initFields();
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn include(self: *Self, layer: ?*GDGameLayer) void {
        _ = Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) });
    }
    

    pub fn includes(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_3 = bool;
        return jcall_N65956: { const jcall_N65956_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N65956_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_3)) }; break :jcall_N65956 Inheritance.call((jcall_N65956_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "equals", jcall_N65956_ja); };
    }
    

    pub fn consider(self: *Self, layer: ?*GDGameLayer) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, JavaRc.rd(Inheritance.Declaring(Boolean, "FALSE").FALSE) })) orelse return);
        }
    }
    

    pub fn restrict(self: *Self, layers: ?*ArrayList) void {
        {
            var i: i32 = ((Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N66250 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66250);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)));
            if ((Inheritance.jx(jcall_N66334: { const jcall_N66334_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "FALSE").FALSE); const jcall_N66334_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.members) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return) }; break :jcall_N66334 Inheritance.call((jcall_N66334_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N66334_ja); }) orelse return)) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "remove", .{ i })) orelse return));
            }
            }
        }
    }
    

    // throws Exception
    pub fn choose(self: *Self, layers: ?*ArrayList, random: ?*Random) bool {
        const JReturn_7 = bool;
        var live: i32 = 0;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, layers)) orelse return Inheritance.none(JReturn_7))) |layer| {
            const jrcl_N66651 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66651);
            _ = JavaRc.rd(layer);
            _ = (Inheritance.jx(self.consider(layer)) orelse return Inheritance.none(JReturn_7));
            if (!(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).isDestroyed()) orelse return Inheritance.none(JReturn_7))) {
                live +%= 1;
            }
        }
        if ((live == @as(i32, 0))) {
            return false;
        }
        var index: i32 = (Inheritance.jx(random.?.nextIntBound(live)) orelse return Inheritance.none(JReturn_7));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, layers)) orelse return Inheritance.none(JReturn_7))) |layer| {
            const jrcl_N66913 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66913);
            _ = JavaRc.rd(layer);
            if ((!(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).isDestroyed()) orelse return Inheritance.none(JReturn_7)) and (value_N66971: { const value_N66971_value = index; index -%= 1; break :value_N66971 value_N66971_value; } == @as(i32, 0)))) {
                _ = (Inheritance.jx(self.include(layer)) orelse return Inheritance.none(JReturn_7));
                return true;
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn facing(self: *Self, subjects: ?*ArrayList, targets: ?*ArrayList, tolerance: f64, inverted: bool) bool {
        const JReturn_10 = bool;
        var matched: bool = false;
        if (!inverted) {
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, targets)) orelse return Inheritance.none(JReturn_10))) |layer| {
                const jrcl_N67258 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67258);
                _ = JavaRc.rd(layer);
                _ = (Inheritance.jx(self.consider(layer)) orelse return Inheritance.none(JReturn_10));
            }
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, subjects)) orelse return Inheritance.none(JReturn_10))) |first| {
            const jrcl_N67354 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67354);
            _ = JavaRc.rd(first);
            _ = (Inheritance.jx(self.consider(first)) orelse return Inheritance.none(JReturn_10));
            if ((Inheritance.jx((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).isDestroyed()) orelse return Inheritance.none(JReturn_10))) {
                continue;
            }
            const subject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*));
            const x: f64 = (@as(f64, @floatFromInt((Inheritance.jx((subject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).X()) orelse return Inheritance.none(JReturn_10)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((subject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "width").*)) * @as(f64, 0.5)));
            const y: f64 = (@as(f64, @floatFromInt((Inheritance.jx((subject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).Y()) orelse return Inheritance.none(JReturn_10)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((subject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "height").*)) * @as(f64, 0.5)));
            var any: bool = false;
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, targets)) orelse return Inheritance.none(JReturn_10))) |second| {
                const jrcl_N67733 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67733);
                _ = JavaRc.rd(second);
                if ((Object.same(first, second) or (Inheritance.jx((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).isDestroyed()) orelse return Inheritance.none(JReturn_10)))) {
                    continue;
                }
                const target: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*));
                const dx: f64 = ((@as(f64, @floatFromInt((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).X()) orelse return Inheritance.none(JReturn_10)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "width").*)) * @as(f64, 0.5))) - x);
                const dy: f64 = ((@as(f64, @floatFromInt((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).Y()) orelse return Inheritance.none(JReturn_10)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "height").*)) * @as(f64, 0.5))) - y);
                const angle: f64 = std.math.radiansToDegrees(std.math.atan2(dy, dx));
                const delta: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ (@as(f64, @floatFromInt((Inheritance.jx((subject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).Angle()) orelse return Inheritance.none(JReturn_10)))) - angle), 360.0 });
                if ((Inheritance.abs(delta) <= (tolerance * @as(f64, 0.5)))) {
                    any = true;
                    if (!inverted) {
                        _ = (Inheritance.jx(self.include(second)) orelse return Inheritance.none(JReturn_10));
                    }
                }
            }
            if ((any != inverted)) {
                _ = (Inheritance.jx(self.include(first)) orelse return Inheritance.none(JReturn_10));
                matched = true;
            }
        }
        return matched;
    }
};

