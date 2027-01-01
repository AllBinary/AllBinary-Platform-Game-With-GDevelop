// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Character = @import("java/lang/Character.zig").Character;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
pub const GDCurvePath = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDCurvePath";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    paths: ?*HashMap = null,
    motions: ?*WeakHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.paths, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.motions, (Inheritance.jx(WeakHashMap.create()) orelse return));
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
    

    pub fn create_Method(self: *Self, name: ?*String, svg: ?*String) void {
        const track: ?*Track = (Inheritance.jx(Track.create()) orelse return);
        _ = (Inheritance.jx((track orelse { Inheritance.raiseNull(); return; }).parse(svg)) orelse return);
        _ = Inheritance.cast(?*Track, Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, track }));
    }
    

    pub fn endpoint(self: *Self, name: ?*String, horizontal: bool) f64 {
        const JReturn_11 = f64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_11))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const track: ?*Track = Inheritance.upcast(?*Track, Inheritance.cast(?*Track, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "get", .{ name })) orelse return Inheritance.none(JReturn_11))));
        return (if (horizontal) (track orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).x else (track orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).y);
    }
    

    pub fn scale(self: *Self, name: ?*String, x: f64, y: f64) void {
        const result: ?*Track = (Inheritance.jx(Track.create()) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems([]f64, JavaRc.rd((Inheritance.cast(?*Track, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)) orelse { Inheritance.raiseNull(); return; }).points))) orelse return)) |point| {
            const jrcl_N71127 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71127);
            _ = JavaRc.rd(point);
            _ = (Inheritance.jx((result orelse { Inheritance.raiseNull(); return; }).add((x * (Inheritance.at(point, 0) orelse return).*), (y * (Inheritance.at(point, 1) orelse return).*))) orelse return);
        }
        _ = Inheritance.cast(?*Track, Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, result }));
    }
    

    pub fn assign(self: *Self, owner: ?*GDGameLayer, name: ?*String, repeat: bool) void {
        _ = Inheritance.cast(?*Motion, jcall_N71485: { const jcall_N71485_jo = JavaRc.rd(self.motions); const jcall_N71485_ja = .{ owner, (Inheritance.jx(Motion.create3(Inheritance.cast(?*Track, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)), owner, repeat)) orelse return) }; break :jcall_N71485 Inheritance.call((jcall_N71485_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N71485_ja); });
    }
    

    pub fn position(self: *Self, owner: ?*GDGameLayer, offset: f64) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ owner })) orelse return)) {
            (Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ owner })) orelse return)) orelse { Inheritance.raiseNull(); return; }).offset = offset;
        }
    }
    

    pub fn accelerate(self: *Self, owner: ?*GDGameLayer, target: f64, amount: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ owner })) orelse return)) {
            return;
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ owner })) orelse return)));
        (motion orelse { Inheritance.raiseNull(); return; }).target = target;
        _ = value_N72077: { const value_N72077_jo = motion; const value_N72077_jv = Inheritance.abs(amount); Inheritance.fieldPointer((value_N72077_jo orelse { Inheritance.raiseNull(); return; }), "acceleration").* = value_N72077_jv; break :value_N72077 {}; };
    }
    

    pub fn speed(self: *Self, owner: ?*GDGameLayer) f64 {
        const JReturn_17 = f64;
        return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "containsKey", .{ owner })) orelse return Inheritance.none(JReturn_17))) (Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "get", .{ owner })) orelse return Inheritance.none(JReturn_17))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).speed_Field else @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn angle(self: *Self, owner: ?*GDGameLayer) f64 {
        const JReturn_18 = f64;
        return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "containsKey", .{ owner })) orelse return Inheritance.none(JReturn_18))) (Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "get", .{ owner })) orelse return Inheritance.none(JReturn_18))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).angle_Field else @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, delta: i64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            return;
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        const change: f64 = (((motion orelse { Inheritance.raiseNull(); return; }).acceleration * @as(f64, @floatFromInt(delta))) / @as(f64, 1000.0));
        (motion orelse { Inheritance.raiseNull(); return; }).speed_Field = ((motion orelse { Inheritance.raiseNull(); return; }).speed_Field + Inheritance.larger(f64, (-change), Inheritance.smaller(f64, change, ((motion orelse { Inheritance.raiseNull(); return; }).target - (motion orelse { Inheritance.raiseNull(); return; }).speed_Field))));
        const track: ?*Track = Inheritance.upcast(?*Track, JavaRc.rd((motion orelse { Inheritance.raiseNull(); return; }).track));
        (motion orelse { Inheritance.raiseNull(); return; }).offset = ((motion orelse { Inheritance.raiseNull(); return; }).offset + (((motion orelse { Inheritance.raiseNull(); return; }).speed_Field * @as(f64, @floatFromInt(delta))) / @as(f64, 1000.0)));
        if ((motion orelse { Inheritance.raiseNull(); return; }).repeat) {
            (motion orelse { Inheritance.raiseNull(); return; }).offset = ((motion orelse { Inheritance.raiseNull(); return; }).offset - (@floor(((motion orelse { Inheritance.raiseNull(); return; }).offset / (track orelse { Inheritance.raiseNull(); return; }).length)) * (track orelse { Inheritance.raiseNull(); return; }).length));
        } else {
            _ = value_N73102: { const value_N73102_jo = motion; const value_N73102_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, (track orelse { Inheritance.raiseNull(); return; }).length, (motion orelse { Inheritance.raiseNull(); return; }).offset)); Inheritance.fieldPointer((value_N73102_jo orelse { Inheritance.raiseNull(); return; }), "offset").* = value_N73102_jv; break :value_N73102 {}; };
        }
        var high: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
        var low: i32 = 0;
        while (((high -% low) > @as(i32, 1))) {
            const jrcl_N73473 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73473);
            const middle: i32 = @divTrunc(((high +% low)), @as(i32, 2));
            if (((Inheritance.at(Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ middle })) orelse return)), 2) orelse return).* < (motion orelse { Inheritance.raiseNull(); return; }).offset)) {
                low = middle;
            } else {
                high = middle;
            }
        }
        const a: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ low })) orelse return));
        const b: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ high })) orelse return));
        const t: f64 = ((((motion orelse { Inheritance.raiseNull(); return; }).offset - (Inheritance.at(a, 2) orelse return).*)) / Inheritance.larger(f64, @as(f64, 0.000001), ((Inheritance.at(b, 2) orelse return).* - (Inheritance.at(a, 2) orelse return).*)));
        _ = value_N74121: { const value_N74121_jo = motion; const value_N74121_jv = (std.math.radiansToDegrees(std.math.atan2(((Inheritance.at(b, 1) orelse return).* - (Inheritance.at(a, 1) orelse return).*), ((Inheritance.at(b, 0) orelse return).* - (Inheritance.at(a, 0) orelse return).*))) + @as(f64, @floatFromInt(((if (((motion orelse { Inheritance.raiseNull(); return; }).speed_Field < @as(f64, @floatFromInt(@as(i32, 0))))) @as(i32, 180) else @as(i32, 0)))))); Inheritance.fieldPointer((value_N74121_jo orelse { Inheritance.raiseNull(); return; }), "angle").* = value_N74121_jv; break :value_N74121 {}; };
        if (((motion orelse { Inheritance.raiseNull(); return; }).angle_Field < @as(f64, @floatFromInt(@as(i32, 0))))) {
            (motion orelse { Inheritance.raiseNull(); return; }).angle_Field = ((motion orelse { Inheritance.raiseNull(); return; }).angle_Field + @as(f64, 360));
        }
        _ = (Inheritance.jx(jcall_N74458: { const jcall_N74458_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N74458_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (((motion orelse { Inheritance.raiseNull(); return; }).x + (Inheritance.at(a, 0) orelse return).*) + ((((Inheritance.at(b, 0) orelse return).* - (Inheritance.at(a, 0) orelse return).*)) * t)))) }; break :jcall_N74458 Inheritance.call((jcall_N74458_jo orelse { Inheritance.raiseNull(); return; }), "setX", jcall_N74458_ja); }) orelse return);
        _ = (Inheritance.jx(jcall_N74667: { const jcall_N74667_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N74667_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (((motion orelse { Inheritance.raiseNull(); return; }).y + (Inheritance.at(a, 1) orelse return).*) + ((((Inheritance.at(b, 1) orelse return).* - (Inheritance.at(a, 1) orelse return).*)) * t)))) }; break :jcall_N74667 Inheritance.call((jcall_N74667_jo orelse { Inheritance.raiseNull(); return; }), "setY", jcall_N74667_ja); }) orelse return);
        _ = (layer orelse { Inheritance.raiseNull(); return; }).updatePosition();
    }
    pub const Track = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Track";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        points: ?*ArrayList = null,
        length: f64 = 0.0,
        x: f64 = 0.0,
        y: f64 = 0.0,
        cx: f64 = 0.0,
        cy: f64 = 0.0,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.points, (Inheritance.jx(ArrayList.create()) orelse return));
            
            
            
            
            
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
        

        pub fn add(self: *Self1, x: f64, y: f64) void {
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.points) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                self.length = (self.length + Inheritance.callStatic(Math, "hypot", .{ (x - self.x), (y - self.y) }));
            }
            self.x = x;
            self.y = y;
            _ = Inheritance.call((JavaRc.rd(self.points) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.arrayDupe(f64, &[_]f64{ x, y, self.length }) });
        }
        

        pub fn cubic(self: *Self1, a: f64, b: f64, c: f64, d: f64, e: f64, f: f64) void {
            const startX: f64 = self.x;
            const startY: f64 = self.y;
            {
                var i: i32 = 1;
                while ((i <= @as(i32, 48))) : (i +%= 1) {
                const jrcl_N66337 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66337);
                const t: f64 = (@as(f64, @floatFromInt(i)) / @as(f64, 48.0));
                const u: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) - t);
                _ = (Inheritance.jx(Inheritance.call(self, "add", .{ ((((((u * u) * u) * startX) + ((((@as(f64, @floatFromInt(@as(i32, 3))) * u) * u) * t) * a)) + ((((@as(f64, @floatFromInt(@as(i32, 3))) * u) * t) * t) * c)) + (((t * t) * t) * e)), ((((((u * u) * u) * startY) + ((((@as(f64, @floatFromInt(@as(i32, 3))) * u) * u) * t) * b)) + ((((@as(f64, @floatFromInt(@as(i32, 3))) * u) * t) * t) * d)) + (((t * t) * t) * f)) })) orelse return);
                }
            }
            self.cx = c;
            self.cy = d;
        }
        

        pub fn parse(self: *Self1, svg: ?*String) void {
            var index: i32 = 0;
            var mode: u16 = @as(u16, 'M');
            const values: []f64 = array_N67445: { const array_N67445_array = Inheritance.allocateArray(f64, @intCast(6)) catch unreachable; @memset(array_N67445_array, 0.0); break :array_N67445 array_N67445_array; }; defer Inheritance.freeArray(values);
            var count: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
                const jrcl_N67516 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67516);
                const first: u16 = (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "charAt", .{ index })) orelse return);
                if (((Inheritance.jx(std.ascii.isWhitespace(@intCast(first))) orelse return) or (@as(i32, first) == @as(i32, @as(u16, ','))))) {
                    index +%= 1;
                    continue;
                }
                if ((Inheritance.jx(std.ascii.isAlphabetic(@intCast(first))) orelse return)) {
                    mode = first;
                    index +%= 1;
                    if (((@as(i32, mode) == @as(i32, @as(u16, 'z'))) or (@as(i32, mode) == @as(i32, @as(u16, 'Z'))))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "add", .{ (Inheritance.at(Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.points) orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)), 0) orelse return).*, (Inheritance.at(Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.points) orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)), 1) orelse return).* })) orelse return);
                    }
                    continue;
                }
                const start: i32 = index;
                if (((@as(i32, first) == @as(i32, @as(u16, '-'))) or (@as(i32, first) == @as(i32, @as(u16, '+'))))) {
                    index +%= 1;
                }
                while (((index < (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "charAt", .{ index })) orelse return)))) orelse return))) {
                    index +%= 1;
                }
                if (((index < (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "charAt", .{ index })) orelse return)) == @as(i32, @as(u16, '.'))))) {
                    index +%= 1;
                    while (((index < (Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((svg orelse { Inheritance.raiseNull(); return; }), "charAt", .{ index })) orelse return)))) orelse return))) {
                        index +%= 1;
                    }
                }
                const base: f64 = (if ((Inheritance.jx(Inheritance.callStatic(Character, "isLowerCase", .{ mode })) orelse return)) ((if ((@rem(count, @as(i32, 2)) == @as(i32, 0))) self.x else self.y)) else @as(f64, @floatFromInt(@as(i32, 0))));
                _ = value_N68666: { const value_N68666_ja = values; const value_N68666_ji = value_N68678: { const value_N68678_value = count; count +%= 1; break :value_N68678 value_N68678_value; }; const value_N68666_jv = (base + (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(svg.?.substring2(start, index)) orelse return), 10)) orelse return)); (Inheritance.at(value_N68666_ja, value_N68666_ji) orelse return).* = value_N68666_jv; break :value_N68666 {}; };
                switch ((Inheritance.jx(std.ascii.toUpper(@intCast(mode))) orelse return)) {
                    'M', 'L' => {
                        if ((count == @as(i32, 2))) {
                            _ = (Inheritance.jx(Inheritance.call(self, "add", .{ (Inheritance.at(values, 0) orelse return).*, (Inheritance.at(values, 1) orelse return).* })) orelse return);
                            count = 0;
                        }
                        
                    },
                    'C' => {
                        if ((count == @as(i32, 6))) {
                            _ = (Inheritance.jx(Inheritance.call(self, "cubic", .{ (Inheritance.at(values, 0) orelse return).*, (Inheritance.at(values, 1) orelse return).*, (Inheritance.at(values, 2) orelse return).*, (Inheritance.at(values, 3) orelse return).*, (Inheritance.at(values, 4) orelse return).*, (Inheritance.at(values, 5) orelse return).* })) orelse return);
                            count = 0;
                        }
                        
                    },
                    'S' => {
                        if ((count == @as(i32, 4))) {
                            _ = (Inheritance.jx(Inheritance.call(self, "cubic", .{ ((@as(f64, @floatFromInt(@as(i32, 2))) * self.x) - self.cx), ((@as(f64, @floatFromInt(@as(i32, 2))) * self.y) - self.cy), (Inheritance.at(values, 0) orelse return).*, (Inheritance.at(values, 1) orelse return).*, (Inheritance.at(values, 2) orelse return).*, (Inheritance.at(values, 3) orelse return).* })) orelse return);
                            count = 0;
                        }
                        
                    },
                    else => {
                        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unsupported SVG command "), mode) })) orelse return)); return; }
                    },
                }
            }
            if (((count != @as(i32, 0)) or (self.length == @as(f64, @floatFromInt(@as(i32, 0)))))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Incomplete SVG path") })) orelse return)); return; }
            }
        }
    };
    pub const Motion = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Motion";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        track: ?*Track = null,
        x: f64 = 0.0,
        y: f64 = 0.0,
        repeat: bool = false,
        speed_Field: f64 = 0.0,
        target: f64 = 0.0,
        acceleration: f64 = 0.0,
        offset: f64 = 0.0,
        angle_Field: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create3(track: ?*Track, layer: ?*GDGameLayer, repeat: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(track, layer, repeat);
            return this;
        }

        pub fn jinit3(this: *Self1, track: ?*Track, layer: ?*GDGameLayer, repeat: bool) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.track, track);
            this.x = (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))) - (Inheritance.at(Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)), 0) orelse return).*);
            this.y = (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))) - (Inheritance.at(Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd((track orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)), 1) orelse return).*);
            this.repeat = repeat;
        }
    };
};

