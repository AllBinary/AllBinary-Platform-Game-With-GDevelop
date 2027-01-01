// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Arrays = @import("java/util/Arrays.zig").Arrays;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDMarchingField = @import("org/allbinary/game/layer/GDMarchingField.zig").GDMarchingField;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const Math = @import("java/lang/Math.zig").Math;

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
pub const GDFieldPath = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDFieldPath";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    width: f64 = 0.0,
    height: f64 = 0.0,
    minimumLength: f64 = 0.0,
    x: []f64 = &.{},
    y: []f64 = &.{},
    count: i32 = 0,
    frame: i64 = 0,
    length: f64 = 0.0,
    start: bool = false,
    vertex: bool = false,
    done: bool = false,
    drawing: bool = false,
    hitX: f64 = 0.0,
    hitY: f64 = 0.0,

    fn initFields(this: *Self) void {
        
        
        
        JavaRc.store(&this.x, array_N65799: { const array_N65799_array = Inheritance.allocateArray(f64, @intCast(32)) catch unreachable; @memset(array_N65799_array, 0.0); break :array_N65799 array_N65799_array; });
        JavaRc.store(&this.y, array_N65853: { const array_N65853_array = Inheritance.allocateArray(f64, @intCast(32)) catch unreachable; @memset(array_N65853_array, 0.0); break :array_N65853 array_N65853_array; });
        
        this.frame = @as(i64, -1);
        
        
        
        
        
        
        
    }
    

    pub fn create3(width: f64, height: f64, minimumLength: f64) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(width, height, minimumLength);
        return this;
    }

    pub fn jinit3(this: *Self, width: f64, height: f64, minimumLength: f64) void {
        _ = &this;
        this.initFields();
        this.width = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), width);
        this.height = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), height);
        this.minimumLength = minimumLength;
    }
    

    pub fn append(self: *Self, x: f64, y: f64) void {
        if ((self.count == (Inheritance.arrayLength(self.x) orelse return))) {
            JavaRc.store(&self.x, Inheritance.upcast(@TypeOf(self.x), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ JavaRc.rd(self.x), (self.count *% @as(i32, 2)) })) orelse return)));
            JavaRc.store(&self.y, Inheritance.upcast(@TypeOf(self.y), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ JavaRc.rd(self.y), (self.count *% @as(i32, 2)) })) orelse return)));
        }
        if ((self.count > @as(i32, 0))) {
            self.length = (self.length + Inheritance.callStatic(Math, "hypot", .{ ((Inheritance.at(self.x, (self.count -% @as(i32, 1))) orelse return).* - x), ((Inheritance.at(self.y, (self.count -% @as(i32, 1))) orelse return).* - y) }));
        }
        (Inheritance.at(JavaRc.rd(self.x), self.count) orelse return).* = x;
        (Inheritance.at(JavaRc.rd(self.y), self.count) orelse return).* = y;
        self.count +%= 1;
    }
    

    pub fn reset(self: *Self, down: bool, x: f64, y: f64) void {
        self.start = false;
        self.vertex = false;
        self.done = false;
        self.drawing = down;
        self.count = 0;
        self.length = @as(f64, @floatFromInt(@as(i32, 0)));
        if (down) {
            _ = (Inheritance.jx(self.append(x, y)) orelse return);
        }
    }
    

    pub fn step(self: *Self, frame: i64, down: bool, x: f64, y: f64) bool {
        const JReturn_4 = bool;
        if ((self.frame == frame)) {
            return false;
        }
        self.frame = frame;
        self.start = false;
        self.vertex = false;
        self.done = false;
        if ((!self.drawing and down)) {
            _ = (Inheritance.jx(self.reset(true, x, y)) orelse return Inheritance.none(JReturn_4));
            self.start = true;
        } else if (self.drawing) {
            const last: i32 = (self.count -% @as(i32, 1));
            if (((@floor((x / self.width)) != @floor(((Inheritance.at(self.x, last) orelse return Inheritance.none(JReturn_4)).* / self.width))) or (@floor((y / self.height)) != @floor(((Inheritance.at(self.y, last) orelse return Inheritance.none(JReturn_4)).* / self.height))))) {
                _ = (Inheritance.jx(self.append(x, y)) orelse return Inheritance.none(JReturn_4));
                self.vertex = true;
            }
            if (!down) {
                self.drawing = false;
                self.done = (self.length >= self.minimumLength);
                self.vertex = false;
            }
        }
        return true;
    }
    

    pub fn condition(self: *Self, @"type": ?*String) bool {
        const JReturn_5 = bool;
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::PathIsStarted") })) orelse return Inheritance.none(JReturn_5))) {
            return self.start;
        }
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::VertexIsAdded") })) orelse return Inheritance.none(JReturn_5))) {
            return self.vertex;
        }
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::PathIsDone") })) orelse return Inheritance.none(JReturn_5))) {
            return self.done;
        }
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::IsDrawingPath") })) orelse return Inheritance.none(JReturn_5))) {
            return self.drawing;
        }
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::PathIsLongEnough") })) orelse return Inheritance.none(JReturn_5))) {
            return (self.length >= self.minimumLength);
        }
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::HasIntersection") })) orelse return Inheritance.none(JReturn_5))) {
            return self.crossed();
        }
        return false;
    }
    

    pub fn crossed(self: *Self) bool {
        const JReturn_6 = bool;
        const last: i32 = (self.count -% @as(i32, 1));
        if ((last < @as(i32, 3))) {
            return false;
        }
        const ax: f64 = (Inheritance.at(self.x, (last -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).*;
        const ay: f64 = (Inheritance.at(self.y, (last -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).*;
        const dx: f64 = ((Inheritance.at(self.x, last) orelse return Inheritance.none(JReturn_6)).* - ax);
        const dy: f64 = ((Inheritance.at(self.y, last) orelse return Inheritance.none(JReturn_6)).* - ay);
        {
            var i: i32 = 1;
            while ((i < (last -% @as(i32, 1)))) : (i +%= 1) {
            const ex: f64 = ((Inheritance.at(self.x, i) orelse return Inheritance.none(JReturn_6)).* - (Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).*);
            const ey: f64 = ((Inheritance.at(self.y, i) orelse return Inheritance.none(JReturn_6)).* - (Inheritance.at(self.y, (i -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).*);
            const divisor: f64 = ((dx * ey) - (dy * ex));
            if ((divisor == @as(f64, @floatFromInt(@as(i32, 0))))) {
                continue;
            }
            const ux: f64 = ((Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).* - ax);
            const uy: f64 = ((Inheritance.at(self.y, (i -% @as(i32, 1))) orelse return Inheritance.none(JReturn_6)).* - ay);
            const t: f64 = ((((ux * ey) - (uy * ex))) / divisor);
            const u: f64 = ((((ux * dy) - (uy * dx))) / divisor);
            if (((((t >= @as(f64, @floatFromInt(@as(i32, 0)))) and (t <= @as(f64, @floatFromInt(@as(i32, 1))))) and (u >= @as(f64, @floatFromInt(@as(i32, 0))))) and (u <= @as(f64, @floatFromInt(@as(i32, 1)))))) {
                self.hitX = (ax + (t * dx));
                self.hitY = (ay + (t * dy));
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn intersects(self: *Self, field: ?*GDMarchingField, x: f64, y: f64) bool {
        const JReturn_8 = bool;
        {
            var i: i32 = 0;
            while ((i <= self.count)) : (i +%= 1) {
            const jrcl_N70548 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70548);
            const px: f64 = (if ((i == self.count)) x else (Inheritance.at(self.x, i) orelse return Inheritance.none(JReturn_8)).*);
            const py: f64 = (if ((i == self.count)) y else (Inheritance.at(self.y, i) orelse return Inheritance.none(JReturn_8)).*);
            if ((Inheritance.jx((field orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).contains(px, py)) orelse return Inheritance.none(JReturn_8))) {
                self.hitX = px;
                self.hitY = py;
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn deposit(self: *Self, field: ?*GDMarchingField) void {
        {
            var i: i32 = 1;
            while ((i < self.count)) : (i +%= 1) {
            const jrcl_N71107 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71107);
            _ = (Inheritance.jx((field orelse { Inheritance.raiseNull(); return; }).stroke((Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return).*, (Inheritance.at(self.y, (i -% @as(i32, 1))) orelse return).*, (Inheritance.at(self.x, i) orelse return).*, (Inheritance.at(self.y, i) orelse return).*, @as(f64, @floatFromInt(@as(i32, 10))), 1.5, false)) orelse return);
            }
        }
    }
    

    pub fn display(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64) void {
        if (!(Object.instanceOf(Object.of(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "primitiveDrawing").*)), GDPrimitiveDrawing))) {
            return;
        }
        const painter: ?*GDPrimitiveDrawing = Inheritance.upcast(?*GDPrimitiveDrawing, (Inheritance.jx(Inheritance.cast(?*GDPrimitiveDrawing, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "primitiveDrawing").*))) orelse return));
        _ = (Inheritance.jx((painter orelse { Inheritance.raiseNull(); return; }).clearShapes()) orelse return);
        if (!self.drawing) {
            return;
        }
        {
            var i: i32 = 1;
            while ((i <= self.count)) : (i +%= 1) {
            const jrcl_N71655 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71655);
            const px: f64 = (if ((i == self.count)) x else (Inheritance.at(self.x, i) orelse return).*);
            const py: f64 = (if ((i == self.count)) y else (Inheritance.at(self.y, i) orelse return).*);
            _ = (Inheritance.jx(jcall_N71891: { const jcall_N71891_jo = painter; const jcall_N71891_ja = .{ false, (Inheritance.toInteger(i32, (Inheritance.at(self.x, (i -% @as(i32, 1))) orelse return).*) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), (Inheritance.toInteger(i32, (Inheritance.at(self.y, (i -% @as(i32, 1))) orelse return).*) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)), (Inheritance.toInteger(i32, px) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), (Inheritance.toInteger(i32, py) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)), 4 }; break :jcall_N71891 (jcall_N71891_jo orelse { Inheritance.raiseNull(); return; }).draw(jcall_N71891_ja[0], jcall_N71891_ja[1], jcall_N71891_ja[2], jcall_N71891_ja[3], jcall_N71891_ja[4], jcall_N71891_ja[5]); }) orelse return);
            }
        }
    }
};

