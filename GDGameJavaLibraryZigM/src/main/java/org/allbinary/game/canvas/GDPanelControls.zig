// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Double = @import("java/lang/Double.zig").Double;
const Math = @import("java/lang/Math.zig").Math;

// Translate panel slider limits and steps to the native 0..100 thumb position. 
pub const GDPanelControls = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPanelControls";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    values: ?*WeakHashMap = null,
    pending: ?*WeakHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.values, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.pending, (Inheritance.jx(WeakHashMap.create()) orelse return));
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
    

    pub fn update(self: *Self, state: ?*GDInstructionState, sliders: ?*BasicArrayList, min: f64, max: f64, step: f64, initial: f64) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((sliders orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N66795 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66795);
            const slider: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((sliders orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ slider })) orelse return)) {
                const range: ?*Range = (Inheritance.jx(Range.create3(min, max, step)) orelse return);
                _ = Inheritance.cast(?*Range, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "put", .{ slider, range })) orelse return));
                _ = (Inheritance.jx(jcall_N67094: { const jcall_N67094_jo = range; const jcall_N67094_ja = .{ slider, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.pending) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ slider })) orelse return)) (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pending) orelse { Inheritance.raiseNull(); return; }), "remove", .{ slider })) orelse return)) orelse return) else initial) }; break :jcall_N67094 (jcall_N67094_jo orelse { Inheritance.raiseNull(); return; }).assign(jcall_N67094_ja[0], jcall_N67094_ja[1]); }) orelse return);
            }
            const range: ?*Range = Inheritance.upcast(?*Range, Inheritance.cast(?*Range, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "get", .{ slider })) orelse return)));
            if (!(Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "enabled", .{ slider, String.literal("PanelSpriteSlider") })) orelse return)) {
                if (((Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "Value", .{  })) orelse return) != (range orelse { Inheritance.raiseNull(); return; }).percent)) {
                    _ = (Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "setValue", .{ (range orelse { Inheritance.raiseNull(); return; }).percent })) orelse return);
                }
                continue;
            }
            if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pressing(slider)) orelse return)) {
                const x: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pressingX(slider)) orelse return);
                const width: i32 = Inheritance.larger(i32, @as(i32, 1), ((Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "getX2", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)));
                _ = (Inheritance.jx(jcall_N67924: { const jcall_N67924_jo = range; const jcall_N67924_ja = .{ slider, (min + ((((max - min)) * @as(f64, @floatFromInt(((x -% (Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)))))) / @as(f64, @floatFromInt(width)))) }; break :jcall_N67924 (jcall_N67924_jo orelse { Inheritance.raiseNull(); return; }).assign(jcall_N67924_ja[0], jcall_N67924_ja[1]); }) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "Value", .{  })) orelse return) != (range orelse { Inheritance.raiseNull(); return; }).percent)) {
                _ = (Inheritance.jx(jcall_N67593: { const jcall_N67593_jo = range; const jcall_N67593_ja = .{ slider, (min + ((((max - min)) * @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((slider orelse { Inheritance.raiseNull(); return; }), "Value", .{  })) orelse return)))) / @as(f64, 100.0))) }; break :jcall_N67593 (jcall_N67593_jo orelse { Inheritance.raiseNull(); return; }).assign(jcall_N67593_ja[0], jcall_N67593_ja[1]); }) orelse return);
            }
            }
        }
    }
    

    pub fn set(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Range, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "assign", .{ layer, value })) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pending) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(f64, value)) })) orelse return);
        }
    }
    

    pub fn get(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_6 = f64;
        return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_6))) (Inheritance.cast(?*Range, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_6))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).value else @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "Value", .{  })) orelse return Inheritance.none(JReturn_6)))));
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.values) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.pending) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    pub const Range = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Range";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        min: f64 = 0.0,
        max: f64 = 0.0,
        step: f64 = 0.0,
        value: f64 = 0.0,
        percent: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create3(min: f64, max: f64, step: f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(min, max, step);
            return this;
        }

        pub fn jinit3(this: *Self1, min: f64, max: f64, step: f64) void {
            _ = &this;
            this.initFields();
            this.min = min;
            this.max = max;
            this.step = step;
        }
        

        pub fn assign(self: *Self1, layer: ?*GDGameLayer, input: f64) void {
            const normalized: f64 = (if ((self.step > @as(f64, @floatFromInt(@as(i32, 0))))) (self.min + (@as(f64, @floatFromInt(@round((((input - self.min)) / self.step)))) * self.step)) else input);
            self.value = Inheritance.larger(f64, self.min, Inheritance.smaller(f64, self.max, normalized));
            self.percent = (if ((self.max > self.min)) Inheritance.number(i32, Inheritance.rounded(i64, ((((self.value - self.min)) * @as(f64, @floatFromInt(@as(i32, 100)))) / ((self.max - self.min))))) else @as(i32, 0));
            _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setValue", .{ self.percent });
        }
    };
};

