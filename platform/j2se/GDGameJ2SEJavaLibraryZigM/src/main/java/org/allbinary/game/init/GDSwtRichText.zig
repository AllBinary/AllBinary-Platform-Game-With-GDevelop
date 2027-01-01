// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BasicStroke = @import("java/awt/BasicStroke.zig").BasicStroke;
// const Color = @import("java/awt/Color.zig").Color;
// const Font = @import("java/awt/Font.zig").Font;
// const Graphics2D = @import("java/awt/Graphics2D.zig").Graphics2D;
// const RenderingHints = @import("java/awt/RenderingHints.zig").RenderingHints;
// const Shape = @import("java/awt/Shape.zig").Shape;
// const FontRenderContext = @import("java/awt/font/FontRenderContext.zig").FontRenderContext;
// const LineBreakMeasurer = @import("java/awt/font/LineBreakMeasurer.zig").LineBreakMeasurer;
// const TextAttribute = @import("java/awt/font/TextAttribute.zig").TextAttribute;
// const TextLayout = @import("java/awt/font/TextLayout.zig").TextLayout;
// const AffineTransform = @import("java/awt/geom/AffineTransform.zig").AffineTransform;
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
// const DataBufferInt = @import("java/awt/image/DataBufferInt.zig").DataBufferInt;
// const AttributedString = @import("java/text/AttributedString.zig").AttributedString;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Locale = @import("java/util/Locale.zig").Locale;
// const Objects = @import("java/util/Objects.zig").Objects;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const Integer = @import("java/lang/Integer.zig").Integer;
const Float = @import("java/lang/Float.zig").Float;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;
const Renderer = GDRichText.Renderer;

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
pub const GDSwtRichText = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtRichText";
    base: Renderer = undefined,
    cache: ?*WeakHashMap = null,
    pub var CONTEXT: ?*FontRenderContext = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&CONTEXT, (Inheritance.jx(Inheritance.callStatic(FontRenderContext, "create3", .{ (Inheritance.jx(AffineTransform.create()) orelse return), true, true })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.init.GDSwtRichText");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.init.GDSwtRichText");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(Renderer)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.cache, (Inheritance.jx(WeakHashMap.create()) orelse return));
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn parse(source: ?*String, base: ?*GDRichText, spans: ?*ArrayList) ?*String {
        const JReturn_10 = ?*String;
        if (Self.jclinit()) return Inheritance.none(?*String);
        const stack: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_10));
        const plain: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return Inheritance.none(JReturn_10));
        var current: ?*Span = (Inheritance.jx(Inheritance.callStatic(Span, "create1", .{ base })) orelse return Inheritance.none(JReturn_10));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "length", .{  })) orelse return Inheritance.none(JReturn_10)))) : (i +%= 1) {
            const jrcl_N70042 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70042);
            const ch: u16 = (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "charAt", .{ i })) orelse return Inheritance.none(JReturn_10));
            if ((Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "markup").* and (@as(i32, ch) == @as(i32, @as(u16, '['))))) {
                const end: i32 = (Inheritance.jx(source.?.indexOf2(@as(u16, ']'), (i +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_10));
                if ((end > i)) {
                    const tag: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(source.?.substring2((i +% @as(i32, 1)), end)) orelse return Inheritance.none(JReturn_10)));
                    const close: bool = ((Inheritance.jx(Inheritance.call((tag orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "startsWith", .{ String.literal("/") })) orelse return Inheritance.none(JReturn_10)) and !(Inheritance.jx(Inheritance.call((stack orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_10)));
                    const next: ?*Span = Inheritance.upcast(?*Span, (if (close) (Inheritance.jx(Inheritance.callStatic(Span, "create1", .{ Inheritance.cast(?*Span, (Inheritance.jx(jcall_N70574: { const jcall_N70574_jo = stack; const jcall_N70574_ja = .{ ((Inheritance.jx(Inheritance.call((stack orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "size", .{  })) orelse return Inheritance.none(JReturn_10)) -% @as(i32, 1)) }; break :jcall_N70574 Inheritance.call((jcall_N70574_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "get", jcall_N70574_ja); }) orelse return Inheritance.none(JReturn_10))) })) orelse return Inheritance.none(JReturn_10)) else (Inheritance.jx(Inheritance.callStatic(Span, "create1", .{ current })) orelse return Inheritance.none(JReturn_10))));
                    if ((close or (Inheritance.jx((next orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).apply(tag)) orelse return Inheritance.none(JReturn_10)))) {
                        _ = value_N70721: { const value_N70721_jo = current; const value_N70721_jv = (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "length", .{  })) orelse return Inheritance.none(JReturn_10)); Inheritance.fieldPointer((value_N70721_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "end").* = value_N70721_jv; break :value_N70721 {}; };
                        if (((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).end > (current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).begin)) {
                            _ = (Inheritance.jx(Inheritance.call((spans orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "add", .{ current })) orelse return Inheritance.none(JReturn_10));
                        }
                        if (close) {
                            _ = Inheritance.cast(?*Span, (Inheritance.jx(jcall_N70938: { const jcall_N70938_jo = stack; const jcall_N70938_ja = .{ ((Inheritance.jx(Inheritance.call((stack orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "size", .{  })) orelse return Inheritance.none(JReturn_10)) -% @as(i32, 1)) }; break :jcall_N70938 Inheritance.call((jcall_N70938_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "remove", jcall_N70938_ja); }) orelse return Inheritance.none(JReturn_10)));
                        } else {
                            _ = (Inheritance.jx(Inheritance.call((stack orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "add", .{ current })) orelse return Inheritance.none(JReturn_10));
                        }
                        current = JavaRc.hold(jrcl_N70042 - 1, next);
                        _ = value_N71037: { const value_N71037_jo = current; const value_N71037_jv = (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "length", .{  })) orelse return Inheritance.none(JReturn_10)); Inheritance.fieldPointer((value_N71037_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "begin").* = value_N71037_jv; break :value_N71037 {}; };
                        i = end;
                        continue;
                    }
                }
            }
            if ((@as(i32, ch) != @as(i32, @as(u16, '\r')))) {
                _ = (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "append", .{ ch })) orelse return Inheritance.none(JReturn_10));
            }
            }
        }
        _ = value_N71300: { const value_N71300_jo = current; const value_N71300_jv = (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "length", .{  })) orelse return Inheritance.none(JReturn_10)); Inheritance.fieldPointer((value_N71300_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "end").* = value_N71300_jv; break :value_N71300 {}; };
        if (((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).end > (current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).begin)) {
            _ = (Inheritance.jx(Inheritance.call((spans orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "add", .{ current })) orelse return Inheritance.none(JReturn_10));
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(plain)));
    }
    

    pub fn paint(self: *Self, style: ?*GDRichText, graphics: ?*Graphics, layer: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_18 = bool;
        const content: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).Text()) orelse return Inheritance.none(JReturn_18)));
        const signature: i32 = (Inheritance.jx(Inheritance.callStatic(Objects, "hash", .{ JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "family").*), JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "align").*), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "size").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "color").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "wrap").*))), Inheritance.box(@as(bool, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shadow").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shadowColor").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "outline").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "outlineWidth").*))), Inheritance.box(@as(i32, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "distance").*))), Inheritance.box(@as(f64, JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "direction").*))) })) orelse return Inheritance.none(JReturn_18));
        var frame: ?*Frame = Inheritance.upcast(?*Frame, Inheritance.cast(?*Frame, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cache) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "get", .{ style })) orelse return Inheritance.none(JReturn_18))));
        if (((Object.isNull(frame) or ((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).signature != signature)) or !(Inheritance.jx(Inheritance.call((JavaRc.rd((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).source) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "equals", .{ content })) orelse return Inheritance.none(JReturn_18)))) {
            frame = (Inheritance.jx(Frame.create3(style, content, signature)) orelse return Inheritance.none(JReturn_18));
            _ = Inheritance.cast(?*Frame, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cache) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "put", .{ style, frame })) orelse return Inheritance.none(JReturn_18)));
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).setTextGeometry((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width, (frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).height)) orelse return Inheritance.none(JReturn_18));
        }
        const alpha: i32 = Inheritance.smaller(i32, @as(i32, 255), Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "opacity").*)));
        if ((alpha > @as(i32, 0))) {
            var pixels: []i32 = &.{};
            if ((alpha == @as(i32, 255))) {
                pixels = Inheritance.upcast(@TypeOf(pixels), JavaRc.rd((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).pixels));
            } else {
                pixels = Inheritance.upcast(@TypeOf(pixels), array_N77646: { const array_N77646_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).pixels) orelse return Inheritance.none(JReturn_18))) orelse return Inheritance.none(JReturn_18))) catch unreachable; @memset(array_N77646_array, 0); break :array_N77646 array_N77646_array; });
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength(pixels) orelse return Inheritance.none(JReturn_18)))) : (i +%= 1) {
                    const rgba: i32 = (Inheritance.at((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).pixels, i) orelse return Inheritance.none(JReturn_18)).*;
                    (Inheritance.at(pixels, i) orelse return Inheritance.none(JReturn_18)).* = ((((@divTrunc((((Inheritance.shifted(.unsigned, i32, rgba, 24)) *% alpha)), @as(i32, 255))) << 24)) | ((rgba & @as(i32, 0xffffff))));
                    }
                }
            }
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "drawRGB", .{ pixels, 0, (frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width, x, y, (frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width, (frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).height, true })) orelse return Inheritance.none(JReturn_18));
        }
        return true;
    }
    pub const Span = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.Span";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        begin: i32 = 0,
        end: i32 = 0,
        style: i32 = 0,
        size: i32 = 0,
        color_Field: i32 = 0,
        outline: i32 = 0,
        shadow: i32 = 0,
        spacing: f32 = 0.0,
        family: ?*String = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create1__GDRichText(base: ?*GDRichText) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1__GDRichText(base);
            return this;
        }

        pub fn jinit1__GDRichText(this: *Self1, base: ?*GDRichText) void {
            _ = &this;
            this.initFields();
            this.size = Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "size").*;
            this.color_Field = Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "color").*;
            this.outline = (if ((Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "outlineWidth").* > @as(i32, 0))) Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "outline").* else -1);
            this.shadow = (if (Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "shadow").*) Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "shadowColor").* else -1);
            JavaRc.store(&this.family, Inheritance.upcast(@TypeOf(this.family), Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "family").*));
        }
        

        // Java overloaded constructor with the same parameter count: Zig needs a different name
        pub fn create1__Span(source: ?*Span) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1__Span(source);
            return this;
        }

        pub fn jinit1__Span(this: *Self1, source: ?*Span) void {
            _ = &this;
            this.initFields();
            this.style = (source orelse { Inheritance.raiseNull(); return; }).style;
            this.size = (source orelse { Inheritance.raiseNull(); return; }).size;
            JavaRc.store(&this.family, Inheritance.upcast(@TypeOf(this.family), (source orelse { Inheritance.raiseNull(); return; }).family));
            this.color_Field = (source orelse { Inheritance.raiseNull(); return; }).color_Field;
            this.spacing = (source orelse { Inheritance.raiseNull(); return; }).spacing;
            this.outline = (source orelse { Inheritance.raiseNull(); return; }).outline;
            this.shadow = (source orelse { Inheritance.raiseNull(); return; }).shadow;
        }
        

        pub fn color(value: ?*String) i32 {
            const JReturn_3 = i32;
            {
                const jselector_4 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "toLowerCase", .{ JavaRc.rd(Inheritance.Declaring(Locale, "ROOT").ROOT) })) orelse return Inheritance.none(JReturn_3));
                const jcase_4: usize = if (Object.equals(Object.of(jselector_4), String.literal("red"))) 0 else if (Object.equals(Object.of(jselector_4), String.literal("blue"))) 1 else if (Object.equals(Object.of(jselector_4), String.literal("green"))) 2 else if (Object.equals(Object.of(jselector_4), String.literal("yellow"))) 3 else if (Object.equals(Object.of(jselector_4), String.literal("white"))) 4 else if (Object.equals(Object.of(jselector_4), String.literal("black"))) 5 else 6;
                if (jcase_4 == 0) {
                    return 0xff0000;
                }
                if (jcase_4 == 1) {
                    return 0x0000ff;
                }
                if (jcase_4 == 2) {
                    return 0x008000;
                }
                if (jcase_4 == 3) {
                    return 0xffff00;
                }
                if (jcase_4 == 4) {
                    return 0xffffff;
                }
                if (jcase_4 == 5) {
                    return 0;
                }
                if (jcase_4 == 6) {
                    return GDRichText.rgb(value);
                }
                unreachable;
            }
        }
        

        pub fn apply(self: *Self1, tag: ?*String) bool {
            const JReturn_5 = bool;
            const equal: i32 = (Inheritance.jx(Inheritance.call((tag orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "indexOf", .{ @as(u16, '=') })) orelse return Inheritance.none(JReturn_5));
            const token: ?*String = Inheritance.upcast(?*String, (if ((equal < @as(i32, 0))) tag else (Inheritance.jx(tag.?.substring2(0, equal)) orelse return Inheritance.none(JReturn_5))));
            const value: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((tag orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "substring", .{ (equal +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_5)));
            { // try
                jtry_6: {
                {
                    const jselector_7 = token;
                    const jcase_7: usize = if (Object.equals(Object.of(jselector_7), String.literal("b"))) 0 else if (Object.equals(Object.of(jselector_7), String.literal("i"))) 1 else if (Object.equals(Object.of(jselector_7), String.literal("color"))) 2 else if (Object.equals(Object.of(jselector_7), String.literal("outline"))) 3 else if (Object.equals(Object.of(jselector_7), String.literal("shadow"))) 4 else if (Object.equals(Object.of(jselector_7), String.literal("font"))) 5 else if (Object.equals(Object.of(jselector_7), String.literal("size"))) 6 else if (Object.equals(Object.of(jselector_7), String.literal("spacing"))) 7 else 8;
                    if (jcase_7 == 0) {
                        self.style = (self.style | Inheritance.Declaring(Font, "BOLD").BOLD);
                        
                    }
                    if (jcase_7 == 1) {
                        self.style = (self.style | Inheritance.Declaring(Font, "ITALIC").ITALIC);
                        
                    }
                    if (jcase_7 == 2) {
                        self.color_Field = (Inheritance.jx(Inheritance.callStatic(Span, "color", .{ value })) orelse break :jtry_6);
                        
                    }
                    if (jcase_7 == 3) {
                        self.outline = (Inheritance.jx(Inheritance.callStatic(Span, "color", .{ value })) orelse break :jtry_6);
                        
                    }
                    if (jcase_7 == 4) {
                        self.shadow = (Inheritance.jx(Inheritance.callStatic(Span, "color", .{ value })) orelse break :jtry_6);
                        
                    }
                    if (jcase_7 == 5) {
                        JavaRc.store(&self.family, Inheritance.upcast(@TypeOf(self.family), (if ((Inheritance.jx(Inheritance.call(String.literal("times").?, "equalsIgnoreCase", .{ value })) orelse break :jtry_6)) String.literal("Serif") else value)));
                        
                    }
                    if (jcase_7 == 6) {
                        self.size = Inheritance.smaller(i32, @as(i32, 512), Inheritance.larger(i32, @as(i32, 1), (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(value, 10)) orelse break :jtry_6)));
                        
                    }
                    if (jcase_7 == 7) {
                        self.spacing = ((Inheritance.jx(@import("java/lang/Float.zig").Float.parseJava(value, 10)) orelse break :jtry_6) / @as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), self.size))));
                        
                    }
                    if (jcase_7 == 8) {
                        return false;
                    }
                }
                return true;
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(IllegalArgumentException)) |_| {
                return false;
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_5);
                unreachable;
            }
        }
        

        pub fn attribute(self: *Self1, text: ?*AttributedString) void {
            const font: ?*Font = (Inheritance.jx(Inheritance.callStatic(Font, "create3", .{ JavaRc.rd(self.family), self.style, self.size })) orelse return);
            _ = (Inheritance.jx(jcall_N68800: { const jcall_N68800_jo = text; const jcall_N68800_ja = .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "FAMILY").FAMILY), (Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "getFamily", .{  })) orelse return), self.begin, self.end }; break :jcall_N68800 Inheritance.call((jcall_N68800_jo orelse { Inheritance.raiseNull(); return; }), "addAttribute", jcall_N68800_ja); }) orelse return);
            _ = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "addAttribute", .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "SIZE").SIZE), Inheritance.box(@as(f32, @as(f32, @floatFromInt(self.size)))), self.begin, self.end })) orelse return);
            _ = (Inheritance.jx(jcall_N69003: { const jcall_N69003_jo = text; const jcall_N69003_ja = .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "FOREGROUND").FOREGROUND), (Inheritance.jx(Inheritance.callStatic(Color, "create1", .{ self.color_Field })) orelse return), self.begin, self.end }; break :jcall_N69003 Inheritance.call((jcall_N69003_jo orelse { Inheritance.raiseNull(); return; }), "addAttribute", jcall_N69003_ja); }) orelse return);
            if ((Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "isBold", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "addAttribute", .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "WEIGHT").WEIGHT), JavaRc.rd(Inheritance.Declaring(TextAttribute, "WEIGHT_BOLD").WEIGHT_BOLD), self.begin, self.end })) orelse return);
            }
            if ((Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "isItalic", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "addAttribute", .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "POSTURE").POSTURE), JavaRc.rd(Inheritance.Declaring(TextAttribute, "POSTURE_OBLIQUE").POSTURE_OBLIQUE), self.begin, self.end })) orelse return);
            }
            if ((self.spacing != @as(f32, @floatFromInt(@as(i32, 0))))) {
                _ = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "addAttribute", .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "TRACKING").TRACKING), Inheritance.box(@as(f32, JavaRc.rd(self.spacing))), self.begin, self.end })) orelse return);
            }
        }
    };
    pub const Line = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.Line";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layout: ?*TextLayout = null,
        start: i32 = 0,
        baseline: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create3(layout: ?*TextLayout, start: i32, baseline: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(layout, start, baseline);
            return this;
        }

        pub fn jinit3(this: *Self1, layout: ?*TextLayout, start: i32, baseline: i32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.layout, layout);
            this.start = start;
            this.baseline = baseline;
        }
    };
    pub const Frame = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.Frame";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        source: ?*String = null,
        signature: i32 = 0,
        width: i32 = 0,
        height: i32 = 0,
        pixels: []i32 = &.{},

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create3(style: ?*GDRichText, source: ?*String, signature: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(style, source, signature);
            return this;
        }

        pub fn jinit3(this: *Self1, style: ?*GDRichText, source: ?*String, signature: i32) void {
            _ = &this;
            this.initFields();
            @setEvalBranchQuota(5280);
            JavaRc.store(&this.source, source);
            this.signature = signature;
            const spans: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return);
            const plain: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDSwtRichText.parse(source, style, spans)) orelse return));
            _ = value_N72000: { const value_N72000_jo = style; const value_N72000_jv = (Inheritance.jx(Inheritance.call((spans orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return); Inheritance.fieldPointer((value_N72000_jo orelse { Inheritance.raiseNull(); return; }), "drawnStyles").* = value_N72000_jv; break :value_N72000 {}; };
            const text: ?*AttributedString = (Inheritance.jx(Inheritance.callStatic(AttributedString, "create1", .{ (if ((Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) String.literal(" ") else plain) })) orelse return);
            for ((Inheritance.jx(Inheritance.forEachItems(?*Span, spans)) orelse return)) |span| {
                const jrcl_N72150 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72150);
                _ = JavaRc.rd(span);
                _ = (Inheritance.jx((span orelse { Inheritance.raiseNull(); return; }).attribute(text)) orelse return);
            }
            if ((Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                _ = (Inheritance.jx(jcall_N72281: { const jcall_N72281_jo = text; const jcall_N72281_ja = .{ JavaRc.rd(Inheritance.Declaring(TextAttribute, "FONT").FONT), (Inheritance.jx(Inheritance.callStatic(Font, "create3", .{ JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "family").*), Inheritance.Declaring(Font, "PLAIN").PLAIN, Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "size").* })) orelse return) }; break :jcall_N72281 Inheritance.call((jcall_N72281_jo orelse { Inheritance.raiseNull(); return; }), "addAttribute", jcall_N72281_ja); }) orelse return);
            }
            const lines: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return);
            const measure: ?*LineBreakMeasurer = (Inheritance.jx(Inheritance.callStatic(LineBreakMeasurer, "create2", .{ (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "getIterator", .{  })) orelse return), JavaRc.rd(Inheritance.Declaring(GDSwtRichText, "CONTEXT").CONTEXT) })) orelse return);
            var top: i32 = 2;
            var widest: i32 = 1;
            const widthLimit: i32 = (if ((Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "wrap").* > @as(i32, 0))) Inheritance.smaller(i32, Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "wrap").*, @as(i32, 4096)) else @as(i32, 4096));
            while ((((Inheritance.jx(Inheritance.call((measure orelse { Inheritance.raiseNull(); return; }), "getPosition", .{  })) orelse return) < (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (top < @as(i32, 4096)))) {
                const jrcl_N72758 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72758);
                const first: i32 = (Inheritance.jx(Inheritance.call((measure orelse { Inheritance.raiseNull(); return; }), "getPosition", .{  })) orelse return);
                if ((@as(i32, (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return; }), "charAt", .{ first })) orelse return)) == @as(i32, @as(u16, '\n')))) {
                    _ = (Inheritance.jx(Inheritance.call((measure orelse { Inheritance.raiseNull(); return; }), "setPosition", .{ (first +% @as(i32, 1)) })) orelse return);
                    top = (top +% Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "size").*);
                    continue;
                }
                const next: i32 = (Inheritance.jx(plain.?.indexOf2(@as(u16, '\n'), first)) orelse return);
                const layout: ?*TextLayout = Inheritance.upcast(?*TextLayout, (Inheritance.jx(jcall_N73071: { const jcall_N73071_jo = measure; const jcall_N73071_ja = .{ @as(f32, @floatFromInt(widthLimit)), (if ((next < @as(i32, 0))) (Inheritance.jx(Inheritance.call((plain orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) else next), false }; break :jcall_N73071 Inheritance.call((jcall_N73071_jo orelse { Inheritance.raiseNull(); return; }), "nextLayout", jcall_N73071_ja); }) orelse return));
                top = (top +% Inheritance.toInteger(i32, @ceil(@as(f64, @floatCast((Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); return; }), "getAscent", .{  })) orelse return))))));
                _ = (Inheritance.jx(jcall_N73271: { const jcall_N73271_jo = lines; const jcall_N73271_ja = .{ (Inheritance.jx(Line.create3(layout, first, top)) orelse return) }; break :jcall_N73271 Inheritance.call((jcall_N73271_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N73271_ja); }) orelse return);
                widest = Inheritance.larger(i32, widest, Inheritance.toInteger(i32, @ceil(@as(f64, @floatCast((Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); return; }), "getAdvance", .{  })) orelse return))))));
                top = (top +% Inheritance.toInteger(i32, @ceil(@as(f64, @floatCast(((Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); return; }), "getDescent", .{  })) orelse return) + (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); return; }), "getLeading", .{  })) orelse return)))))));
                if ((next == (Inheritance.jx(Inheritance.call((measure orelse { Inheritance.raiseNull(); return; }), "getPosition", .{  })) orelse return))) {
                    _ = (Inheritance.jx(Inheritance.call((measure orelse { Inheritance.raiseNull(); return; }), "setPosition", .{ (next +% @as(i32, 1)) })) orelse return);
                }
            }
            _ = value_N73757: { const value_N73757_jo = style; const value_N73757_jv = (Inheritance.jx(Inheritance.call((lines orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return); Inheritance.fieldPointer((value_N73757_jo orelse { Inheritance.raiseNull(); return; }), "drawnLines").* = value_N73757_jv; break :value_N73757 {}; };
            this.width = Inheritance.smaller(i32, @as(i32, 4104), (((if ((Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); return; }), "wrap").* > @as(i32, 0))) widthLimit else widest)) +% @as(i32, 8)));
            this.height = Inheritance.smaller(i32, @as(i32, 4104), (top +% @as(i32, 6)));
            const image: ?*BufferedImage = (Inheritance.jx(Inheritance.callStatic(BufferedImage, "create3", .{ this.width, this.height, Inheritance.Declaring(BufferedImage, "TYPE_INT_ARGB").TYPE_INT_ARGB })) orelse return);
            const g: ?*Graphics2D = Inheritance.upcast(?*Graphics2D, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "createGraphics", .{  })) orelse return));
            { // try
                {
                jtry_15: {
                _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_15; }), "setRenderingHint", .{ JavaRc.rd(Inheritance.Declaring(RenderingHints, "KEY_ANTIALIASING").KEY_ANTIALIASING), JavaRc.rd(Inheritance.Declaring(RenderingHints, "VALUE_ANTIALIAS_ON").VALUE_ANTIALIAS_ON) })) orelse break :jtry_15);
                _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_15; }), "setRenderingHint", .{ JavaRc.rd(Inheritance.Declaring(RenderingHints, "KEY_TEXT_ANTIALIASING").KEY_TEXT_ANTIALIASING), JavaRc.rd(Inheritance.Declaring(RenderingHints, "VALUE_TEXT_ANTIALIAS_ON").VALUE_TEXT_ANTIALIAS_ON) })) orelse break :jtry_15);
                for ((Inheritance.jx(Inheritance.forEachItems(?*Line, lines)) orelse break :jtry_15)) |line| {
                    const jrcl_N74358 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74358);
                    _ = JavaRc.rd(line);
                    const layout: ?*TextLayout = Inheritance.upcast(?*TextLayout, JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_15; }).layout));
                    const spare: f32 = (@as(f32, @floatFromInt((this.width -% @as(i32, 8)))) - (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_15; }), "getAdvance", .{  })) orelse break :jtry_15));
                    const x: f32 = (@as(f32, @floatFromInt(@as(i32, 2))) + ((if ((Inheritance.jx(Inheritance.call(String.literal("center").?, "equals", .{ JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "align").*) })) orelse break :jtry_15)) (spare / @as(f32, @floatFromInt(@as(i32, 2)))) else (if ((Inheritance.jx(Inheritance.call(String.literal("right").?, "equals", .{ JavaRc.rd(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "align").*) })) orelse break :jtry_15)) spare else @as(f32, @floatFromInt(@as(i32, 0)))))));
                    const position: ?*AffineTransform = Inheritance.upcast(?*AffineTransform, (Inheritance.jx(Inheritance.callStatic(AffineTransform, "getTranslateInstance", .{ @as(f64, @floatCast(x)), @as(f64, @floatFromInt((line orelse { Inheritance.raiseNull(); break :jtry_15; }).baseline)) })) orelse break :jtry_15));
                    for ((Inheritance.jx(Inheritance.forEachItems(?*Span, spans)) orelse break :jtry_15)) |span| {
                        const jrcl_N74796 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74796);
                        _ = JavaRc.rd(span);
                        if ((((span orelse { Inheritance.raiseNull(); break :jtry_15; }).shadow < @as(i32, 0)) and ((span orelse { Inheritance.raiseNull(); break :jtry_15; }).outline < @as(i32, 0)))) {
                            continue;
                        }
                        const start: i32 = Inheritance.larger(i32, @as(i32, 0), ((span orelse { Inheritance.raiseNull(); break :jtry_15; }).begin -% (line orelse { Inheritance.raiseNull(); break :jtry_15; }).start));
                        const end: i32 = Inheritance.smaller(i32, (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_15; }), "getCharacterCount", .{  })) orelse break :jtry_15), ((span orelse { Inheritance.raiseNull(); break :jtry_15; }).end -% (line orelse { Inheritance.raiseNull(); break :jtry_15; }).start));
                        if ((start >= end)) {
                            continue;
                        }
                        const glyphs: ?*Shape = Inheritance.upcast(?*Shape, (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_15; }), "getOutline", .{ position })) orelse break :jtry_15));
                        const selection: ?*Shape = Inheritance.upcast(?*Shape, (Inheritance.jx(jcall_N75267: { const jcall_N75267_jo = position; const jcall_N75267_ja = .{ (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_15; }), "getLogicalHighlightShape", .{ start, end })) orelse break :jtry_15) }; break :jcall_N75267 Inheritance.call((jcall_N75267_jo orelse { Inheritance.raiseNull(); break :jtry_15; }), "createTransformedShape", jcall_N75267_ja); }) orelse break :jtry_15));
                        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_15; }), "setClip", .{ selection })) orelse break :jtry_15);
                        if (((span orelse { Inheritance.raiseNull(); break :jtry_15; }).shadow >= @as(i32, 0))) {
                            const distance: i32 = (if (Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "markup").*) @as(i32, 2) else Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "distance").*);
                            const angle: f64 = (if (Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "markup").*) (@as(f64, std.math.pi) / @as(f64, @floatFromInt(@as(i32, 4)))) else std.math.degreesToRadians(Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "direction").*));
                            const shadow: ?*AffineTransform = Inheritance.upcast(?*AffineTransform, (Inheritance.jx(Inheritance.callStatic(AffineTransform, "getTranslateInstance", .{ (@as(f64, @floatFromInt(distance)) * @cos(angle)), (@as(f64, @floatFromInt(distance)) * @sin(angle)) })) orelse break :jtry_15));
                            _ = (Inheritance.jx(jcall_N75822: { const jcall_N75822_jo = g; const jcall_N75822_ja = .{ (Inheritance.jx(Inheritance.callStatic(Color, "create1", .{ (span orelse { Inheritance.raiseNull(); break :jtry_15; }).shadow })) orelse break :jtry_15) }; break :jcall_N75822 Inheritance.call((jcall_N75822_jo orelse { Inheritance.raiseNull(); break :jtry_15; }), "setColor", jcall_N75822_ja); }) orelse break :jtry_15);
                            _ = (Inheritance.jx(jcall_N75891: { const jcall_N75891_jo = g; const jcall_N75891_ja = .{ (Inheritance.jx(Inheritance.call((shadow orelse { Inheritance.raiseNull(); break :jtry_15; }), "createTransformedShape", .{ glyphs })) orelse break :jtry_15) }; break :jcall_N75891 Inheritance.call((jcall_N75891_jo orelse { Inheritance.raiseNull(); break :jtry_15; }), "fill", jcall_N75891_ja); }) orelse break :jtry_15);
                        }
                        if (((span orelse { Inheritance.raiseNull(); break :jtry_15; }).outline >= @as(i32, 0))) {
                            _ = (Inheritance.jx(jcall_N76000: { const jcall_N76000_jo = g; const jcall_N76000_ja = .{ (Inheritance.jx(Inheritance.callStatic(Color, "create1", .{ (span orelse { Inheritance.raiseNull(); break :jtry_15; }).outline })) orelse break :jtry_15) }; break :jcall_N76000 Inheritance.call((jcall_N76000_jo orelse { Inheritance.raiseNull(); break :jtry_15; }), "setColor", jcall_N76000_ja); }) orelse break :jtry_15);
                            _ = (Inheritance.jx(jcall_N76069: { const jcall_N76069_jo = g; const jcall_N76069_ja = .{ (Inheritance.jx(Inheritance.callStatic(BasicStroke, "create1", .{ (@as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), Inheritance.fieldPointer((style orelse { Inheritance.raiseNull(); break :jtry_15; }), "outlineWidth").*))) * @as(f32, 2.0)) })) orelse break :jtry_15) }; break :jcall_N76069 Inheritance.call((jcall_N76069_jo orelse { Inheritance.raiseNull(); break :jtry_15; }), "setStroke", jcall_N76069_ja); }) orelse break :jtry_15);
                            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_15; }), "draw", .{ glyphs })) orelse break :jtry_15);
                        }
                        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_15; }), "setClip", .{ null })) orelse break :jtry_15);
                    }
                    _ = (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_15; }), "draw", .{ g, x, @as(f32, @floatFromInt((line orelse { Inheritance.raiseNull(); break :jtry_15; }).baseline)) })) orelse break :jtry_15);
                }
                }
                }
                const jsaved_15 = Inheritance.takeException();
                {
                _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "dispose", .{  })) orelse return);
                }
                Inheritance.restoreException(jsaved_15);
                if (Inheritance.thrown()) return;
            }
            JavaRc.store(&this.pixels, Inheritance.upcast(@TypeOf(this.pixels), (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*DataBufferInt, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getRaster", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "getDataBuffer", .{  })) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getData", .{  })) orelse return)));
        }
    };
};

