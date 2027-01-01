// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Integer = @import("java/lang/Integer.zig").Integer;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Text properties used by BBText and label-effect events. 
pub const GDRichText = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRichText";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    markup: bool = false,
    family: ?*String = null,
    @"align": ?*String = null,
    size: i32 = 0,
    fontScale: f64 = 0.0,
    fontPixels: f64 = 0.0,
    naturalWrap: f64 = 0.0,
    wrap: i32 = 0,
    color: i32 = 0,
    outline: i32 = 0,
    outlineWidth: i32 = 0,
    shadow: bool = false,
    shadowColor: i32 = 0,
    distance: i32 = 0,
    direction: f64 = 0.0,
    drawnLines: i32 = 0,
    drawnStyles: i32 = 0,
    pub var NONE: ?*GDRichText = null;
    pub var renderer: ?*Renderer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, (Inheritance.jx(GDRichText.create()) orelse return));
        JavaRc.store(&renderer, (Inheritance.jx(Renderer.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDRichText");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDRichText");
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
        
        JavaRc.store(&this.family, String.literal("Arial"));
        JavaRc.store(&this.@"align", String.literal("left"));
        this.size = 24;
        this.fontScale = @as(f64, @floatFromInt(@as(i32, 1)));
        this.fontPixels = @as(f64, @floatFromInt(@as(i32, 24)));
        
        
        this.color = 0xffffff;
        
        
        
        
        
        
        
        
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
    

    pub fn install(renderer_: ?*Renderer) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDRichText.renderer, Inheritance.upcast(@TypeOf(GDRichText.renderer), renderer_));
    }
    

    pub fn refreshDimensions(self: *Self) void {
        self.size = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, Inheritance.rounded(i64, (self.fontPixels * self.fontScale))));
        self.wrap = Inheritance.larger(i32, @as(i32, 0), Inheritance.number(i32, Inheritance.rounded(i64, (self.naturalWrap * self.fontScale))));
    }
    

    pub fn configure(self: *Self, font: ?*String, alignment: ?*String, fontSize: i32, color: i32, width: i32) void {
        self.markup = true;
        JavaRc.store(&self.family, font);
        JavaRc.store(&self.@"align", alignment);
        self.size = fontSize;
        self.fontPixels = @as(f64, @floatFromInt(fontSize));
        self.naturalWrap = @as(f64, @floatFromInt(width));
        self.color = color;
        self.wrap = width;
    }
    

    pub fn configureOutlined(self: *Self, alignment: ?*String, fontSize: i32, color: i32, width: i32, strokeColor: ?*String, strokeWidth: i32) void {
        _ = (Inheritance.jx(self.configure(JavaRc.rd(self.family), alignment, fontSize, color, width)) orelse return);
        self.markup = false;
        self.outline = (Inheritance.jx(GDRichText.rgb(strokeColor)) orelse return);
        self.outlineWidth = strokeWidth;
    }
    

    pub fn rgb(value: ?*String) i32 {
        const JReturn_6 = i32;
        if (Self.jclinit()) return Inheritance.none(i32);
        if ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "startsWith", .{ String.literal("#") })) orelse return Inheritance.none(JReturn_6))) {
            return @import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "substring", .{ 1 })) orelse return Inheritance.none(JReturn_6)), 16);
        }
        const first: i32 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "indexOf", .{ @as(u16, ';') })) orelse return Inheritance.none(JReturn_6));
        const last: i32 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "lastIndexOf", .{ @as(u16, ';') })) orelse return Inheritance.none(JReturn_6));
        if (((first <= @as(i32, 0)) or (first == last))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ value })) orelse return Inheritance.none(JReturn_6))); return Inheritance.none(JReturn_6); }
        }
        return (((((Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(value.?.substring2(0, first)) orelse return Inheritance.none(JReturn_6)), 10)) orelse return Inheritance.none(JReturn_6)) << 16)) | (((Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(value.?.substring2((first +% @as(i32, 1)), last)) orelse return Inheritance.none(JReturn_6)), 10)) orelse return Inheritance.none(JReturn_6)) << 8))) | (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "substring", .{ (last +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_6)), 10)) orelse return Inheritance.none(JReturn_6)));
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, layer: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_7 = bool;
        return Inheritance.call((JavaRc.rd(GDRichText.renderer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "paint", .{ self, graphics, layer, x, y });
    }
    pub const Renderer = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Renderer";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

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
    }
        

        pub fn paint(self: *Self1, style: ?*GDRichText, graphics: ?*Graphics, layer: ?*GDGameLayer, x: i32, y: i32) bool {
            _ = style;
            _ = graphics;
            _ = layer;
            _ = x;
            _ = y;
            _ = &self;
            return false;
        }
    };
};

