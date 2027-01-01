// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// State transitions for built-in sprite button effects with a single idle frame. 
pub const GDButtonEffect = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDButtonEffect";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    mode: ?*String = null,
    state: ?*String = null,
    target_Field: ?*String = null,
    easing: ?*String = null,
    start: i64 = 0,
    duration: i64 = 0,
    from: f64 = 0.0,
    to: f64 = 0.0,
    value_Field: f64 = 0.0,
    color_Field: i32 = 0,
    fromColor: i32 = 0,
    toColor: i32 = 0,
    source: []i32 = &.{},
    output: []i32 = &.{},
    width: i32 = 0,
    height: i32 = 0,
    drawWidth: i32 = 0,
    drawHeight: i32 = 0,
    thickness: i32 = 0,
    edge: i32 = 0,
    outlined: bool = false,
    outline: []i32 = &.{},
    pub var EMPTY: ?*GDButtonEffect = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDButtonEffect.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDButtonEffect");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDButtonEffect");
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
        JavaRc.store(&this.mode, String.literal(""));
        JavaRc.store(&this.state, String.literal(""));
        JavaRc.store(&this.target_Field, String.literal(""));
        JavaRc.store(&this.easing, String.literal(""));
        
        
        
        
        
        this.color_Field = 0xffffff;
        
        
        JavaRc.store(&this.source, array_N66063: { const array_N66063_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66063_array, 0); break :array_N66063 array_N66063_array; });
        JavaRc.store(&this.output, array_N66117: { const array_N66117_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66117_array, 0); break :array_N66117 array_N66117_array; });
        
        
        
        
        
        
        
        JavaRc.store(&this.outline, array_N66353: { const array_N66353_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66353_array, 0); break :array_N66353 array_N66353_array; });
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
        this.initFields();
    }
    

    pub fn create4(mode: ?*String, asset: ?*String, thickness: i32, outline: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(mode, asset, thickness, outline);
        return this;
    }

    pub fn jinit4(this: *Self, mode: ?*String, asset: ?*String, thickness: i32, outline: ?*String) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.mode, mode);
        this.thickness = thickness;
        if (!(Inheritance.jx(Inheritance.call((outline orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            this.edge = (Inheritance.jx(GDRichText.rgb(outline)) orelse return);
        }
        if (((Inheritance.jx(Inheritance.call((mode orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonAnimationName") })) orelse return) or (Inheritance.jx(Inheritance.call((mode orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonAngleTween") })) orelse return))) {
            return;
        }
        const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(asset)) orelse return));
        this.width = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        this.height = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
        JavaRc.store(&this.source, Inheritance.upcast(@TypeOf(this.source), array_N66872: { const array_N66872_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.width *% this.height)) orelse return)) catch unreachable; @memset(array_N66872_array, 0); break :array_N66872 array_N66872_array; }));
        _ = Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ JavaRc.rd(this.source), 0, this.width, 0, 0, this.width, this.height });
    }
    

    pub fn target(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.target_Field));
    }
    

    pub fn value(self: *Self) f64 {
        return self.value_Field;
    }
    

    pub fn color(self: *Self) i32 {
        return self.color_Field;
    }
    

    pub fn ease(self: *Self, t: f64) f64 {
        const JReturn_6 = f64;
        if ((Inheritance.jx(Inheritance.call(String.literal("easeOutQuad").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_6))) {
            return (t * ((@as(f64, @floatFromInt(@as(i32, 2))) - t)));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutQuad").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_6))) {
            return (if ((t < @as(f64, 0.5))) ((@as(f64, @floatFromInt(@as(i32, 2))) * t) * t) else (@as(f64, @floatFromInt(@as(i32, 1))) - ((@as(f64, @floatFromInt(@as(i32, 2))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t)))));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("easeOutBounce").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_6))) {
            if ((t < (@as(f64, @floatFromInt(@as(i32, 1))) / @as(f64, 2.75)))) {
                return ((@as(f64, 7.5625) * t) * t);
            }
            const shift: f64 = (if ((t < (@as(f64, @floatFromInt(@as(i32, 2))) / @as(f64, 2.75)))) @as(f64, 1.5) else (if ((t < (@as(f64, 2.5) / @as(f64, 2.75)))) @as(f64, 2.25) else @as(f64, 2.625)));
            const bump: f64 = (t - (shift / @as(f64, 2.75)));
            return (((@as(f64, 7.5625) * bump) * bump) + ((if ((shift == @as(f64, 1.5))) @as(f64, 0.75) else (if ((shift == @as(f64, 2.25))) @as(f64, 0.9375) else @as(f64, 0.984375)))));
        }
        return t;
    }
    

    // throws Exception
    pub fn update(self: *Self, layer: ?*GDGameLayer, next: ?*String, requested: ?*String, now: i64, easing: ?*String, millis: i64) void {
        const changed: bool = !(Inheritance.jx(Inheritance.call((next orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd(self.state) })) orelse return);
        if (changed) {
            self.duration = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) 0 else millis);
            JavaRc.store(&self.state, next);
            self.start = now;
            JavaRc.store(&self.easing, easing);
            JavaRc.store(&self.target_Field, requested);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonAnimationName") })) orelse return)) {
                if ((!(Inheritance.jx(Inheritance.call((requested orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx(jcall_N68613: { const jcall_N68613_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N68613_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimation", .{ requested })) orelse return) }; break :jcall_N68613 Inheritance.call((jcall_N68613_jo orelse { Inheritance.raiseNull(); return; }), "setAnimation", jcall_N68613_ja); }) orelse return))) {
                    _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
                }
                return;
            }
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonColorTintTween") })) orelse return)) {
                self.fromColor = self.color_Field;
                self.toColor = (Inheritance.jx(GDRichText.rgb(requested)) orelse return);
            } else if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonObjectEffects") })) orelse return)) {
                self.from = self.value_Field;
                self.to = (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(requested, 10)) orelse return);
            }
        } else if ((self.duration == @as(i64, 0))) {
            return;
        }
        const elapsed: i64 = Inheritance.larger(i64, @as(i64, 0), (now -% self.start));
        if ((elapsed >= self.duration)) {
            self.duration = 0;
        }
        const progress: f64 = (if ((self.duration == @as(i64, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else (Inheritance.jx(self.ease((@as(f64, @floatFromInt(elapsed)) / @as(f64, @floatFromInt(self.duration))))) orelse return));
        self.value_Field = (self.from + (((self.to - self.from)) * progress));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonAngleTween") })) orelse return)) {
            _ = (Inheritance.jx(jcall_N69513: { const jcall_N69513_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N69513_ja = .{ Inheritance.number(i16, Inheritance.rounded(i64, self.value_Field)), layer }; break :jcall_N69513 (jcall_N69513_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N69513_ja[0], jcall_N69513_ja[1]); }) orelse return);
            return;
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonScaleTween") })) orelse return)) {
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleX").* = @as(f32, @floatCast(self.value_Field));
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleY").* = @as(f32, @floatCast(self.value_Field));
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonColorTintTween") })) orelse return)) {
            self.color_Field = 0;
            {
                var shift: i32 = 0;
                while ((shift <= @as(i32, 16))) : (shift = (shift +% @as(i32, 8))) {
                const a: i32 = ((Inheritance.shifted(.unsigned, i32, self.fromColor, shift)) & @as(i32, 255));
                const b: i32 = ((Inheritance.shifted(.unsigned, i32, self.toColor, shift)) & @as(i32, 255));
                self.color_Field = (self.color_Field | Inheritance.shifted(.left, i32, Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(a)) + (@as(f64, @floatFromInt(((b -% a)))) * progress)))), shift));
                }
            }
        }
        _ = self.rasterize(layer);
    }
    

    pub fn rasterize(self: *Self, layer: ?*GDGameLayer) void {
        if (((Inheritance.arrayLength(self.source) orelse return) == @as(i32, 0))) {
            return;
        }
        const scale: bool = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonScaleTween") })) orelse return);
        self.drawWidth = Inheritance.larger(i32, @as(i32, 1), (if (scale) Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.width)) * self.value_Field))) else (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width));
        self.drawHeight = Inheritance.larger(i32, @as(i32, 1), (if (scale) Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.height)) * self.value_Field))) else (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height));
        const count: i32 = (self.drawWidth *% self.drawHeight);
        if (((Inheritance.arrayLength(self.output) orelse return) < count)) {
            JavaRc.store(&self.output, Inheritance.upcast(@TypeOf(self.output), array_N71118: { const array_N71118_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(count) orelse return)) catch unreachable; @memset(array_N71118_array, 0); break :array_N71118 array_N71118_array; }));
        }
        const grey: bool = (Inheritance.jx(Inheritance.call(String.literal("BlackAndWhite").?, "equals", .{ JavaRc.rd(self.target_Field) })) orelse return);
        const brightness: f64 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonObjectEffectTween") })) orelse return)) self.value_Field else @as(f64, @floatFromInt(@as(i32, 1))));
        const red: f64 = ((@as(f64, @floatFromInt((((self.color_Field >> 16) & @as(i32, 255))))) * brightness) / @as(f64, @floatFromInt(@as(i32, 255))));
        const green: f64 = ((@as(f64, @floatFromInt((((self.color_Field >> 8) & @as(i32, 255))))) * brightness) / @as(f64, @floatFromInt(@as(i32, 255))));
        const blue: f64 = ((@as(f64, @floatFromInt(((self.color_Field & @as(i32, 255))))) * brightness) / @as(f64, @floatFromInt(@as(i32, 255))));
        {
            var y: i32 = 0;
            while ((y < self.drawHeight)) : (y +%= 1) {
            const row: i32 = (((Inheritance.quotient(i32, (y *% self.height), self.drawHeight) orelse return)) *% self.width);
            {
                var x: i32 = 0;
                while ((x < self.drawWidth)) : (x +%= 1) {
                const px: i32 = (Inheritance.at(self.source, (row +% (Inheritance.quotient(i32, (x *% self.width), self.drawWidth) orelse return))) orelse return).*;
                const r: i32 = Inheritance.smaller(i32, @as(i32, 255), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((((px >> 16) & @as(i32, 255))))) * red))));
                const g: i32 = Inheritance.smaller(i32, @as(i32, 255), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((((px >> 8) & @as(i32, 255))))) * green))));
                const b: i32 = Inheritance.smaller(i32, @as(i32, 255), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(((px & @as(i32, 255))))) * blue))));
                const rgb: i32 = (if (grey) ((@divTrunc(((((r *% @as(i32, 299)) +% (g *% @as(i32, 587))) +% (b *% @as(i32, 114)))), @as(i32, 1000))) *% @as(i32, 0x010101)) else (((r << 16) | (g << 8)) | b));
                (Inheritance.at(JavaRc.rd(self.output), ((y *% self.drawWidth) +% x)) orelse return).* = (((px & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | rgb);
                }
            }
            }
        }
        self.outlined = (Inheritance.jx(Inheritance.call(String.literal("Outline").?, "equals", .{ JavaRc.rd(self.target_Field) })) orelse return);
        if (self.outlined) {
            if (((Inheritance.arrayLength(self.outline) orelse return) != count)) {
                JavaRc.store(&self.outline, Inheritance.upcast(@TypeOf(self.outline), array_N72992: { const array_N72992_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(count) orelse return)) catch unreachable; @memset(array_N72992_array, 0); break :array_N72992 array_N72992_array; }));
            }
            {
                var i: i32 = 0;
                while ((i < count)) : (i +%= 1) {
                (Inheritance.at(JavaRc.rd(self.outline), i) orelse return).* = ((((Inheritance.at(self.output, i) orelse return).* & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | self.edge);
                }
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) bool {
        const JReturn_13 = bool;
        if (((Inheritance.arrayLength(self.output) orelse return Inheritance.none(JReturn_13)) == @as(i32, 0))) {
            return false;
        }
        if (self.outlined) {
            {
                var step: i32 = 0;
                while ((step < @as(i32, 16))) : (step +%= 1) {
                const jrcl_N73371 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73371);
                const dx: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.thickness)) * @cos(((@as(f64, @floatFromInt(step)) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 8))))))));
                const dy: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.thickness)) * @sin(((@as(f64, @floatFromInt(step)) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 8))))))));
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "drawRGB", .{ JavaRc.rd(self.outline), 0, self.drawWidth, (x +% dx), (y +% dy), self.drawWidth, self.drawHeight, true })) orelse return Inheritance.none(JReturn_13));
                }
            }
        }
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }), "drawRGB", .{ JavaRc.rd(self.output), 0, self.drawWidth, x, y, self.drawWidth, self.drawHeight, true })) orelse return Inheritance.none(JReturn_13));
        return true;
    }
};

