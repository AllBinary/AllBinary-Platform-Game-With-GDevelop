// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const Integer = @import("java/lang/Integer.zig").Integer;
const Math = @import("java/lang/Math.zig").Math;

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
pub const GDDialogueBox = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDDialogueBox";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    lines: ?*ArrayList = null,
    ids: ?*ArrayList = null,
    labels: ?*ArrayList = null,
    starts: ?*ArrayList = null,
    ends: ?*ArrayList = null,
    initialSpeed: f64 = 0.0,
    openOnAdd: bool = false,
    anywhere: bool = false,
    initialPause: bool = false,
    escape: bool = false,
    initialPortrait: bool = false,
    closeAtEnd: bool = false,
    controls: bool = false,
    widthMode: ?*String = null,
    spacing: i32 = 0,
    style: []i32 = &.{},
    bounds: []i32 = &.{},
    current: i32 = 0,
    focused: i32 = 0,
    speed: f64 = 0.0,
    revealed: f64 = 0.0,
    priorScale: f64 = 0.0,
    open_Field: bool = false,
    pause: bool = false,
    portrait_Field: bool = false,
    pendingClose: bool = false,
    layoutDirty: bool = false,
    picked_Field: ?*String = null,
    inputFrame: i64 = 0,
    openedFrame: i64 = 0,
    pickedFrame: i64 = 0,
    advancedFrame: i64 = 0,
    typedFrame: i64 = 0,
    finishedFrame: i64 = 0,
    pub var EMPTY: ?*GDDialogueBox = null;
    pub const WIDTH: i32 = 0;
    pub const HEIGHT: i32 = 1;
    pub const BODY_LEFT: i32 = 2;
    pub const BODY_TOP: i32 = 3;
    pub const BODY_WIDTH: i32 = 4;
    pub const FULL_LEFT: i32 = 5;
    pub const BUTTON_WIDTH: i32 = 6;
    pub const BUTTON_HEIGHT: i32 = 7;
    pub const SIDE_MARGIN: i32 = 8;
    pub const MINIMUM_WIDTH: i32 = 9;
    pub const GAP: i32 = 10;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDDialogueBox.create11(@as(f64, @floatFromInt(@as(i32, 0))), false, false, false, false, false, false, false, String.literal(""), 0, array_N65789: { const array_N65789_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65789_array, 0); break :array_N65789 array_N65789_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDDialogueBox");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDDialogueBox");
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
        JavaRc.store(&this.lines, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.ids, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.labels, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.starts, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.ends, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.bounds, array_N66831: { const array_N66831_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66831_array, 0); break :array_N66831 array_N66831_array; });
        
        
        
        
        this.priorScale = @as(f64, @floatFromInt(@as(i32, 1)));
        
        
        
        
        
        JavaRc.store(&this.picked_Field, String.literal(""));
        this.inputFrame = @as(i64, -1);
        this.openedFrame = @as(i64, -1);
        this.pickedFrame = @as(i64, -1);
        this.advancedFrame = @as(i64, -1);
        this.typedFrame = @as(i64, -1);
        this.finishedFrame = @as(i64, -1);
    }
    

    pub fn create11(speed: f64, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait_: bool, closeAtEnd: bool, controls: bool, widthMode: ?*String, spacing: i32, style: []i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit11(speed, openOnAdd, anywhere, pause, escape, portrait_, closeAtEnd, controls, widthMode, spacing, style);
        return this;
    }

    pub fn jinit11(this: *Self, speed: f64, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait_: bool, closeAtEnd: bool, controls: bool, widthMode: ?*String, spacing: i32, style: []i32) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait_;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        JavaRc.store(&this.widthMode, widthMode);
        this.spacing = spacing;
        JavaRc.store(&this.style, style);
        _ = this.reset();
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(self.clear()) orelse return);
        self.open_Field = false;
        self.pause = self.initialPause;
        self.portrait_Field = self.initialPortrait;
        self.speed = self.initialSpeed;
        self.inputFrame = @as(i64, -1);
        self.openedFrame = @as(i64, -1);
        self.pickedFrame = @as(i64, -1);
        self.finishedFrame = @as(i64, -1);
        self.advancedFrame = @as(i64, -1);
        self.typedFrame = @as(i64, -1);
        JavaRc.store(&self.picked_Field, String.literal(""));
    }
    

    pub fn clear(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.labels) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.current = 0;
        self.focused = 0;
        self.revealed = @as(f64, @floatFromInt(@as(i32, 0)));
        self.layoutDirty = true;
        JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), array_N68815: { const array_N68815_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N68815_array, 0); break :array_N68815 array_N68815_array; }));
    }
    

    pub fn setPause(self: *Self, state: ?*GDInstructionState, pause: bool) void {
        if ((self.open_Field and (self.pause != pause))) {
            if (pause) {
                self.priorScale = Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").*;
                Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = @as(f64, @floatFromInt(@as(i32, 0)));
            } else {
                Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = self.priorScale;
            }
        }
        self.pause = pause;
    }
    

    pub fn setPortrait(self: *Self, portrait_: bool) void {
        self.portrait_Field = portrait_;
        self.layoutDirty = true;
    }
    

    pub fn setSpeed(self: *Self, speed: f64) void {
        self.speed = speed;
        if ((speed <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            _ = (Inheritance.jx(self.skip()) orelse return);
        }
    }
    

    pub fn open(self: *Self, state: ?*GDInstructionState) void {
        if ((!self.open_Field and self.pause)) {
            self.priorScale = Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").*;
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        self.open_Field = true;
        self.openedFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        self.inputFrame = self.openedFrame;
        self.pendingClose = false;
        self.current = 0;
        _ = self.loadLine();
    }
    

    pub fn close(self: *Self, state: ?*GDInstructionState) void {
        if ((self.open_Field and self.pause)) {
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = self.priorScale;
        }
        self.open_Field = false;
        self.pendingClose = false;
    }
    

    pub fn addLine(self: *Self, state: ?*GDInstructionState, speaker_: ?*String, body: ?*String, portrait_: ?*String, replace: bool) void {
        if (replace) {
            _ = (Inheritance.jx(self.clear()) orelse return);
        }
        _ = (Inheritance.jx(jcall_N70099: { const jcall_N70099_jo = JavaRc.rd(self.lines); const jcall_N70099_ja = .{ (Inheritance.jx(Line.create3(speaker_, body, portrait_)) orelse return) }; break :jcall_N70099 Inheritance.call((jcall_N70099_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N70099_ja); }) orelse return);
        self.pendingClose = false;
        if ((!self.open_Field and ((self.openOnAdd or replace)))) {
            _ = (Inheritance.jx(Inheritance.call(self, "open", .{ state })) orelse return);
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) == @as(i32, 1))) {
            _ = (Inheritance.jx(self.loadLine()) orelse return);
        }
    }
    

    pub fn addChoice(self: *Self, id: ?*String, label: ?*String) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "add", .{ id })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.labels) orelse { Inheritance.raiseNull(); return; }), "add", .{ label })) orelse return);
        self.layoutDirty = true;
    }
    

    pub fn loadLine(self: *Self) void {
        self.focused = 0;
        self.revealed = @as(f64, @floatFromInt(@as(i32, 0)));
        self.layoutDirty = true;
        if ((self.speed <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            _ = (Inheritance.jx(self.skip()) orelse return);
        }
    }
    

    pub fn skip(self: *Self) void {
        if ((self.current < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
            self.revealed = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.current })) orelse return)) orelse { Inheritance.raiseNull(); return; }).body) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)));
        }
    }
    

    pub fn typing(self: *Self) bool {
        const JReturn_14 = bool;
        return ((self.open_Field and (self.current < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "size", .{  })) orelse return Inheritance.none(JReturn_14)))) and (self.revealed < @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "get", .{ self.current })) orelse return Inheritance.none(JReturn_14))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).body) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "length", .{  })) orelse return Inheritance.none(JReturn_14))))));
    }
    

    pub fn waiting(self: *Self) bool {
        const JReturn_15 = bool;
        return (((self.open_Field and !(Inheritance.jx(self.typing()) orelse return Inheritance.none(JReturn_15))) and ((self.current +% @as(i32, 1)) == (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "size", .{  })) orelse return Inheritance.none(JReturn_15)))) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_15)));
    }
    

    pub fn isOpen(self: *Self) bool {
        return self.open_Field;
    }
    

    pub fn finished(self: *Self, frame: i64) bool {
        return (self.finishedFrame == frame);
    }
    

    pub fn advanced(self: *Self, frame: i64) bool {
        return (self.advancedFrame == frame);
    }
    

    pub fn typed(self: *Self, frame: i64) bool {
        return (self.typedFrame == frame);
    }
    

    pub fn chose(self: *Self, frame: i64) bool {
        return (self.pickedFrame == frame);
    }
    

    pub fn picked(self: *Self, frame: i64) ?*String {
        const JReturn_21 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(self.chose(frame)) orelse return Inheritance.none(JReturn_21))) JavaRc.rd(self.picked_Field) else String.literal("")));
    }
    

    pub fn focusedChoice(self: *Self) ?*String {
        const JReturn_22 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(self.waiting()) orelse return Inheritance.none(JReturn_22))) Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "get", .{ self.focused })) orelse return Inheritance.none(JReturn_22))) else String.literal("")));
    }
    

    pub fn speaker(self: *Self) ?*String {
        const JReturn_23 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_23))) String.literal("") else JavaRc.rd((Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "get", .{ self.current })) orelse return Inheritance.none(JReturn_23))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }).speaker_Field)));
    }
    

    pub fn portrait(self: *Self) ?*String {
        const JReturn_24 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_24))) String.literal("") else JavaRc.rd((Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "get", .{ self.current })) orelse return Inheritance.none(JReturn_24))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).portrait_Field)));
    }
    

    pub fn lineIndex(self: *Self) i32 {
        return self.current;
    }
    

    pub fn lineCount(self: *Self) i32 {
        const JReturn_26 = i32;
        return Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "size", .{  });
    }
    

    pub fn advance(self: *Self, state: ?*GDInstructionState) void {
        if ((!self.open_Field or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
            return;
        }
        if ((Inheritance.jx(self.typing()) orelse return)) {
            _ = (Inheritance.jx(self.skip()) orelse return);
        } else if ((Inheritance.jx(self.waiting()) orelse return)) {
            JavaRc.store(&self.picked_Field, Inheritance.upcast(@TypeOf(self.picked_Field), Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.focused })) orelse return))));
            self.pickedFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            _ = (Inheritance.jx(self.clear()) orelse return);
            self.pendingClose = self.closeAtEnd;
        } else if (((self.current +% @as(i32, 1)) < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
            self.current +%= 1;
            self.advancedFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            _ = (Inheritance.jx(self.loadLine()) orelse return);
        } else {
            self.finishedFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            _ = (Inheritance.jx(self.clear()) orelse return);
            if (self.closeAtEnd) {
                _ = (Inheritance.jx(self.close(state)) orelse return);
            }
        }
    }
    

    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        if ((!self.open_Field or (self.inputFrame == frame))) {
            return;
        }
        self.inputFrame = frame;
        if (self.pendingClose) {
            _ = (Inheritance.jx(self.close(state)) orelse return);
            return;
        }
        if ((Inheritance.jx(self.typing()) orelse return)) {
            const before: i32 = Inheritance.toInteger(i32, self.revealed);
            self.revealed = Inheritance.smaller(f64, @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.current })) orelse return)) orelse { Inheritance.raiseNull(); return; }).body) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))), (self.revealed + (self.speed * Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "dialogueDelta").*)));
            if ((Inheritance.toInteger(i32, self.revealed) > before)) {
                self.typedFrame = frame;
            }
        }
        if ((((!self.controls or !(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return)) or !(Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*))) orelse return)) or ((frame -% self.openedFrame) < @as(i64, 2)))) {
            return;
        }
        if ((self.escape and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Escape"))) orelse return))) {
            _ = (Inheritance.jx(self.close(state)) orelse return);
            return;
        }
        if ((Inheritance.jx(self.waiting()) orelse return)) {
            if (((Inheritance.arrayLength(self.bounds) orelse return) != (@as(i32, 2) +% (@as(i32, 4) *% (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))))) {
                _ = (Inheritance.jx(self.choiceBounds((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), array_N74338: { const array_N74338_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N74338_array, 0); break :array_N74338 array_N74338_array; })) orelse return);
            }
            const hit: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return);
            if ((hit >= @as(i32, 0))) {
                self.focused = hit;
                _ = (Inheritance.jx(self.advance(state)) orelse return);
                return;
            }
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Up"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("w"))) orelse return))) {
                self.focused = (Inheritance.remainder(i32, (((self.focused +% (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) -% @as(i32, 1))), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) orelse return);
            } else if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Down"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("s"))) orelse return))) {
                self.focused = (Inheritance.remainder(i32, ((self.focused +% @as(i32, 1))), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) orelse return);
            }
        } else if ((if (self.anywhere) (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).hasDialogueClick()) orelse return) else (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).clicked(layer)) orelse return))) {
            _ = (Inheritance.jx(self.advance(state)) orelse return);
            return;
        }
        if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Space"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Return"))) orelse return))) {
            _ = (Inheritance.jx(self.advance(state)) orelse return);
        }
    }
    

    pub fn choiceBounds(self: *Self, originY: i32, measured: []i32) void {
        const width: i32 = (Inheritance.at(self.style, GDDialogueBox.WIDTH) orelse return).*;
        const height: i32 = (Inheritance.at(self.style, GDDialogueBox.HEIGHT) orelse return).*;
        const margin: i32 = (Inheritance.at(self.style, GDDialogueBox.SIDE_MARGIN) orelse return).*;
        const h: i32 = (Inheritance.at(self.style, GDDialogueBox.BUTTON_HEIGHT) orelse return).*;
        const stack: i32 = (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) *% ((h +% self.spacing))) -% self.spacing);
        const gap: i32 = (Inheritance.at(self.style, GDDialogueBox.GAP) orelse return).*;
        const top: i32 = (if ((originY >= ((stack +% gap) +% @as(i32, 8)))) ((-%stack) -% gap) else (height +% gap));
        const shape: []i32 = array_N76267: { const array_N76267_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((@as(i32, 2) +% (@as(i32, 4) *% (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)))) orelse return)) catch unreachable; @memset(array_N76267_array, 0); break :array_N76267 array_N76267_array; };
        (Inheritance.at(shape, 0) orelse return).* = width;
        (Inheritance.at(shape, 1) orelse return).* = height;
        var widest: i32 = 0;
        for ((Inheritance.notNull(measured) orelse return)) |label| {
            widest = Inheritance.larger(i32, widest, label);
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (i +%= 1) {
            const jrcl_N76590 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76590);
            var w: i32 = (Inheritance.at(self.style, GDDialogueBox.BUTTON_WIDTH) orelse return).*;
            if (((i < (Inheritance.arrayLength(measured) orelse return)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.widthMode) orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("Fit to") })) orelse return))) {
                const text: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.widthMode) orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Fit to each label") })) orelse return)) (Inheritance.at(measured, i) orelse return).* else widest);
                w = Inheritance.smaller(i32, (width -% (@as(i32, 2) *% margin)), Inheritance.larger(i32, (Inheritance.at(self.style, GDDialogueBox.MINIMUM_WIDTH) orelse return).*, (text +% h)));
            }
            const start: i32 = (@as(i32, 2) +% (i *% @as(i32, 4)));
            (Inheritance.at(shape, start) orelse return).* = ((width -% margin) -% w);
            (Inheritance.at(shape, (start +% @as(i32, 1))) orelse return).* = (top +% (i *% ((h +% self.spacing))));
            (Inheritance.at(shape, (start +% @as(i32, 2))) orelse return).* = w;
            (Inheritance.at(shape, (start +% @as(i32, 3))) orelse return).* = h;
            }
        }
        JavaRc.store(&self.bounds, shape);
    }
    

    pub fn layoutBodyText(self: *Self, text: ?*String, font: ?*Font, width: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.starts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ends) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        var first: i32 = 0;
        while ((first < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
            const jrcl_N77740 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77740);
            var end: i32 = first;
            var space: i32 = -1;
            while (((end < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ end })) orelse return)) != @as(i32, @as(u16, '\n'))))) {
                const jrcl_N77822 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77822);
                if (((end > first) and ((Inheritance.jx(jcall_N77873: { const jcall_N77873_jo = font; const jcall_N77873_ja = .{ (Inheritance.jx(text.?.substring2(first, (end +% @as(i32, 1)))) orelse return) }; break :jcall_N77873 Inheritance.call((jcall_N77873_jo orelse { Inheritance.raiseNull(); return; }), "stringWidth", jcall_N77873_ja); }) orelse return) > width))) {
                    break;
                }
                if ((@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ end })) orelse return)) == @as(i32, @as(u16, ' ')))) {
                    space = end;
                }
                end +%= 1;
            }
            if ((((end < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ end })) orelse return)) != @as(i32, @as(u16, '\n')))) and (space > first))) {
                end = space;
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.starts) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, first)) })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ends) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, end)) })) orelse return);
            first = end;
            while (((first < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ first })) orelse return)) == @as(i32, @as(u16, ' '))))) {
                first +%= 1;
            }
            if (((first < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ first })) orelse return)) == @as(i32, @as(u16, '\n'))))) {
                first +%= 1;
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) void {
        @setEvalBranchQuota(5184);
        if ((((!self.open_Field or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) or (width <= @as(i32, 0))) or (height <= @as(i32, 0)))) {
            return;
        }
        const line: ?*Line = Inheritance.upcast(?*Line, Inheritance.cast(?*Line, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.current })) orelse return)));
        const previous: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        const sx: f64 = (@as(f64, @floatFromInt(width)) / @as(f64, @floatFromInt((Inheritance.at(self.style, GDDialogueBox.WIDTH) orelse return).*)));
        const sy: f64 = (@as(f64, @floatFromInt(height)) / @as(f64, @floatFromInt((Inheritance.at(self.style, GDDialogueBox.HEIGHT) orelse return).*)));
        const hasPortrait: bool = ((self.portrait_Field and !(Inheritance.jx(Inheritance.call((JavaRc.rd((line orelse { Inheritance.raiseNull(); return; }).portrait_Field) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) and ((Inheritance.at(self.style, GDDialogueBox.FULL_LEFT) orelse return).* < (Inheritance.at(self.style, GDDialogueBox.BODY_LEFT) orelse return).*));
        const left: i32 = (if (hasPortrait) (Inheritance.at(self.style, GDDialogueBox.BODY_LEFT) orelse return).* else (Inheritance.at(self.style, GDDialogueBox.FULL_LEFT) orelse return).*);
        const textWidth: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(((((Inheritance.at(self.style, GDDialogueBox.BODY_WIDTH) orelse return).* +% (Inheritance.at(self.style, GDDialogueBox.BODY_LEFT) orelse return).*) -% left)))) * sx))));
        const top: i32 = (y +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.style, GDDialogueBox.BODY_TOP) orelse return).*)) * sy))));
        const accent: i32 = (if (((Inheritance.at(self.style, GDDialogueBox.WIDTH) orelse return).* > @as(i32, 800))) @as(i32, 0x296451) else @as(i32, 0x246181));
        { // try
            {
            jtry_37: {
            const normal: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, Inheritance.larger(i32, @as(i32, 10), @divTrunc(height, @as(i32, 11))) })) orelse break :jtry_37));
            const bold: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, Inheritance.larger(i32, @as(i32, 10), @divTrunc(height, @as(i32, 11))) })) orelse break :jtry_37));
            if (self.layoutDirty) {
                _ = (Inheritance.jx(self.layoutBodyText(JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).body), normal, textWidth)) orelse break :jtry_37);
                const widths: []i32 = array_N80663: { const array_N80663_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.jx(Inheritance.call((JavaRc.rd(self.labels) orelse { Inheritance.raiseNull(); break :jtry_37; }), "size", .{  })) orelse break :jtry_37)) orelse break :jtry_37)) catch unreachable; @memset(array_N80663_array, 0); break :array_N80663 array_N80663_array; };
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength(widths) orelse break :jtry_37))) : (i +%= 1) {
                    const jrcl_N80725 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80725);
                    _ = value_N80737: { const value_N80737_ja = widths; const value_N80737_ji = i; const value_N80737_jv = Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt((Inheritance.jx(jcall_N80803: { const jcall_N80803_jo = bold; const jcall_N80803_ja = .{ Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.labels) orelse { Inheritance.raiseNull(); break :jtry_37; }), "get", .{ i })) orelse break :jtry_37)) }; break :jcall_N80803 Inheritance.call((jcall_N80803_jo orelse { Inheritance.raiseNull(); break :jtry_37; }), "stringWidth", jcall_N80803_ja); }) orelse break :jtry_37))) / sx))); (Inheritance.at(value_N80737_ja, value_N80737_ji) orelse break :jtry_37).* = value_N80737_jv; break :value_N80737 {}; };
                    }
                }
                _ = (Inheritance.jx(self.choiceBounds(Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(y)) / sy))), widths)) orelse break :jtry_37);
                self.layoutDirty = false;
            }
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, (y +% @divTrunc(height, @as(i32, 8))), width, @divTrunc((height *% @as(i32, 7)), @as(i32, 8)), accent)) orelse break :jtry_37);
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% @as(i32, 4)), ((y +% @divTrunc(height, @as(i32, 8))) +% @as(i32, 4)), (width -% @as(i32, 8)), (@divTrunc((height *% @as(i32, 7)), @as(i32, 8)) -% @as(i32, 8)), 0x162338)) orelse break :jtry_37);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_37; }), "setFont", .{ bold })) orelse break :jtry_37);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).speaker_Field) orelse { Inheritance.raiseNull(); break :jtry_37; }), "isEmpty", .{  })) orelse break :jtry_37)) {
                const plate: i32 = Inheritance.smaller(i32, @divTrunc((width *% @as(i32, 4)), @as(i32, 5)), Inheritance.larger(i32, @divTrunc(width, @as(i32, 4)), ((Inheritance.jx(Inheritance.call((bold orelse { Inheritance.raiseNull(); break :jtry_37; }), "stringWidth", .{ JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).speaker_Field) })) orelse break :jtry_37) +% @as(i32, 40))));
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% @divTrunc(width, @as(i32, 16))), y, plate, @divTrunc(height, @as(i32, 4)), accent)) orelse break :jtry_37);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).speaker_Field), ((x +% @divTrunc(width, @as(i32, 16))) +% @divTrunc(plate, @as(i32, 2))), (y +% @divTrunc(height, @as(i32, 8))))) orelse break :jtry_37);
            }
            if (hasPortrait) {
                const inset: i32 = (x +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.style, GDDialogueBox.FULL_LEFT) orelse break :jtry_37).*)) * sx))));
                const size: i32 = (Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(((left -% (Inheritance.at(self.style, GDDialogueBox.FULL_LEFT) orelse break :jtry_37).*)))) * sx))) -% @as(i32, 14));
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, inset, top, size, size, accent)) orelse break :jtry_37);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).portrait_Field), (inset +% @divTrunc(size, @as(i32, 2))), (top +% @divTrunc(size, @as(i32, 2))))) orelse break :jtry_37);
            }
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_37; }), "setFont", .{ normal })) orelse break :jtry_37);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.starts) orelse { Inheritance.raiseNull(); break :jtry_37; }), "size", .{  })) orelse break :jtry_37))) : (i +%= 1) {
                const jrcl_N82590 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82590);
                const start: i32 = (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.starts) orelse { Inheritance.raiseNull(); break :jtry_37; }), "get", .{ i })) orelse break :jtry_37)) orelse break :jtry_37);
                const end: i32 = Inheritance.smaller(i32, (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ends) orelse { Inheritance.raiseNull(); break :jtry_37; }), "get", .{ i })) orelse break :jtry_37)) orelse break :jtry_37), Inheritance.toInteger(i32, self.revealed));
                if ((end <= start)) {
                    continue;
                }
                _ = (Inheritance.jx(GDSettingsDialog.text(graphics, (Inheritance.jx(JavaRc.rd((line orelse { Inheritance.raiseNull(); break :jtry_37; }).body).?.substring2(start, end)) orelse break :jtry_37), (x +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(left)) * sx)))), ((top +% (i *% (Inheritance.jx(Inheritance.call((normal orelse { Inheritance.raiseNull(); break :jtry_37; }), "getHeight", .{  })) orelse break :jtry_37))) +% @divTrunc((Inheritance.jx(Inheritance.call((normal orelse { Inheritance.raiseNull(); break :jtry_37; }), "getHeight", .{  })) orelse break :jtry_37), @as(i32, 2))), 0xffffff)) orelse break :jtry_37);
                }
            }
            if ((Inheritance.jx(self.waiting()) orelse break :jtry_37)) {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_37; }), "setFont", .{ bold })) orelse break :jtry_37);
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ids) orelse { Inheritance.raiseNull(); break :jtry_37; }), "size", .{  })) orelse break :jtry_37))) : (i +%= 1) {
                    const jrcl_N83438 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83438);
                    const start: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
                    const bx: i32 = (x +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.bounds, start) orelse break :jtry_37).*)) * sx))));
                    const by: i32 = (y +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.bounds, (start +% @as(i32, 1))) orelse break :jtry_37).*)) * sy))));
                    const w: i32 = Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.bounds, (start +% @as(i32, 2))) orelse break :jtry_37).*)) * sx)));
                    const h: i32 = Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.bounds, (start +% @as(i32, 3))) orelse break :jtry_37).*)) * sy)));
                    _ = (Inheritance.jx(GDSettingsDialog.box(graphics, bx, by, w, h, (if ((i == self.focused)) @as(i32, 0x8c5b26) else accent))) orelse break :jtry_37);
                    _ = (Inheritance.jx(GDSettingsDialog.center(graphics, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.labels) orelse { Inheritance.raiseNull(); break :jtry_37; }), "get", .{ i })) orelse break :jtry_37)), (bx +% @divTrunc(w, @as(i32, 2))), (by +% @divTrunc(h, @as(i32, 2))))) orelse break :jtry_37);
                    }
                }
            } else if (!(Inheritance.jx(self.typing()) orelse break :jtry_37)) {
                _ = (Inheritance.jx(GDSettingsDialog.text(graphics, String.literal(">"), ((x +% width) -% @as(i32, 46)), ((y +% height) -% @as(i32, 34)), 0xffdc84)) orelse break :jtry_37);
            }
            }
            }
            const jsaved_37 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ previous })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_37);
            if (Inheritance.thrown()) return;
        }
    }
    pub const Line = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Line";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        speaker_Field: ?*String = null,
        body: ?*String = null,
        portrait_Field: ?*String = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create3(speaker_: ?*String, body: ?*String, portrait_: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(speaker_, body, portrait_);
            return this;
        }

        pub fn jinit3(this: *Self1, speaker_: ?*String, body: ?*String, portrait_: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.speaker_Field, speaker_);
            JavaRc.store(&this.body, body);
            JavaRc.store(&this.portrait_Field, portrait_);
        }
    };
};

