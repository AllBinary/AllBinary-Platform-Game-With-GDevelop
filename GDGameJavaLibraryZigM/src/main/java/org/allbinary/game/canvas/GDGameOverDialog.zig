// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const Math = @import("java/lang/Math.zig").Math;

// Score and retry controls for the GameOverDialog extension. 
pub const GDGameOverDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameOverDialog";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    header: ?*String = null,
    highScore: ?*String = null,
    retry: ?*String = null,
    maximum: i32 = 0,
    bounds: []i32 = &.{},
    ready: bool = false,
    scoreLabel: ?*String = null,
    challenge: ?*String = null,
    pub var EMPTY: ?*GDGameOverDialog = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDGameOverDialog.create5(String.literal(""), String.literal(""), String.literal(""), 0, array_N65731: { const array_N65731_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65731_array, 0); break :array_N65731 array_N65731_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameOverDialog");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameOverDialog");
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
        
        
        
        
        
        
        JavaRc.store(&this.scoreLabel, String.literal(""));
        JavaRc.store(&this.challenge, String.literal(""));
    }
    

    pub fn create5(header: ?*String, highScore: ?*String, retry: ?*String, maximum: i32, bounds: []i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(header, highScore, retry, maximum, bounds);
        return this;
    }

    pub fn jinit5(this: *Self, header: ?*String, highScore: ?*String, retry: ?*String, maximum: i32, bounds: []i32) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.header, header);
        JavaRc.store(&this.highScore, highScore);
        JavaRc.store(&this.retry, retry);
        this.maximum = maximum;
        JavaRc.store(&this.bounds, bounds);
    }
    

    pub fn reset(self: *Self) void {
        self.ready = false;
    }
    

    pub fn setScore(self: *Self, score: i32) void {
        JavaRc.store(&self.scoreLabel, Inheritance.upcast(@TypeOf(self.scoreLabel), String.plus(String.plus(String.literal("You got "), score), String.literal(" points!"))));
        JavaRc.store(&self.challenge, Inheritance.upcast(@TypeOf(self.challenge), (if ((score < self.maximum)) String.plus(String.plus(String.literal("Can you get "), self.maximum), String.literal(" points?")) else JavaRc.rd(self.highScore))));
        self.ready = true;
    }
    

    pub fn retryClicked(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) bool {
        const JReturn_4 = bool;
        return ((self.ready and (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_4))) and ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return Inheritance.none(JReturn_4)) == @as(i32, 0)));
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) void {
        if (((((!self.ready or (width <= @as(i32, 0))) or (height <= @as(i32, 0))) or ((Inheritance.at(self.bounds, 0) orelse return).* <= @as(i32, 0))) or ((Inheritance.at(self.bounds, 1) orelse return).* <= @as(i32, 0)))) {
            return;
        }
        const font: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        { // try
            {
            jtry_6: {
            const center: i32 = (x +% @divTrunc(width, @as(i32, 2)));
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)) orelse break :jtry_6);
            _ = (Inheritance.jx(jcall_N67448: { const jcall_N67448_jo = graphics; const jcall_N67448_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, Inheritance.larger(i32, @as(i32, 12), @divTrunc(height, @as(i32, 11))) })) orelse break :jtry_6) }; break :jcall_N67448 Inheritance.call((jcall_N67448_jo orelse { Inheritance.raiseNull(); break :jtry_6; }), "setFont", jcall_N67448_ja); }) orelse break :jtry_6);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.header), center, (y +% @divTrunc(height, @as(i32, 4))))) orelse break :jtry_6);
            _ = (Inheritance.jx(jcall_N67696: { const jcall_N67696_jo = graphics; const jcall_N67696_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, Inheritance.larger(i32, @as(i32, 10), @divTrunc(height, @as(i32, 16))) })) orelse break :jtry_6) }; break :jcall_N67696 Inheritance.call((jcall_N67696_jo orelse { Inheritance.raiseNull(); break :jtry_6; }), "setFont", jcall_N67696_ja); }) orelse break :jtry_6);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.scoreLabel), center, (y +% @divTrunc((height *% @as(i32, 2)), @as(i32, 5))))) orelse break :jtry_6);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.challenge), center, (y +% @divTrunc((height *% @as(i32, 3)), @as(i32, 5))))) orelse break :jtry_6);
            const left: i32 = (x +% (Inheritance.quotient(i32, ((Inheritance.at(self.bounds, 2) orelse break :jtry_6).* *% width), (Inheritance.at(self.bounds, 0) orelse break :jtry_6).*) orelse break :jtry_6));
            const top: i32 = (y +% (Inheritance.quotient(i32, ((Inheritance.at(self.bounds, 3) orelse break :jtry_6).* *% height), (Inheritance.at(self.bounds, 1) orelse break :jtry_6).*) orelse break :jtry_6));
            const w: i32 = (Inheritance.quotient(i32, ((Inheritance.at(self.bounds, 4) orelse break :jtry_6).* *% width), (Inheritance.at(self.bounds, 0) orelse break :jtry_6).*) orelse break :jtry_6);
            const h: i32 = (Inheritance.quotient(i32, ((Inheritance.at(self.bounds, 5) orelse break :jtry_6).* *% height), (Inheritance.at(self.bounds, 1) orelse break :jtry_6).*) orelse break :jtry_6);
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)) orelse break :jtry_6);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.retry), (left +% @divTrunc(w, @as(i32, 2))), (top +% @divTrunc(h, @as(i32, 2))))) orelse break :jtry_6);
            }
            }
            const jsaved_6 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ font })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_6);
            if (Inheritance.thrown()) return;
        }
    }
};

