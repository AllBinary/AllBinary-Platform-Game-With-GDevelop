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
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Long = @import("java/lang/Long.zig").Long;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const IndexOutOfBoundsException = @import("java/lang/IndexOutOfBoundsException.zig").IndexOutOfBoundsException;
const Math = @import("java/lang/Math.zig").Math;

// Original dialog bounds and labels, shared settings by storage name. 
pub const GDSettingsDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDSettingsDialog";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pause: bool = false,
    freeze: bool = false,
    save: bool = false,
    closeOnEscape: bool = false,
    title: ?*String = null,
    storage: ?*String = null,
    resetLabel: ?*String = null,
    bounds: []i32 = &.{},
    buttons: []?*String = &.{},
    rows: ?*ArrayList = null,
    categories: ?*ArrayList = null,
    page_Field: i32 = 0,
    selection: i32 = 0,
    first: i32 = 0,
    previousScale: f64 = 0.0,
    lastInput: i64 = 0,
    changed_Field: i64 = 0,
    moved_Field: i64 = 0,
    closed: i64 = 0,
    clicked_Field: ?*String = null,
    pub var EMPTY: ?*GDSettingsDialog = null;
    pub const SLIDER: i32 = 0;
    pub const TOGGLE: i32 = 1;
    pub const CHOICE: i32 = 2;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDSettingsDialog.create9(false, false, false, false, String.literal(""), String.literal(""), String.literal(""), array_N65855: { const array_N65855_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65855_array, 0); break :array_N65855 array_N65855_array; }, array_N65878: { const array_N65878_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N65878_array, null); break :array_N65878 array_N65878_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDSettingsDialog");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDSettingsDialog");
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
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.rows, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.categories, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        this.previousScale = @as(f64, @floatFromInt(@as(i32, 1)));
        this.lastInput = @as(i64, -1);
        this.changed_Field = @as(i64, -1);
        this.moved_Field = @as(i64, -1);
        this.closed = @as(i64, -1);
        JavaRc.store(&this.clicked_Field, String.literal(""));
    }
    

    pub fn create9(pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: ?*String, storage: ?*String, resetLabel: ?*String, bounds: []i32, buttons: []?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit9(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons);
        return this;
    }

    pub fn jinit9(this: *Self, pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: ?*String, storage: ?*String, resetLabel: ?*String, bounds: []i32, buttons: []?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.pause = pause;
        this.freeze = freeze;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        JavaRc.store(&this.title, title);
        JavaRc.store(&this.storage, storage);
        JavaRc.store(&this.resetLabel, resetLabel);
        JavaRc.store(&this.bounds, bounds);
        JavaRc.store(&this.buttons, buttons);
    }
    

    // throws Exception
    pub fn add(self: *Self, state: ?*GDInstructionState, item: ?*Item, caption: ?*String, category: ?*String) void {
        for ((Inheritance.jx(Inheritance.forEachItems(?*Row, JavaRc.rd(self.rows))) orelse return)) |row_| {
            const jrcl_N71560 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71560);
            _ = JavaRc.rd(row_);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(((row_ orelse { Inheritance.raiseNull(); return; }).item orelse { Inheritance.raiseNull(); return; }).id) orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).id) })) orelse return)) {
                return;
            }
        }
        const shared: ?*Item = Inheritance.upcast(?*Item, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "dialogs").*) orelse { Inheritance.raiseNull(); return; }).register(state, self, item)) orelse return));
        _ = (Inheritance.jx(jcall_N71806: { const jcall_N71806_jo = JavaRc.rd(self.rows); const jcall_N71806_ja = .{ (Inheritance.jx(Row.create3(shared, caption, category)) orelse return) }; break :jcall_N71806 Inheritance.call((jcall_N71806_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N71806_ja); }) orelse return);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return; }), "contains", .{ category })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return; }), "add", .{ category })) orelse return);
        }
    }
    

    // throws Exception
    pub fn slider(self: *Self, state: ?*GDInstructionState, id: ?*String, label: ?*String, low: f64, high: f64, initial: f64, step: f64, suffix: ?*String, group: ?*String) void {
        _ = self.add(state, (Inheritance.jx(Item.create8(GDSettingsDialog.SLIDER, id, low, high, step, initial, array_N72251: { const array_N72251_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N72251_array, null); break :array_N72251 array_N72251_array; }, suffix)) orelse return), label, group);
    }
    

    // throws Exception
    pub fn toggle(self: *Self, state: ?*GDInstructionState, id: ?*String, label: ?*String, on: bool, group: ?*String) void {
        _ = self.add(state, (Inheritance.jx(Item.create8(GDSettingsDialog.TOGGLE, id, @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(@as(i32, 1))), @as(f64, @floatFromInt(@as(i32, 1))), @as(f64, @floatFromInt((if (on) @as(i32, 1) else 0))), array_N72681: { const array_N72681_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N72681_array, null); break :array_N72681 array_N72681_array; }, String.literal(""))) orelse return), label, group);
    }
    

    // throws Exception
    pub fn choice(self: *Self, state: ?*GDInstructionState, id: ?*String, label: ?*String, values: ?*String, initial: i32, group: ?*String) void {
        const options: []?*String = (Inheritance.jx(Inheritance.call((values orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return);
        _ = self.add(state, (Inheritance.jx(Item.create8(GDSettingsDialog.CHOICE, id, @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(((Inheritance.arrayLength(options) orelse return) -% @as(i32, 1)))), @as(f64, @floatFromInt(@as(i32, 1))), @as(f64, @floatFromInt(initial)), options, String.literal(""))) orelse return), label, group);
    }
    

    pub fn describe(self: *Self, id: ?*String, text_: ?*String) void {
        for ((Inheritance.jx(Inheritance.forEachItems(?*Row, JavaRc.rd(self.rows))) orelse return)) |row_| {
            const jrcl_N73321 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73321);
            _ = JavaRc.rd(row_);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(((row_ orelse { Inheritance.raiseNull(); return; }).item orelse { Inheritance.raiseNull(); return; }).id) orelse { Inheritance.raiseNull(); return; }), "equals", .{ id })) orelse return)) {
                JavaRc.store(&(row_ orelse { Inheritance.raiseNull(); return; }).description, Inheritance.upcast(@TypeOf((row_ orelse { Inheritance.raiseNull(); return; }).description), text_));
            }
        }
    }
    

    pub fn reset(self: *Self, layer: ?*GDGameLayer) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rows) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.lastInput = @as(i64, -1);
        self.closed = @as(i64, -1);
        self.moved_Field = @as(i64, -1);
        self.changed_Field = @as(i64, -1);
        JavaRc.store(&self.clicked_Field, String.literal(""));
        _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ false });
    }
    

    pub fn open(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        if ((!(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return) and self.freeze)) {
            self.previousScale = Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").*;
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (!self.pause) {
            JavaRc.store(&(JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "dialogs").*) orelse { Inheritance.raiseNull(); return; }).active, Inheritance.upcast(@TypeOf((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "dialogs").*) orelse { Inheritance.raiseNull(); return; }).active), self.storage));
        }
        self.page_Field = 0;
        self.selection = 0;
        self.first = 0;
        self.lastInput = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        self.closed = @as(i64, -1);
        JavaRc.store(&self.clicked_Field, String.literal(""));
        _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ true });
    }
    

    pub fn close(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        if (self.freeze) {
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = self.previousScale;
        }
        self.closed = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ false });
    }
    

    pub fn page(self: *Self) i32 {
        return self.page_Field;
    }
    

    pub fn rowCount(self: *Self) i32 {
        const JReturn_23 = i32;
        return Inheritance.call((JavaRc.rd(self.rows) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "size", .{  });
    }
    

    pub fn wasClosed(self: *Self, frame: i64) bool {
        return (self.closed == frame);
    }
    

    pub fn moved(self: *Self, frame: i64) bool {
        return (self.moved_Field == frame);
    }
    

    pub fn changed(self: *Self, frame: i64) bool {
        return (self.changed_Field == frame);
    }
    

    pub fn clicked(self: *Self, name: ?*String) bool {
        const JReturn_27 = bool;
        return (!(Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_27)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clicked_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_27)));
    }
    

    pub fn count(self: *Self) i32 {
        const JReturn_28 = i32;
        if (self.pause) {
            return (Inheritance.arrayLength(self.buttons) orelse return Inheritance.none(JReturn_28));
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_28))) {
            return 0;
        }
        var count_: i32 = 0;
        const category: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "get", .{ self.page_Field })) orelse return Inheritance.none(JReturn_28))));
        for ((Inheritance.jx(Inheritance.forEachItems(?*Row, JavaRc.rd(self.rows))) orelse return Inheritance.none(JReturn_28))) |row_| {
            const jrcl_N75430 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75430);
            _ = JavaRc.rd(row_);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd((row_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).category) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "equals", .{ category })) orelse return Inheritance.none(JReturn_28))) {
                count_ +%= 1;
            }
        }
        return count_;
    }
    

    pub fn row(self: *Self, index: i32) ?*Row {
        const JReturn_30 = ?*Row;
        const category: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "get", .{ self.page_Field })) orelse return Inheritance.none(JReturn_30))));
        var current: i32 = 0;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Row, JavaRc.rd(self.rows))) orelse return Inheritance.none(JReturn_30))) |row_| {
            const jrcl_N75724 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75724);
            _ = JavaRc.rd(row_);
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd((row_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).category) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "equals", .{ category })) orelse return Inheritance.none(JReturn_30)) and (value_N75795: { const value_N75795_value = current; current +%= 1; break :value_N75795 value_N75795_value; } == index))) {
                return JavaRc.hold(jrcl_N75724 - 1, Inheritance.upcast(?*Row, row_));
            }
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IndexOutOfBoundsException, "create1", .{ String.plus(String.literal("Settings row "), index) })) orelse return Inheritance.none(JReturn_30))); return Inheritance.none(JReturn_30); }
    }
    

    pub fn capacity(self: *Self) i32 {
        const JReturn_32 = i32;
        if (self.pause) {
            return (Inheritance.arrayLength(self.buttons) orelse return Inheritance.none(JReturn_32));
        }
        return Inheritance.larger(i32, @as(i32, 1), (Inheritance.quotient(i32, (((Inheritance.at(self.bounds, 22) orelse return Inheritance.none(JReturn_32)).* +% (Inheritance.at(self.bounds, 2) orelse return Inheritance.none(JReturn_32)).*)), (((Inheritance.at(self.bounds, 6) orelse return Inheritance.none(JReturn_32)).* +% (Inheritance.at(self.bounds, 2) orelse return Inheritance.none(JReturn_32)).*))) orelse return Inheritance.none(JReturn_32)));
    }
    

    pub fn top(self: *Self, index: i32) i32 {
        const JReturn_33 = i32;
        return ((Inheritance.at(self.bounds, 4) orelse return Inheritance.none(JReturn_33)).* +% (((index -% self.first)) *% (((Inheritance.at(self.bounds, 6) orelse return Inheritance.none(JReturn_33)).* +% (Inheritance.at(self.bounds, 2) orelse return Inheritance.none(JReturn_33)).*))));
    }
    

    pub fn contains(bounds: []i32, offset: i32, x: i32, y: i32) bool {
        const JReturn_34 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return ((((x >= (Inheritance.at(bounds, offset) orelse return Inheritance.none(JReturn_34)).*) and (y >= (Inheritance.at(bounds, (offset +% @as(i32, 1))) orelse return Inheritance.none(JReturn_34)).*)) and (x < ((Inheritance.at(bounds, offset) orelse return Inheritance.none(JReturn_34)).* +% (Inheritance.at(bounds, (offset +% @as(i32, 2))) orelse return Inheritance.none(JReturn_34)).*))) and (y < ((Inheritance.at(bounds, (offset +% @as(i32, 1))) orelse return Inheritance.none(JReturn_34)).* +% (Inheritance.at(bounds, (offset +% @as(i32, 3))) orelse return Inheritance.none(JReturn_34)).*)));
    }
    

    // throws Exception
    pub fn adjust(self: *Self, state: ?*GDInstructionState, item: ?*Item, desired: f64) void {
        const previous: f64 = Inheritance.number(f64, (item orelse { Inheritance.raiseNull(); return; }).value);
        _ = (Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).assign(desired)) orelse return);
        if ((previous != (item orelse { Inheritance.raiseNull(); return; }).value)) {
            self.changed_Field = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "dialogs").*) orelse { Inheritance.raiseNull(); return; }).write(state, self, item)) orelse return);
        }
    }
    

    pub fn select(self: *Self, state: ?*GDInstructionState, index: i32) void {
        if ((self.selection != index)) {
            self.moved_Field = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        }
        self.selection = index;
        self.first = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, self.first, index));
        if ((index >= (self.first +% (Inheritance.jx(self.capacity()) orelse return)))) {
            self.first = ((index -% (Inheritance.jx(self.capacity()) orelse return)) +% @as(i32, 1));
        }
    }
    

    // throws Exception
    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        @setEvalBranchQuota(5136);
        const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        if ((self.lastInput == frame)) {
            return;
        }
        self.lastInput = frame;
        JavaRc.store(&self.clicked_Field, String.literal(""));
        if (!(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return)) {
            return;
        }
        const px: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).dialogCoordinate(layer, true)) orelse return);
        const py: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).dialogCoordinate(layer, false)) orelse return);
        if ((((self.closeOnEscape and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Escape"))) orelse return))) or ((!self.pause and (Inheritance.jx(GDSettingsDialog.contains(JavaRc.rd(self.bounds), 11, px, py)) orelse return))))) {
            _ = (Inheritance.jx(self.close(state, layer)) orelse return);
            return;
        }
        if (!self.pause) {
            if ((Inheritance.jx(GDSettingsDialog.contains(JavaRc.rd(self.bounds), 15, px, py)) orelse return)) {
                for ((Inheritance.jx(Inheritance.forEachItems(?*Row, JavaRc.rd(self.rows))) orelse return)) |row_| {
                    const jrcl_N78446 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78446);
                    _ = JavaRc.rd(row_);
                    _ = (Inheritance.jx(self.adjust(state, JavaRc.rd((row_ orelse { Inheritance.raiseNull(); return; }).item), ((row_ orelse { Inheritance.raiseNull(); return; }).item orelse { Inheritance.raiseNull(); return; }).initial)) orelse return);
                }
                return;
            }
            if ((((((Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) > @as(i32, 1)) and (py >= (Inheritance.at(self.bounds, 8) orelse return).*)) and (py < ((Inheritance.at(self.bounds, 8) orelse return).* +% (Inheritance.at(self.bounds, 10) orelse return).*))) and (px >= (Inheritance.at(self.bounds, 7) orelse return).*))) {
                const requested: i32 = (Inheritance.quotient(i32, ((px -% (Inheritance.at(self.bounds, 7) orelse return).*)), (((Inheritance.at(self.bounds, 9) orelse return).* +% (Inheritance.at(self.bounds, 2) orelse return).*))) orelse return);
                if (((requested < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) and (requested != self.page_Field))) {
                    self.page_Field = requested;
                    self.first = 0;
                    self.selection = 0;
                    self.moved_Field = frame;
                }
                return;
            }
        }
        const count_: i32 = (Inheritance.jx(self.count()) orelse return);
        if ((count_ == @as(i32, 0))) {
            return;
        }
        if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Up"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("w"))) orelse return))) {
            _ = (Inheritance.jx(self.select(state, (Inheritance.remainder(i32, (((self.selection +% count_) -% @as(i32, 1))), count_) orelse return))) orelse return);
        }
        if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Down"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("s"))) orelse return))) {
            _ = (Inheritance.jx(self.select(state, (Inheritance.remainder(i32, ((self.selection +% @as(i32, 1))), count_) orelse return))) orelse return);
        }
        const left: i32 = (Inheritance.at(self.bounds, 3) orelse return).*;
        const width: i32 = (Inheritance.at(self.bounds, 5) orelse return).*;
        var hit: bool = false;
        if (((px >= left) and (px < (left +% width)))) {
            {
                var i: i32 = self.first;
                while ((i < Inheritance.smaller(i32, count_, (self.first +% (Inheritance.jx(self.capacity()) orelse return))))) : (i +%= 1) {
                const jrcl_N79941 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79941);
                if (((py >= (Inheritance.jx(self.top(i)) orelse return)) and (py < ((Inheritance.jx(self.top(i)) orelse return) +% (Inheritance.at(self.bounds, 6) orelse return).*)))) {
                    _ = (Inheritance.jx(self.select(state, i)) orelse return);
                    hit = true;
                    break;
                }
                }
            }
        }
        const confirm: bool = ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Return"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Space"))) orelse return));
        if (self.pause) {
            if ((hit or confirm)) {
                JavaRc.store(&self.clicked_Field, Inheritance.upcast(@TypeOf(self.clicked_Field), (Inheritance.at(self.buttons, self.selection) orelse return).*));
                _ = (Inheritance.jx(self.close(state, layer)) orelse return);
            }
            return;
        }
        const previous: bool = ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Left"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("a"))) orelse return));
        const next: bool = ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Right"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("d"))) orelse return));
        if ((((!hit and !previous) and !next) and !confirm)) {
            return;
        }
        const item: ?*Item = Inheritance.upcast(?*Item, JavaRc.rd(((Inheritance.jx(self.row(self.selection)) orelse return) orelse { Inheritance.raiseNull(); return; }).item));
        if (((item orelse { Inheritance.raiseNull(); return; }).kind == GDSettingsDialog.TOGGLE)) {
            _ = (Inheritance.jx(self.adjust(state, item, @as(f64, @floatFromInt((if (((item orelse { Inheritance.raiseNull(); return; }).value >= @as(f64, 0.5))) @as(i32, 0) else 1))))) orelse return);
        } else if (((item orelse { Inheritance.raiseNull(); return; }).kind == GDSettingsDialog.CHOICE)) {
            const step: i32 = (if ((previous or (hit and (px < (left +% @divTrunc((width *% @as(i32, 3)), @as(i32, 5))))))) -1 else @as(i32, 1));
            const size: i32 = (Inheritance.arrayLength((item orelse { Inheritance.raiseNull(); return; }).choices) orelse return);
            if ((size > @as(i32, 0))) {
                _ = (Inheritance.jx(self.adjust(state, item, @as(f64, @floatFromInt((Inheritance.remainder(i32, (((Inheritance.toInteger(i32, (item orelse { Inheritance.raiseNull(); return; }).value) +% size) +% step)), size) orelse return))))) orelse return);
            }
        } else if (hit) {
            const sliderLeft: i32 = (left +% @divTrunc(width, @as(i32, 2)));
            const fraction: f64 = (@as(f64, @floatFromInt(((px -% sliderLeft)))) / @as(f64, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), (@divTrunc(width, @as(i32, 2)) -% @as(i32, 100))))));
            _ = (Inheritance.jx(self.adjust(state, item, ((item orelse { Inheritance.raiseNull(); return; }).low + ((((item orelse { Inheritance.raiseNull(); return; }).high - (item orelse { Inheritance.raiseNull(); return; }).low)) * Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), fraction)))))) orelse return);
        } else if (!confirm) {
            _ = (Inheritance.jx(self.adjust(state, item, ((item orelse { Inheritance.raiseNull(); return; }).value + ((if (previous) (-(item orelse { Inheritance.raiseNull(); return; }).step) else (item orelse { Inheritance.raiseNull(); return; }).step))))) orelse return);
        }
    }
    

    pub fn box(g: ?*Graphics, left: i32, top_: i32, w: i32, h: i32, color: i32) void {
        if (Self.jclinit()) return Inheritance.none(void);
        if (((w <= @as(i32, 0)) or (h <= @as(i32, 0)))) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | color) })) orelse return);
        if (((w < @as(i32, 12)) or (h < @as(i32, 12)))) {
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ left, top_, w, h })) orelse return);
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ left, (top_ +% @as(i32, 4)), w, (h -% @as(i32, 8)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 1)), (top_ +% @as(i32, 2)), (w -% @as(i32, 2)), 2 })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 1)), ((top_ +% h) -% @as(i32, 4)), (w -% @as(i32, 2)), 2 })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 2)), (top_ +% @as(i32, 1)), (w -% @as(i32, 4)), 1 })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 2)), ((top_ +% h) -% @as(i32, 2)), (w -% @as(i32, 4)), 1 })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 4)), top_, (w -% @as(i32, 8)), 1 })) orelse return);
        _ = Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (left +% @as(i32, 4)), ((top_ +% h) -% @as(i32, 1)), (w -% @as(i32, 8)), 1 });
    }
    

    pub fn text(g: ?*Graphics, label: ?*String, left: i32, middle: i32, color: i32) void {
        if (Self.jclinit()) return Inheritance.none(void);
        _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | color) })) orelse return);
        _ = jcall_N83603: { const jcall_N83603_jo = g; const jcall_N83603_ja = .{ label, left, (middle -% @divTrunc((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return), @as(i32, 2))), (Inheritance.Declaring(Graphics, "TOP").TOP | Inheritance.Declaring(Graphics, "LEFT").LEFT) }; break :jcall_N83603 Inheritance.call((jcall_N83603_jo orelse { Inheritance.raiseNull(); return; }), "drawString", jcall_N83603_ja); };
    }
    

    pub fn center(g: ?*Graphics, label: ?*String, x: i32, middle: i32) void {
        if (Self.jclinit()) return Inheritance.none(void);
        _ = GDSettingsDialog.text(g, label, (x -% @divTrunc((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "stringWidth", .{ label })) orelse return), @as(i32, 2))), middle, 0xffffff);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        @setEvalBranchQuota(5608);
        const original: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        const width: i32 = (Inheritance.at(self.bounds, 0) orelse return).*;
        const height: i32 = (Inheritance.at(self.bounds, 1) orelse return).*;
        const accent: i32 = (if (self.pause) @as(i32, 0x9959ba) else @as(i32, 0x316eaf));
        { // try
            {
            jtry_44: {
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% @as(i32, 16)), (y +% @as(i32, 16)), (width -% @as(i32, 32)), (height -% @as(i32, 32)), 0x172640)) orelse break :jtry_44);
            _ = (Inheritance.jx(jcall_N84703: { const jcall_N84703_jo = graphics; const jcall_N84703_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 30 })) orelse break :jtry_44) }; break :jcall_N84703 Inheritance.call((jcall_N84703_jo orelse { Inheritance.raiseNull(); break :jtry_44; }), "setFont", jcall_N84703_ja); }) orelse break :jtry_44);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.title), (x +% @divTrunc(width, @as(i32, 2))), (y +% @as(i32, 58)))) orelse break :jtry_44);
            _ = (Inheritance.jx(jcall_N84917: { const jcall_N84917_jo = graphics; const jcall_N84917_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 22 })) orelse break :jtry_44) }; break :jcall_N84917 Inheritance.call((jcall_N84917_jo orelse { Inheritance.raiseNull(); break :jtry_44; }), "setFont", jcall_N84917_ja); }) orelse break :jtry_44);
            if (!self.pause) {
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% (Inheritance.at(self.bounds, 11) orelse break :jtry_44).*), (y +% (Inheritance.at(self.bounds, 12) orelse break :jtry_44).*), (Inheritance.at(self.bounds, 13) orelse break :jtry_44).*, (Inheritance.at(self.bounds, 14) orelse break :jtry_44).*, 0x953a64)) orelse break :jtry_44);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.literal("X"), ((x +% (Inheritance.at(self.bounds, 11) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 13) orelse break :jtry_44).*, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, 12) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 14) orelse break :jtry_44).*, @as(i32, 2))))) orelse break :jtry_44);
                if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); break :jtry_44; }), "size", .{  })) orelse break :jtry_44) > @as(i32, 1))) {
                    {
                        var i: i32 = 0;
                        while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); break :jtry_44; }), "size", .{  })) orelse break :jtry_44))) : (i +%= 1) {
                        const jrcl_N85512 = JavaRc.enter(); defer JavaRc.leave(jrcl_N85512);
                        const left: i32 = ((x +% (Inheritance.at(self.bounds, 7) orelse break :jtry_44).*) +% (i *% (((Inheritance.at(self.bounds, 9) orelse break :jtry_44).* +% (Inheritance.at(self.bounds, 2) orelse break :jtry_44).*))));
                        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, (y +% (Inheritance.at(self.bounds, 8) orelse break :jtry_44).*), (Inheritance.at(self.bounds, 9) orelse break :jtry_44).*, (Inheritance.at(self.bounds, 10) orelse break :jtry_44).*, (if ((i == self.page_Field)) accent else @as(i32, 0x324763)))) orelse break :jtry_44);
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.categories) orelse { Inheritance.raiseNull(); break :jtry_44; }), "get", .{ i })) orelse break :jtry_44)), (left +% @divTrunc((Inheritance.at(self.bounds, 9) orelse break :jtry_44).*, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, 8) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 10) orelse break :jtry_44).*, @as(i32, 2))))) orelse break :jtry_44);
                        }
                    }
                }
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% (Inheritance.at(self.bounds, 15) orelse break :jtry_44).*), (y +% (Inheritance.at(self.bounds, 16) orelse break :jtry_44).*), (Inheritance.at(self.bounds, 17) orelse break :jtry_44).*, (Inheritance.at(self.bounds, 18) orelse break :jtry_44).*, 0x804666)) orelse break :jtry_44);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.resetLabel), ((x +% (Inheritance.at(self.bounds, 15) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 17) orelse break :jtry_44).*, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, 16) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 18) orelse break :jtry_44).*, @as(i32, 2))))) orelse break :jtry_44);
                if (((((Inheritance.jx(self.count()) orelse break :jtry_44) > @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(((Inheritance.jx(self.row(self.selection)) orelse break :jtry_44) orelse { Inheritance.raiseNull(); break :jtry_44; }).description) orelse { Inheritance.raiseNull(); break :jtry_44; }), "isEmpty", .{  })) orelse break :jtry_44)) and (width > @as(i32, 700)))) {
                    _ = (Inheritance.jx(jcall_N86812: { const jcall_N86812_jo = graphics; const jcall_N86812_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, 18 })) orelse break :jtry_44) }; break :jcall_N86812 Inheritance.call((jcall_N86812_jo orelse { Inheritance.raiseNull(); break :jtry_44; }), "setFont", jcall_N86812_ja); }) orelse break :jtry_44);
                    _ = (Inheritance.jx(GDSettingsDialog.text(graphics, JavaRc.rd(((Inheritance.jx(self.row(self.selection)) orelse break :jtry_44) orelse { Inheritance.raiseNull(); break :jtry_44; }).description), (((x +% (Inheritance.at(self.bounds, 15) orelse break :jtry_44).*) +% (Inheritance.at(self.bounds, 17) orelse break :jtry_44).*) +% @as(i32, 14)), ((y +% (Inheritance.at(self.bounds, 16) orelse break :jtry_44).*) +% @divTrunc((Inheritance.at(self.bounds, 18) orelse break :jtry_44).*, @as(i32, 2))), 0xbbcde4)) orelse break :jtry_44);
                    _ = (Inheritance.jx(jcall_N87190: { const jcall_N87190_jo = graphics; const jcall_N87190_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 22 })) orelse break :jtry_44) }; break :jcall_N87190 Inheritance.call((jcall_N87190_jo orelse { Inheritance.raiseNull(); break :jtry_44; }), "setFont", jcall_N87190_ja); }) orelse break :jtry_44);
                }
            }
            const left: i32 = (x +% (Inheritance.at(self.bounds, 3) orelse break :jtry_44).*);
            const w: i32 = (Inheritance.at(self.bounds, 5) orelse break :jtry_44).*;
            const h: i32 = (Inheritance.at(self.bounds, 6) orelse break :jtry_44).*;
            {
                var i: i32 = self.first;
                while ((i < Inheritance.smaller(i32, (Inheritance.jx(self.count()) orelse break :jtry_44), (self.first +% (Inheritance.jx(self.capacity()) orelse break :jtry_44))))) : (i +%= 1) {
                const jrcl_N87486 = JavaRc.enter(); defer JavaRc.leave(jrcl_N87486);
                const top_: i32 = (y +% (Inheritance.jx(self.top(i)) orelse break :jtry_44));
                const middle: i32 = (top_ +% @divTrunc(h, @as(i32, 2)));
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, top_, w, h, (if ((i == self.selection)) accent else @as(i32, 0x2a415e)))) orelse break :jtry_44);
                if (self.pause) {
                    _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((Inheritance.at(self.buttons, i) orelse break :jtry_44).*), (left +% @divTrunc(w, @as(i32, 2))), middle)) orelse break :jtry_44);
                } else {
                    const row_: ?*Row = Inheritance.upcast(?*Row, (Inheritance.jx(self.row(i)) orelse break :jtry_44));
                    const item: ?*Item = Inheritance.upcast(?*Item, JavaRc.rd((row_ orelse { Inheritance.raiseNull(); break :jtry_44; }).item));
                    _ = (Inheritance.jx(GDSettingsDialog.text(graphics, JavaRc.rd((row_ orelse { Inheritance.raiseNull(); break :jtry_44; }).caption), (left +% @as(i32, 16)), middle, 0xffffff)) orelse break :jtry_44);
                    if (((item orelse { Inheritance.raiseNull(); break :jtry_44; }).kind == GDSettingsDialog.SLIDER)) {
                        const track: i32 = (left +% @divTrunc(w, @as(i32, 2)));
                        const range: i32 = (@divTrunc(w, @as(i32, 2)) -% @as(i32, 100));
                        const fill: i32 = Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(range)) * (((item orelse { Inheritance.raiseNull(); break :jtry_44; }).value - (item orelse { Inheritance.raiseNull(); break :jtry_44; }).low))) / Inheritance.larger(f64, @as(f64, 0.000001), ((item orelse { Inheritance.raiseNull(); break :jtry_44; }).high - (item orelse { Inheritance.raiseNull(); break :jtry_44; }).low)))));
                        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, track, (middle -% @as(i32, 4)), range, 8, 0x101c2b)) orelse break :jtry_44);
                        if ((fill > @as(i32, 0))) {
                            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, track, (middle -% @as(i32, 4)), fill, 8, 0x88d9ed)) orelse break :jtry_44);
                        }
                        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_44; }), "setColor", .{ @as(i32, @bitCast(@as(u32, 0xffffffff))) })) orelse break :jtry_44);
                        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_44; }), "fillArc", .{ ((track +% fill) -% @as(i32, 8)), (middle -% @as(i32, 8)), 16, 16, 0, 360 })) orelse break :jtry_44);
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, (Inheritance.jx((item orelse { Inheritance.raiseNull(); break :jtry_44; }).label()) orelse break :jtry_44), ((left +% w) -% @as(i32, 51)), middle)) orelse break :jtry_44);
                    } else if (((item orelse { Inheritance.raiseNull(); break :jtry_44; }).kind == GDSettingsDialog.TOGGLE)) {
                        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, ((left +% w) -% @as(i32, 108)), (top_ +% @as(i32, 14)), 90, (h -% @as(i32, 28)), (if (((item orelse { Inheritance.raiseNull(); break :jtry_44; }).value >= @as(f64, 0.5))) @as(i32, 0x267958) else @as(i32, 0x536079)))) orelse break :jtry_44);
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, (Inheritance.jx((item orelse { Inheritance.raiseNull(); break :jtry_44; }).label()) orelse break :jtry_44), ((left +% w) -% @as(i32, 63)), middle)) orelse break :jtry_44);
                    } else {
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.plus(String.plus(String.literal("<  "), (Inheritance.jx((item orelse { Inheritance.raiseNull(); break :jtry_44; }).label()) orelse break :jtry_44)), String.literal("  >")), (left +% @divTrunc((@as(i32, 3) *% w), @as(i32, 4))), middle)) orelse break :jtry_44);
                    }
                }
                }
            }
            }
            }
            const jsaved_44 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ original })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_44);
            if (Inheritance.thrown()) return;
        }
    }
    pub const Values = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Values";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        settings: ?*HashMap = null,
        active: ?*String = null,
        client: ?*AbeClientInformationInterface = null,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.settings, (Inheritance.jx(HashMap.create()) orelse return));
            JavaRc.store(&this.active, String.literal(""));
            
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
        

        pub fn bind(self: *Self1, client: ?*AbeClientInformationInterface) void {
            JavaRc.store(&self.client, client);
        }
        

        pub fn clear(self: *Self1) void {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            JavaRc.store(&self.active, String.literal(""));
        }
        

        // throws Exception
        pub fn register(self: *Self1, state: ?*GDInstructionState, dialog: ?*GDSettingsDialog, item: ?*Item) ?*Item {
            const JReturn_3 = ?*Item;
            JavaRc.store(&self.active, Inheritance.upcast(@TypeOf(self.active), (dialog orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).storage));
            const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(JavaRc.rd(self.active), String.literal("/")), JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).id)));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "containsKey", .{ key })) orelse return Inheritance.none(JReturn_3))) {
                return Inheritance.upcast(?*Item, Inheritance.cast(?*Item, Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "get", .{ key })));
            }
            if (((dialog orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).save and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_3)))) {
                const record: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).load(JavaRc.rd(self.active), JavaRc.rd(self.client), true)) orelse return Inheritance.none(JReturn_3)));
                if ((Inheritance.jx((record orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).has(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).id))) orelse return Inheritance.none(JReturn_3))) {
                    const entry: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((record orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).get(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).id))) orelse return Inheritance.none(JReturn_3)));
                    const number_: ?Object = Inheritance.upcast(?Object, (if (Object.instanceOf(Object.of(entry), JSONObject)) Inheritance.toObject((Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*JSONObject, entry)) orelse return Inheritance.none(JReturn_3))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).get(String.literal("value"))) orelse return Inheritance.none(JReturn_3))) else Inheritance.toObject(entry)));
                    _ = (Inheritance.jx(jcall_N67055: { const jcall_N67055_jo = item; const jcall_N67055_ja = .{ (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of(number_))) orelse return Inheritance.none(JReturn_3)), 10)) orelse return Inheritance.none(JReturn_3)) }; break :jcall_N67055 (jcall_N67055_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).assign(jcall_N67055_ja[0]); }) orelse return Inheritance.none(JReturn_3));
                }
            }
            _ = Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "put", .{ key, item })) orelse return Inheritance.none(JReturn_3)));
            return Inheritance.upcast(?*Item, item);
        }
        

        // throws Exception
        pub fn write(self: *Self1, state: ?*GDInstructionState, dialog: ?*GDSettingsDialog, item: ?*Item) void {
            JavaRc.store(&self.active, Inheritance.upcast(@TypeOf(self.active), (dialog orelse { Inheritance.raiseNull(); return; }).storage));
            if (((dialog orelse { Inheritance.raiseNull(); return; }).save and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
                _ = (Inheritance.jx(jcall_N67444: { const jcall_N67444_jo = state; const jcall_N67444_ja = .{ JavaRc.rd(self.active), (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).load(JavaRc.rd(self.active), JavaRc.rd(self.client), false)) orelse return), JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).id), Inheritance.box(@as(f64, JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).value))), JavaRc.rd(self.client) }; break :jcall_N67444 Inheritance.call((jcall_N67444_jo orelse { Inheritance.raiseNull(); return; }), "storeValue", jcall_N67444_ja); }) orelse return);
            }
        }
        

        pub fn number(self: *Self1, id: ?*String) f64 {
            const JReturn_5 = f64;
            const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(JavaRc.rd(self.active), String.literal("/")), id));
            return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "containsKey", .{ key })) orelse return Inheritance.none(JReturn_5))) (Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "get", .{ key })) orelse return Inheritance.none(JReturn_5))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).value else @as(f64, @floatFromInt(@as(i32, 0))));
        }
        

        pub fn label(self: *Self1, id: ?*String) ?*String {
            const JReturn_6 = ?*String;
            const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(JavaRc.rd(self.active), String.literal("/")), id));
            return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "containsKey", .{ key })) orelse return Inheritance.none(JReturn_6))) (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ key })) orelse return Inheritance.none(JReturn_6))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "label", .{  })) orelse return Inheritance.none(JReturn_6)) else String.literal("")));
        }
    };
    pub const Item = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Item";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        kind: i32 = 0,
        id: ?*String = null,
        low: f64 = 0.0,
        high: f64 = 0.0,
        step: f64 = 0.0,
        initial: f64 = 0.0,
        choices: []?*String = &.{},
        suffix: ?*String = null,
        value: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create8(kind: i32, id: ?*String, low: f64, high: f64, step: f64, initial: f64, choices: []?*String, suffix: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit8(kind, id, low, high, step, initial, choices, suffix);
            return this;
        }

        pub fn jinit8(this: *Self1, kind: i32, id: ?*String, low: f64, high: f64, step: f64, initial: f64, choices: []?*String, suffix: ?*String) void {
            _ = &this;
            this.initFields();
            this.kind = kind;
            JavaRc.store(&this.id, id);
            this.low = low;
            this.high = Inheritance.larger(f64, low, high);
            this.step = (if ((step > @as(f64, @floatFromInt(@as(i32, 0))))) step else @as(f64, @floatFromInt(@as(i32, 1))));
            this.initial = initial;
            JavaRc.store(&this.choices, choices);
            JavaRc.store(&this.suffix, suffix);
            _ = Inheritance.call(this, "assign", .{ initial });
        }
        

        pub fn assign(self: *Self1, requested: f64) void {
            const snapped: f64 = (self.low + (@as(f64, @floatFromInt(@round((((requested - self.low)) / self.step)))) * self.step));
            self.value = Inheritance.larger(f64, self.low, Inheritance.smaller(f64, self.high, (@as(f64, @floatFromInt(@round((snapped * @as(f64, 1000000.0))))) / @as(f64, 1000000.0))));
        }
        

        pub fn label(self: *Self1) ?*String {
            const JReturn_9 = ?*String;
            if ((self.kind == Inheritance.Declaring(GDSettingsDialog, "TOGGLE").TOGGLE)) {
                return Inheritance.upcast(?*String, (if ((self.value >= @as(f64, 0.5))) String.literal("On") else String.literal("Off")));
            }
            if (((self.kind == Inheritance.Declaring(GDSettingsDialog, "CHOICE").CHOICE) and ((Inheritance.arrayLength(self.choices) orelse return Inheritance.none(JReturn_9)) > @as(i32, 0)))) {
                return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd((Inheritance.at(self.choices, Inheritance.toInteger(i32, self.value)) orelse return Inheritance.none(JReturn_9)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "trim", .{  }));
            }
            return Inheritance.upcast(?*String, String.plus(((if ((self.value == @as(f64, @floatFromInt(Inheritance.toInteger(i64, self.value))))) (Inheritance.jx(String.valueOf(Inheritance.toInteger(i64, self.value))) orelse return Inheritance.none(JReturn_9)) else (Inheritance.jx(String.valueOf(self.value)) orelse return Inheritance.none(JReturn_9)))), JavaRc.rd(self.suffix)));
        }
    };
    pub const Row = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Row";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        item: ?*Item = null,
        caption: ?*String = null,
        category: ?*String = null,
        description: ?*String = null,

    fn initFields(this: *Self1) void {
            
            
            
            JavaRc.store(&this.description, String.literal(""));
    }
        

        pub fn create3(item: ?*Item, caption: ?*String, category: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(item, caption, category);
            return this;
        }

        pub fn jinit3(this: *Self1, item: ?*Item, caption: ?*String, category: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.item, item);
            JavaRc.store(&this.caption, caption);
            JavaRc.store(&this.category, category);
        }
    };
};

