// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const GDInstructionOperands = @import("org/allbinary/game/canvas/GDInstructionOperands.zig").GDInstructionOperands;
const System = @import("java/lang/System.zig").System;
const Math = @import("java/lang/Math.zig").Math;

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
pub const GDRecolorizer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDRecolorizer";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    rules: []?*Rule = &.{},
    sources: [][]?*GDWorldImage = &.{},
    rendered: ?*HashMap = null,
    pub var EMPTY: ?*GDRecolorizer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDRecolorizer.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDRecolorizer");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDRecolorizer");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        
        
        JavaRc.store(&this.rendered, (Inheritance.jx(HashMap.create()) orelse return));
    }
    

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.rules, Inheritance.upcast(@TypeOf(this.rules), array_N65904: { const array_N65904_array = Inheritance.allocateArray(?*Rule, @intCast(0)) catch unreachable; @memset(array_N65904_array, null); break :array_N65904 array_N65904_array; }));
        JavaRc.store(&this.sources, Inheritance.upcast(@TypeOf(this.sources), array_N65957: { const array_N65957_array = Inheritance.allocateArray([]?*GDWorldImage, @intCast(0)) catch unreachable; const array_N65957_d2: usize = @intCast(0); for (array_N65957_array) |*array_N65957_row| { JavaRc.init(array_N65957_row, Inheritance.allocateArray(?*GDWorldImage, array_N65957_d2) catch unreachable); @memset(array_N65957_row.*, null); } break :array_N65957 array_N65957_array; }));
    }
    

    pub fn create3(previous: ?*GDRecolorizer, sources: [][]?*GDWorldImage, rule: ?*Rule) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(previous, sources, rule);
        return this;
    }

    pub fn jinit3(this: *Self, previous: ?*GDRecolorizer, sources: [][]?*GDWorldImage, rule: ?*Rule) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.sources, sources);
        JavaRc.store(&this.rules, Inheritance.upcast(@TypeOf(this.rules), array_N66080: { const array_N66080_array = Inheritance.allocateArray(?*Rule, (Inheritance.arraySize(((Inheritance.arrayLength((previous orelse { Inheritance.raiseNull(); return; }).rules) orelse return) +% @as(i32, 1))) orelse return)) catch unreachable; @memset(array_N66080_array, null); break :array_N66080 array_N66080_array; }));
        _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd((previous orelse { Inheritance.raiseNull(); return; }).rules), 0, JavaRc.rd(this.rules), 0, (Inheritance.arrayLength((previous orelse { Inheritance.raiseNull(); return; }).rules) orelse return))) orelse return);
        JavaRc.store(&(Inheritance.at(JavaRc.rd(this.rules), (Inheritance.arrayLength((previous orelse { Inheritance.raiseNull(); return; }).rules) orelse return)) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.rules), (Inheritance.arrayLength((previous orelse { Inheritance.raiseNull(); return; }).rules) orelse return)) orelse return).*), rule));
    }
    

    pub fn apply(pixels: []i32, rules: []?*Rule) void {
        if (Self.jclinit()) return Inheritance.none(void);
        const pixel: ?*Hsl = (Inheritance.jx(Hsl.create1(0)) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(pixels) orelse return))) : (i +%= 1) {
            const jrcl_N70249 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70249);
            const color: i32 = (Inheritance.at(pixels, i) orelse return).*;
            if (((Inheritance.shifted(.unsigned, i32, color, 24)) == @as(i32, 0))) {
                continue;
            }
            _ = (Inheritance.jx((pixel orelse { Inheritance.raiseNull(); return; }).set(color)) orelse return);
            {
                var j: i32 = ((Inheritance.arrayLength(rules) orelse return) -% @as(i32, 1));
                while ((j >= @as(i32, 0))) : (j -%= 1) {
                const jrcl_N70417 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70417);
                if ((Inheritance.jx((JavaRc.rd((Inheritance.at(rules, j) orelse return).*) orelse { Inheritance.raiseNull(); return; }).matches(pixel)) orelse return)) {
                    _ = value_N70493: { const value_N70493_ja = pixels; const value_N70493_ji = i; const value_N70493_jv = (((color & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | (Inheritance.jx((JavaRc.rd((Inheritance.at(rules, j) orelse return).*) orelse { Inheritance.raiseNull(); return; }).rgb(pixel)) orelse return)); (Inheritance.at(value_N70493_ja, value_N70493_ji) orelse return).* = value_N70493_jv; break :value_N70493 {}; };
                    break;
                }
                }
            }
            }
        }
    }
    

    pub fn frame(self: *Self, animation: i32, frame_: i32) ?*GDWorldImage {
        const JReturn_13 = ?*GDWorldImage;
        const frames: []?*GDWorldImage = JavaRc.rd((Inheritance.at(JavaRc.rd(self.sources), Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, animation, ((Inheritance.arrayLength(self.sources) orelse return Inheritance.none(JReturn_13)) -% @as(i32, 1))))) orelse return Inheritance.none(JReturn_13)).*);
        const source: ?*GDWorldImage = Inheritance.upcast(?*GDWorldImage, JavaRc.rd((Inheritance.at(frames, Inheritance.callStatic(Math, "floorMod", .{ frame_, (Inheritance.arrayLength(frames) orelse return Inheritance.none(JReturn_13)) })) orelse return Inheritance.none(JReturn_13)).*));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.rendered) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "containsKey", .{ source })) orelse return Inheritance.none(JReturn_13))) {
            const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).getSource()) orelse return Inheritance.none(JReturn_13)));
            const width: i32 = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getWidth", .{  })) orelse return Inheritance.none(JReturn_13));
            const height: i32 = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getHeight", .{  })) orelse return Inheritance.none(JReturn_13));
            const pixels: []i32 = array_N71428: { const array_N71428_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return Inheritance.none(JReturn_13))) catch unreachable; @memset(array_N71428_array, 0); break :array_N71428 array_N71428_array; };
            _ = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "getRGB", .{ pixels, 0, width, 0, 0, width, height })) orelse return Inheritance.none(JReturn_13));
            _ = (Inheritance.jx(GDRecolorizer.apply(pixels, JavaRc.rd(self.rules))) orelse return Inheritance.none(JReturn_13));
            const mapped: ?*GDWorldImage = (Inheritance.jx(Inheritance.callStatic(GDWorldImage, "create1", .{ image })) orelse return Inheritance.none(JReturn_13));
            _ = (Inheritance.jx((mapped orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).setFrame(pixels)) orelse return Inheritance.none(JReturn_13));
            _ = Inheritance.cast(?*GDWorldImage, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rendered) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "put", .{ source, mapped })) orelse return Inheritance.none(JReturn_13)));
        }
        return Inheritance.upcast(?*GDWorldImage, Inheritance.cast(?*GDWorldImage, Inheritance.call((JavaRc.rd(self.rendered) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "get", .{ source })));
    }
    pub const Hsl = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Hsl";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        hue: f64 = 0.0,
        saturation: f64 = 0.0,
        lightness: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create1(color: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(color);
            return this;
        }

        pub fn jinit1(this: *Self1, color: i32) void {
            _ = &this;
            this.initFields();
            _ = Inheritance.call(this, "set", .{ color });
        }
        

        pub fn set(self: *Self1, color: i32) void {
            const r: f64 = (@as(f64, @floatFromInt((((color >> 16) & @as(i32, 255))))) / @as(f64, 255.0));
            const g: f64 = (@as(f64, @floatFromInt((((color >> 8) & @as(i32, 255))))) / @as(f64, 255.0));
            const b: f64 = (@as(f64, @floatFromInt(((color & @as(i32, 255))))) / @as(f64, 255.0));
            const high: f64 = Inheritance.larger(f64, r, Inheritance.larger(f64, g, b));
            const low: f64 = Inheritance.smaller(f64, r, Inheritance.smaller(f64, g, b));
            const range: f64 = (high - low);
            self.lightness = (((high + low)) / @as(f64, @floatFromInt(@as(i32, 2))));
            if ((range == @as(f64, @floatFromInt(@as(i32, 0))))) {
                self.hue = @as(f64, @floatFromInt(@as(i32, 0)));
                self.saturation = @as(f64, @floatFromInt(@as(i32, 0)));
            } else {
                self.saturation = (range / ((if ((self.lightness > @as(f64, 0.5))) ((@as(f64, @floatFromInt(@as(i32, 2))) - high) - low) else (high + low))));
                if ((high == r)) {
                    self.hue = ((((g - b)) / range) + @as(f64, @floatFromInt(((if ((g < b)) @as(i32, 6) else @as(i32, 0))))));
                } else if ((high == g)) {
                    self.hue = ((((b - r)) / range) + @as(f64, @floatFromInt(@as(i32, 2))));
                } else {
                    self.hue = ((((r - g)) / range) + @as(f64, @floatFromInt(@as(i32, 4))));
                }
                self.hue = (self.hue / @as(f64, 6));
            }
        }
    };
    pub const Rule = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Rule";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        from: ?*Hsl = null,
        to: ?*Hsl = null,
        hueScope: f64 = 0.0,
        saturationScope: f64 = 0.0,
        lightnessScope: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create5(from: i32, to: i32, hue: f64, saturation: f64, lightness: f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit5(from, to, hue, saturation, lightness);
            return this;
        }

        pub fn jinit5(this: *Self1, from: i32, to: i32, hue: f64, saturation: f64, lightness: f64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.from, (Inheritance.jx(Hsl.create1(from)) orelse return));
            JavaRc.store(&this.to, (Inheritance.jx(Hsl.create1(to)) orelse return));
            this.hueScope = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (hue / @as(f64, @floatFromInt(@as(i32, 360)))));
            this.saturationScope = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (saturation / @as(f64, @floatFromInt(@as(i32, 100)))));
            this.lightnessScope = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (lightness / @as(f64, @floatFromInt(@as(i32, 100)))));
        }
        

        pub fn clamp(value: f64) f64 {
            return Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), value));
        }
        

        pub fn wrap(value: f64) f64 {
            return (value - @floor(value));
        }
        

        pub fn matches(self: *Self1, pixel: ?*Hsl) bool {
            const JReturn_8 = bool;
            const difference: f64 = ((Inheritance.jx(Inheritance.callStatic(Rule, "wrap", .{ (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).hue - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).hue) + @as(f64, 0.5)) })) orelse return Inheritance.none(JReturn_8)) - @as(f64, 0.5));
            return (((((self.hueScope >= @as(f64, 0.5)) or (Inheritance.abs(difference) <= self.hueScope))) and (Inheritance.abs(((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).saturation - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).saturation)) <= self.saturationScope)) and (Inheritance.abs(((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).lightness - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).lightness)) <= self.lightnessScope));
        }
        

        pub fn rgb(self: *Self1, pixel: ?*Hsl) i32 {
            const JReturn_9 = i32;
            const hue: f64 = (@as(f64, @floatFromInt(@as(i32, 360))) * ((if (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).saturation == @as(f64, @floatFromInt(@as(i32, 0))))) (self.to orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).hue else (Inheritance.jx(Inheritance.callStatic(Rule, "wrap", .{ (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).hue - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).hue) + (self.to orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).hue) })) orelse return Inheritance.none(JReturn_9)))));
            const saturation: f64 = (if (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).lightness > @as(f64, 0.999))) (self.to orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).saturation else (Inheritance.jx(Inheritance.callStatic(Rule, "clamp", .{ (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).saturation + (self.to orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).saturation) - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).saturation) })) orelse return Inheritance.none(JReturn_9)));
            const lightness: f64 = (Inheritance.jx(Inheritance.callStatic(Rule, "clamp", .{ (((pixel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).lightness + (self.to orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).lightness) - (self.from orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).lightness) })) orelse return Inheritance.none(JReturn_9));
            return ((((Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 0)) orelse return Inheritance.none(JReturn_9)) << 16) | ((Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 8)) orelse return Inheritance.none(JReturn_9)) << 8)) | (Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 4)) orelse return Inheritance.none(JReturn_9)));
        }
    };
};

