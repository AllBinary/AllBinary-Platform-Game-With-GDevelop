// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const Math = @import("java/lang/Math.zig").Math;

// Screen-space speech bubble with a multiline label and optional name tag. 
pub const GDChatBubble = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDChatBubble";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    background: i32 = 0,
    tag: i32 = 0,
    message: ?*String = null,
    title: ?*String = null,
    lines: []?*String = &.{},
    x: i32 = 0,
    y: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    style: ?*GDRichText = null,
    nameStyle: ?*GDRichText = null,
    nameLayers: []?*GDGameLayer = &.{},
    pixels: []i32 = &.{},
    heading: []i32 = &.{},
    pub var NONE: ?*GDChatBubble = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, (Inheritance.jx(GDChatBubble.create2(String.literal("255;255;255"), String.literal(""))) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDChatBubble");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDChatBubble");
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
        
        
        JavaRc.store(&this.message, String.literal(""));
        JavaRc.store(&this.title, String.literal(""));
        JavaRc.store(&this.lines, array_N65854: { const array_N65854_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N65854_array, null); break :array_N65854 array_N65854_array; });
        
        
        
        
        JavaRc.store(&this.style, (Inheritance.jx(GDRichText.create()) orelse return));
        JavaRc.store(&this.nameStyle, (Inheritance.jx(GDRichText.create()) orelse return));
        JavaRc.store(&this.nameLayers, array_N66753: { const array_N66753_array = Inheritance.allocateArray(?*GDGameLayer, @intCast(0)) catch unreachable; @memset(array_N66753_array, null); break :array_N66753 array_N66753_array; });
        JavaRc.store(&this.pixels, array_N67037: { const array_N67037_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N67037_array, 0); break :array_N67037 array_N67037_array; });
        JavaRc.store(&this.heading, array_N67091: { const array_N67091_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N67091_array, 0); break :array_N67091 array_N67091_array; });
    }
    

    pub fn create2(background: ?*String, tag: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(background, tag);
        return this;
    }

    pub fn jinit2(this: *Self, background: ?*String, tag: ?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.background = (Inheritance.jx(GDRichText.rgb(background)) orelse return);
        this.tag = (if ((Inheritance.jx(Inheritance.call((tag orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) this.background else (Inheritance.jx(GDRichText.rgb(tag)) orelse return));
    }
    

    pub fn update(self: *Self, x: i32, y: i32, message: ?*String, title: ?*String) void {
        self.x = x;
        self.y = y;
        JavaRc.store(&self.title, title);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.message) orelse { Inheritance.raiseNull(); return; }), "equals", .{ message })) orelse return)) {
            JavaRc.store(&self.message, message);
            JavaRc.store(&self.lines, Inheritance.upcast(@TypeOf(self.lines), (Inheritance.jx(Inheritance.call((message orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal("\n"), -1 })) orelse return)));
        }
    }
    

    pub fn nameLayer(self: *Self, layer: ?*GDGameLayer) void {
        if ((((Inheritance.arrayLength(self.nameLayers) orelse return) == @as(i32, 0)) or !Object.same(JavaRc.rd((Inheritance.at(self.nameLayers, 0) orelse return).*), layer))) {
            JavaRc.store(&self.nameLayers, Inheritance.upcast(@TypeOf(self.nameLayers), Inheritance.arrayDupe(?*GDGameLayer, &[_]?*GDGameLayer{ Inheritance.upcast(?*GDGameLayer, layer) })));
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, layer: ?*GDGameLayer) void {
        Inheritance.fieldPointer((JavaRc.rd(self.style) orelse { Inheritance.raiseNull(); return; }), "size").* = (if (((Inheritance.arrayLength(self.lines) orelse return) > @as(i32, 4))) @as(i32, 16) else @as(i32, 20));
        Inheritance.fieldPointer((JavaRc.rd(self.style) orelse { Inheritance.raiseNull(); return; }), "color").* = 0;
        const w: i32 = Inheritance.larger(i32, @as(i32, 100), ((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width +% @as(i32, 48)));
        const h: i32 = Inheritance.larger(i32, @as(i32, 60), ((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height +% @as(i32, 36)));
        const px: i32 = (self.x -% @as(i32, 32));
        const py: i32 = ((self.y -% @as(i32, 24)) -% h);
        if (((w != self.width) or (h != self.height))) {
            self.width = w;
            self.height = h;
            JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N67804: { const array_N67804_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((w *% ((h +% @as(i32, 24))))) orelse return)) catch unreachable; @memset(array_N67804_array, 0); break :array_N67804 array_N67804_array; }));
            {
                var row: i32 = 0;
                while ((row < (h +% @as(i32, 24)))) : (row +%= 1) {
                const radius: i32 = Inheritance.larger(i32, @as(i32, 0), (@as(i32, 10) -% Inheritance.smaller(i32, row, ((h -% @as(i32, 1)) -% row))));
                const inset: i32 = (if ((row < h)) (@as(i32, 10) -% Inheritance.toInteger(i32, @sqrt(@as(f64, @floatFromInt((@as(i32, 100) -% (radius *% radius))))))) else @as(i32, 0));
                const start: i32 = (if ((row < h)) inset else @as(i32, 32));
                const end: i32 = (if ((row < h)) (w -% inset) else (((@as(i32, 32) +% h) +% @as(i32, 24)) -% row));
                {
                    var col: i32 = start;
                    while ((col < end)) : (col +%= 1) {
                    (Inheritance.at(JavaRc.rd(self.pixels), ((row *% w) +% col)) orelse return).* = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.background);
                    }
                }
                }
            }
        }
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, w, px, py, w, (h +% @as(i32, 24)), true })) orelse return);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.title) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            const labelWidth: i32 = (@as(i32, 15) +% ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.title) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) *% @as(i32, 10)));
            if (((Inheritance.arrayLength(self.heading) orelse return) != (labelWidth *% @as(i32, 24)))) {
                JavaRc.store(&self.heading, Inheritance.upcast(@TypeOf(self.heading), array_N69042: { const array_N69042_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((labelWidth *% @as(i32, 24))) orelse return)) catch unreachable; @memset(array_N69042_array, 0); break :array_N69042 array_N69042_array; }));
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength(self.heading) orelse return))) : (i +%= 1) {
                    (Inheritance.at(JavaRc.rd(self.heading), i) orelse return).* = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.tag);
                    }
                }
            }
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.heading), 0, labelWidth, (px -% @as(i32, 3)), (py -% @as(i32, 15)), labelWidth, 24, true })) orelse return);
            if (((Inheritance.arrayLength(self.nameLayers) orelse return) != @as(i32, 0))) {
                Inheritance.fieldPointer((JavaRc.rd(self.nameStyle) orelse { Inheritance.raiseNull(); return; }), "size").* = 15;
                Inheritance.fieldPointer((JavaRc.rd(self.nameStyle) orelse { Inheritance.raiseNull(); return; }), "color").* = 0xffffff;
                _ = (Inheritance.jx((JavaRc.rd(self.nameStyle) orelse { Inheritance.raiseNull(); return; }).paint(graphics, JavaRc.rd((Inheritance.at(self.nameLayers, 0) orelse return).*), (px +% @as(i32, 4)), (py -% @as(i32, 12)))) orelse return);
            }
        }
        if (!(Inheritance.jx((JavaRc.rd(self.style) orelse { Inheritance.raiseNull(); return; }).paint(graphics, layer, (px +% @as(i32, 24)), (py +% @as(i32, 18)))) orelse return)) {
            _ = (Inheritance.jx(self.fallback(graphics)) orelse return);
        }
    }
    

    pub fn fallback(self: *Self, graphics: ?*Graphics) void {
        const font: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const row: i32 = (Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
        var longest: i32 = (Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "stringWidth", .{ JavaRc.rd(self.title) })) orelse return);
        for ((Inheritance.notNull(JavaRc.rd(self.lines)) orelse return)) |line| {
            const jrcl_N70062 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70062);
            _ = JavaRc.rd(line);
            longest = Inheritance.larger(i32, longest, (Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "stringWidth", .{ line })) orelse return));
        }
        const left: i32 = (self.x -% @as(i32, 32));
        const top: i32 = ((self.y -% @as(i32, 24)) -% self.height);
        const previous: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ self.background })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "fillRoundRect", .{ left, top, (longest +% @as(i32, 48)), ((row *% (Inheritance.arrayLength(self.lines) orelse return)) +% @as(i32, 36)), 20, 20 })) orelse return);
        {
            var index: i32 = 0;
            while ((index < @as(i32, 25))) : (index +%= 1) {
            const jrcl_N70596 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70596);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ self.x, (self.y -% index), (self.x +% index), (self.y -% index) })) orelse return);
            }
        }
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ 0 })) orelse return);
        {
            var index: i32 = 0;
            while ((index < (Inheritance.arrayLength(self.lines) orelse return))) : (index +%= 1) {
            const jrcl_N70858 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70858);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawString", .{ JavaRc.rd((Inheritance.at(self.lines, index) orelse return).*), (left +% @as(i32, 24)), ((top +% @as(i32, 18)) +% (index *% row)), (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse return);
            }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.title) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ self.tag })) orelse return);
            _ = (Inheritance.jx(jcall_N71238: { const jcall_N71238_jo = graphics; const jcall_N71238_ja = .{ (left -% @as(i32, 3)), (top -% @divTrunc(row, @as(i32, 2))), ((Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "stringWidth", .{ JavaRc.rd(self.title) })) orelse return) +% @as(i32, 16)), (row +% @as(i32, 6)), 10, 10 }; break :jcall_N71238 Inheritance.call((jcall_N71238_jo orelse { Inheritance.raiseNull(); return; }), "fillRoundRect", jcall_N71238_ja); }) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ 0xffffff })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawString", .{ JavaRc.rd(self.title), (left +% @as(i32, 4)), ((top -% @divTrunc(row, @as(i32, 2))) +% @as(i32, 3)), (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse return);
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ previous });
    }
};

