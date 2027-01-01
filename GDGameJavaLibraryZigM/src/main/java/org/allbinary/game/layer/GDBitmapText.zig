// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Integer = @import("java/lang/Integer.zig").Integer;
const Character = @import("java/lang/Character.zig").Character;
const Exception = @import("java/lang/Exception.zig").Exception;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;
const Math = @import("java/lang/Math.zig").Math;

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
pub const GDBitmapText = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDBitmapText";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    glyphs: ?*HashMap = null,
    lineHeight: i32 = 0,
    wrap: i32 = 0,
    atlasWidth: i32 = 0,
    scale: f64 = 0.0,
    atlas: []i32 = &.{},
    pixels: []i32 = &.{},
    mask: []i32 = &.{},
    width_Field: i32 = 0,
    height_Field: i32 = 0,
    tint_Field: i32 = 0,
    text_Field: ?*String = null,
    recolor: bool = false,
    outlined: ?*String = null,
    buttonThickness: i32 = 0,
    buttonColor: i32 = 0,
    buttonPixels: []i32 = &.{},
    pub var EMPTY: ?*GDBitmapText = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDBitmapText.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDBitmapText");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDBitmapText");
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
        JavaRc.store(&this.glyphs, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        
        
        JavaRc.store(&this.atlas, array_N65903: { const array_N65903_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65903_array, 0); break :array_N65903 array_N65903_array; });
        JavaRc.store(&this.pixels, array_N65957: { const array_N65957_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65957_array, 0); break :array_N65957 array_N65957_array; });
        JavaRc.store(&this.mask, array_N66011: { const array_N66011_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66011_array, 0); break :array_N66011 array_N66011_array; });
        
        
        
        JavaRc.store(&this.text_Field, String.literal(""));
        this.recolor = true;
        JavaRc.store(&this.outlined, String.literal(""));
        
        
        JavaRc.store(&this.buttonPixels, array_N66299: { const array_N66299_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66299_array, 0); break :array_N66299 array_N66299_array; });
    }
    

    pub fn buttonOutline(self: *Self, thickness: i32, color: ?*String) void {
        if (Object.same(self, JavaRc.rd(GDBitmapText.EMPTY))) {
            return;
        }
        const edge: i32 = (if (((thickness > @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((color orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) (Inheritance.jx(GDRichText.rgb(color)) orelse return) else @as(i32, 0));
        if (((self.buttonThickness == thickness) and (self.buttonColor == edge))) {
            return;
        }
        self.buttonThickness = thickness;
        self.buttonColor = edge;
        self.recolor = true;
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
    }
    

    pub fn create6(asset: ?*String, metrics: ?*String, scale: f64, wrap: i32, tint_: i32, initial: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit6(asset, metrics, scale, wrap, tint_, initial);
        return this;
    }

    pub fn jinit6(this: *Self, asset: ?*String, metrics: ?*String, scale: f64, wrap: i32, tint_: i32, initial: ?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(asset)) orelse return));
        this.atlasWidth = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        JavaRc.store(&this.atlas, Inheritance.upcast(@TypeOf(this.atlas), array_N66959: { const array_N66959_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.atlasWidth *% (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))) orelse return)) catch unreachable; @memset(array_N66959_array, 0); break :array_N66959 array_N66959_array; }));
        _ = (Inheritance.jx(jcall_N67027: { const jcall_N67027_jo = image; const jcall_N67027_ja = .{ JavaRc.rd(this.atlas), 0, this.atlasWidth, 0, 0, this.atlasWidth, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) }; break :jcall_N67027 Inheritance.call((jcall_N67027_jo orelse { Inheritance.raiseNull(); return; }), "getRGB", jcall_N67027_ja); }) orelse return);
        this.scale = scale;
        this.wrap = wrap;
        this.tint_Field = tint_;
        const fields: []?*String = (Inheritance.jx(Inheritance.call((metrics orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return);
        this.lineHeight = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(JavaRc.rd((Inheritance.at(fields, 0) orelse return).*), 10)) orelse return);
        {
            var i: i32 = 1;
            while (((i +% @as(i32, 7)) < (Inheritance.arrayLength(fields) orelse return))) : (i = (i +% @as(i32, 8))) {
            const jrcl_N67392 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67392);
            const glyph: []i32 = array_N67421: { const array_N67421_array = Inheritance.allocateArray(i32, @intCast(7)) catch unreachable; @memset(array_N67421_array, 0); break :array_N67421 array_N67421_array; };
            {
                var k: i32 = 0;
                while ((k < @as(i32, 7))) : (k +%= 1) {
                const jrcl_N67461 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67461);
                _ = value_N67473: { const value_N67473_ja = glyph; const value_N67473_ji = k; const value_N67473_jv = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(JavaRc.rd((Inheritance.at(fields, ((i +% k) +% @as(i32, 1))) orelse return).*), 10)) orelse return); (Inheritance.at(value_N67473_ja, value_N67473_ji) orelse return).* = value_N67473_jv; break :value_N67473 {}; };
                }
            }
            _ = Inheritance.cast([]i32, (Inheritance.jx(jcall_N67667: { const jcall_N67667_jo = JavaRc.rd(this.glyphs); const jcall_N67667_ja = .{ Inheritance.box(@as(i32, (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(JavaRc.rd((Inheritance.at(fields, i) orelse return).*), 10)) orelse return))), glyph }; break :jcall_N67667 Inheritance.call((jcall_N67667_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N67667_ja); }) orelse return));
            }
        }
        const value: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return);
        if (!(Inheritance.jx(Inheritance.call((initial orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            for ((Inheritance.notNull((Inheritance.jx(Inheritance.call((initial orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return)) orelse return)) |code| {
                const jrcl_N67960 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67960);
                _ = JavaRc.rd(code);
                _ = (Inheritance.jx(jcall_N67973: { const jcall_N67973_jo = value; const jcall_N67973_ja = .{ Inheritance.number(u16, (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(code, 10)) orelse return)) }; break :jcall_N67973 Inheritance.call((jcall_N67973_jo orelse { Inheritance.raiseNull(); return; }), "append", jcall_N67973_ja); }) orelse return);
            }
        }
        _ = this.setText((Inheritance.jx(Object.toString(Object.of(value))) orelse return));
    }
    

    pub fn text(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.text_Field));
    }
    

    pub fn tint(self: *Self) i32 {
        return self.tint_Field;
    }
    

    pub fn width(self: *Self) i32 {
        return self.width_Field;
    }
    

    pub fn height(self: *Self) i32 {
        return self.height_Field;
    }
    

    pub fn setTint(self: *Self, color: i32) void {
        if ((!Object.same(self, JavaRc.rd(GDBitmapText.EMPTY)) and (self.tint_Field != color))) {
            self.tint_Field = color;
            self.recolor = true;
        }
    }
    

    pub fn wordWidth(self: *Self, start: i32) i32 {
        const JReturn_12 = i32;
        var length: i32 = 0;
        {
            var i: i32 = start;
            while (((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.text_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "length", .{  })) orelse return Inheritance.none(JReturn_12))) and !(Inheritance.jx(std.ascii.isWhitespace(@intCast((Inheritance.jx(Inheritance.call((JavaRc.rd(self.text_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "charAt", .{ i })) orelse return Inheritance.none(JReturn_12))))) orelse return Inheritance.none(JReturn_12)))) : (i +%= 1) {
            const jrcl_N68754 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68754);
            const glyph: []i32 = Inheritance.cast([]i32, (Inheritance.jx(jcall_N68783: { const jcall_N68783_jo = JavaRc.rd(self.glyphs); const jcall_N68783_ja = .{ Inheritance.box(@as(i32, @as(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.text_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "charAt", .{ i })) orelse return Inheritance.none(JReturn_12))))) }; break :jcall_N68783 Inheritance.call((jcall_N68783_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "get", jcall_N68783_ja); }) orelse return Inheritance.none(JReturn_12)));
            if (!Object.isNull(glyph)) {
                length = (length +% (Inheritance.at(glyph, 6) orelse return Inheritance.none(JReturn_12)).*);
            }
            }
        }
        return length;
    }
    

    pub fn colorGlyphs(self: *Self, symbols: ?*String, rgb: i32) void {
        JavaRc.store(&self.outlined, Inheritance.upcast(@TypeOf(self.outlined), (if ((((rgb & @as(i32, 0xffffff))) == @as(i32, 0xffffff))) symbols else String.literal(""))));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((symbols orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) : (i +%= 1) {
            const jrcl_N69298 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69298);
            const glyph: []i32 = Inheritance.cast([]i32, (Inheritance.jx(jcall_N69327: { const jcall_N69327_jo = JavaRc.rd(self.glyphs); const jcall_N69327_ja = .{ Inheritance.box(@as(i32, @as(i32, (Inheritance.jx(Inheritance.call((symbols orelse { Inheritance.raiseNull(); return; }), "charAt", .{ i })) orelse return)))) }; break :jcall_N69327 Inheritance.call((jcall_N69327_jo orelse { Inheritance.raiseNull(); return; }), "get", jcall_N69327_ja); }) orelse return));
            if (Object.isNull(glyph)) {
                continue;
            }
            {
                var y: i32 = 0;
                while ((y < (Inheritance.at(glyph, 3) orelse return).*)) : (y +%= 1) {
                const start: i32 = (((((Inheritance.at(glyph, 1) orelse return).* +% y)) *% self.atlasWidth) +% (Inheritance.at(glyph, 0) orelse return).*);
                {
                    var x: i32 = 0;
                    while ((x < (Inheritance.at(glyph, 2) orelse return).*)) : (x +%= 1) {
                    (Inheritance.at(JavaRc.rd(self.atlas), (start +% x)) orelse return).* = ((((Inheritance.at(self.atlas, (start +% x)) orelse return).* & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | ((rgb & @as(i32, 0xffffff))));
                    }
                }
                }
            }
            }
        }
    }
    

    pub fn setText(self: *Self, value: ?*String) void {
        if ((Object.same(self, JavaRc.rd(GDBitmapText.EMPTY)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.text_Field) orelse { Inheritance.raiseNull(); return; }), "equals", .{ value })) orelse return))) {
            return;
        }
        JavaRc.store(&self.text_Field, value);
        var maxWidth: i32 = 0;
        {
            var pass: i32 = 0;
            while ((pass < @as(i32, 2))) : (pass +%= 1) {
            const jrcl_N70286 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70286);
            var x: i32 = 0;
            var y: i32 = 0;
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) : (i +%= 1) {
                const jrcl_N70357 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70357);
                const letter: u16 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "charAt", .{ i })) orelse return);
                if ((@as(i32, letter) == @as(i32, @as(u16, '\n')))) {
                    x = 0;
                    y = (y +% self.lineHeight);
                    continue;
                }
                const glyph: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.glyphs) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, @as(i32, letter))) })) orelse return));
                if (Object.isNull(glyph)) {
                    continue;
                }
                if ((((((self.wrap > @as(i32, 0)) and (x > @as(i32, 0))) and (i > @as(i32, 0))) and (Inheritance.jx(std.ascii.isWhitespace(@intCast((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "charAt", .{ (i -% @as(i32, 1)) })) orelse return)))) orelse return)) and ((@as(f64, @floatFromInt(((x +% (Inheritance.jx(self.wordWidth(i)) orelse return))))) * self.scale) > @as(f64, @floatFromInt(self.wrap))))) {
                    x = 0;
                    y = (y +% self.lineHeight);
                }
                if ((pass == @as(i32, 1))) {
                    if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.outlined) orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ letter })) orelse return) >= @as(i32, 0))) {
                        _ = (Inheritance.jx(self.outline(glyph, (x +% (Inheritance.at(glyph, 4) orelse return).*), (y +% (Inheritance.at(glyph, 5) orelse return).*))) orelse return);
                    }
                    _ = (Inheritance.jx(self.drawGlyph(glyph, (x +% (Inheritance.at(glyph, 4) orelse return).*), (y +% (Inheritance.at(glyph, 5) orelse return).*))) orelse return);
                }
                maxWidth = Inheritance.larger(i32, maxWidth, ((x +% (Inheritance.at(glyph, 4) orelse return).*) +% (Inheritance.at(glyph, 2) orelse return).*));
                x = (x +% (Inheritance.at(glyph, 6) orelse return).*);
                }
            }
            if ((pass == @as(i32, 0))) {
                self.width_Field = Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(maxWidth)) * self.scale))));
                self.height_Field = Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(((y +% self.lineHeight)))) * self.scale))));
                JavaRc.store(&self.mask, Inheritance.upcast(@TypeOf(self.mask), array_N71935: { const array_N71935_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width_Field *% self.height_Field)) orelse return)) catch unreachable; @memset(array_N71935_array, 0); break :array_N71935 array_N71935_array; }));
                JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N72016: { const array_N72016_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(self.mask) orelse return)) orelse return)) catch unreachable; @memset(array_N72016_array, 0); break :array_N72016 array_N72016_array; }));
            }
            }
        }
        self.recolor = true;
    }
    

    pub fn drawGlyph(self: *Self, glyph: []i32, dx: i32, dy: i32) void {
        const left: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(dx)) * self.scale)));
        const top: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(dy)) * self.scale)));
        {
            var y: i32 = 0;
            while (((@as(f64, @floatFromInt(y)) < (@as(f64, @floatFromInt((Inheritance.at(glyph, 3) orelse return).*)) * self.scale)) and ((top +% y) < self.height_Field))) : (y +%= 1) {
            if (((top +% y) < @as(i32, 0))) {
                continue;
            }
            {
                var x: i32 = 0;
                while (((@as(f64, @floatFromInt(x)) < (@as(f64, @floatFromInt((Inheritance.at(glyph, 2) orelse return).*)) * self.scale)) and ((left +% x) < self.width_Field))) : (x +%= 1) {
                if (((left +% x) < @as(i32, 0))) {
                    continue;
                }
                const pixel: i32 = (Inheritance.at(self.atlas, ((((((Inheritance.at(glyph, 1) orelse return).* +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(y)) / self.scale))))) *% self.atlasWidth) +% (Inheritance.at(glyph, 0) orelse return).*) +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(x)) / self.scale))))) orelse return).*;
                if (((Inheritance.shifted(.unsigned, i32, pixel, 24)) != @as(i32, 0))) {
                    (Inheritance.at(JavaRc.rd(self.mask), (((((top +% y)) *% self.width_Field) +% left) +% x)) orelse return).* = pixel;
                }
                }
            }
            }
        }
    }
    

    pub fn outline(self: *Self, glyph: []i32, dx: i32, dy: i32) void {
        const left: i32 = Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(dx)) * self.scale)));
        const top: i32 = Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(dy)) * self.scale)));
        {
            var y: i32 = 0;
            while ((@as(f64, @floatFromInt(y)) < (@as(f64, @floatFromInt((Inheritance.at(glyph, 3) orelse return).*)) * self.scale))) : (y +%= 1) {
            {
                var x: i32 = 0;
                while ((@as(f64, @floatFromInt(x)) < (@as(f64, @floatFromInt((Inheritance.at(glyph, 2) orelse return).*)) * self.scale))) : (x +%= 1) {
                const pixel: i32 = (Inheritance.at(self.atlas, ((((((Inheritance.at(glyph, 1) orelse return).* +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(y)) / self.scale))))) *% self.atlasWidth) +% (Inheritance.at(glyph, 0) orelse return).*) +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(x)) / self.scale))))) orelse return).*;
                if (((Inheritance.shifted(.unsigned, i32, pixel, 24)) < @as(i32, 128))) {
                    continue;
                }
                {
                    var row: i32 = Inheritance.larger(i32, @as(i32, 0), ((top +% y) -% @as(i32, 1)));
                    while ((row <= Inheritance.smaller(i32, (self.height_Field -% @as(i32, 1)), ((top +% y) +% @as(i32, 1))))) : (row +%= 1) {
                    {
                        var col: i32 = Inheritance.larger(i32, @as(i32, 0), ((left +% x) -% @as(i32, 1)));
                        while ((col <= Inheritance.smaller(i32, (self.width_Field -% @as(i32, 1)), ((left +% x) +% @as(i32, 1))))) : (col +%= 1) {
                        const index: i32 = ((row *% self.width_Field) +% col);
                        if (((Inheritance.at(self.mask, index) orelse return).* == @as(i32, 0))) {
                            (Inheritance.at(JavaRc.rd(self.mask), index) orelse return).* = @as(i32, @bitCast(@as(u32, 0xff202020)));
                        }
                        }
                    }
                    }
                }
                }
            }
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        if (((Inheritance.arrayLength(self.pixels) orelse return) == @as(i32, 0))) {
            return;
        }
        if (self.recolor) {
            if (((self.buttonThickness > @as(i32, 0)) and ((Inheritance.arrayLength(self.buttonPixels) orelse return) != (Inheritance.arrayLength(self.mask) orelse return)))) {
                JavaRc.store(&self.buttonPixels, Inheritance.upcast(@TypeOf(self.buttonPixels), array_N75100: { const array_N75100_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(self.mask) orelse return)) orelse return)) catch unreachable; @memset(array_N75100_array, 0); break :array_N75100 array_N75100_array; }));
            }
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(self.mask) orelse return))) : (i +%= 1) {
                const pixel: i32 = (Inheritance.at(self.mask, i) orelse return).*;
                if ((self.buttonThickness > @as(i32, 0))) {
                    (Inheritance.at(JavaRc.rd(self.buttonPixels), i) orelse return).* = (((pixel & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | ((self.buttonColor & @as(i32, 0xffffff))));
                }
                const red: i32 = @divTrunc(((((Inheritance.shifted(.unsigned, i32, pixel, 16)) & @as(i32, 255))) *% (((Inheritance.shifted(.unsigned, i32, self.tint_Field, 16)) & @as(i32, 255)))), @as(i32, 255));
                const green: i32 = @divTrunc(((((Inheritance.shifted(.unsigned, i32, pixel, 8)) & @as(i32, 255))) *% (((Inheritance.shifted(.unsigned, i32, self.tint_Field, 8)) & @as(i32, 255)))), @as(i32, 255));
                const blue: i32 = @divTrunc((((pixel & @as(i32, 255))) *% ((self.tint_Field & @as(i32, 255)))), @as(i32, 255));
                (Inheritance.at(JavaRc.rd(self.pixels), i) orelse return).* = (((((pixel & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | ((red << 16))) | ((green << 8))) | blue);
                }
            }
            self.recolor = false;
        }
        if ((self.buttonThickness > @as(i32, 0))) {
            {
                var step: i32 = 0;
                while ((step < @as(i32, 16))) : (step +%= 1) {
                const jrcl_N76123 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76123);
                const dx: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.buttonThickness)) * @cos(((@as(f64, @floatFromInt(step)) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 8))))))));
                const dy: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.buttonThickness)) * @sin(((@as(f64, @floatFromInt(step)) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 8))))))));
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.buttonPixels), 0, self.width_Field, (x +% dx), (y +% dy), self.width_Field, self.height_Field, true })) orelse return);
                }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, self.width_Field, x, y, self.width_Field, self.height_Field, true });
    }
};

