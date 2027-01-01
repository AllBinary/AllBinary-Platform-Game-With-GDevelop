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
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
pub const GDShopDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDShopDialog";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    items: ?*ArrayList = null,
    groups: ?*ArrayList = null,
    byId: ?*HashMap = null,
    equipped_Field: ?*HashMap = null,
    balances: ?*HashMap = null,
    icons: ?*HashMap = null,
    bounds: []i32 = &.{},
    title: ?*String = null,
    counter: bool = false,
    autoEquip: bool = false,
    page: i32 = 0,
    offset: i32 = 0,
    amount_Field: i32 = 0,
    last: i64 = 0,
    closed_Field: i64 = 0,
    bought_Field: ?*String = null,
    failure_Field: ?*String = null,
    pub var EMPTY: ?*GDShopDialog = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDShopDialog.create4(String.literal(""), false, false, array_N65821: { const array_N65821_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65821_array, 0); break :array_N65821 array_N65821_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDShopDialog");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDShopDialog");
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
        JavaRc.store(&this.items, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.groups, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.byId, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.equipped_Field, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.balances, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.icons, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        
        
        
        
        
        this.last = @as(i64, -1);
        this.closed_Field = @as(i64, -1);
        JavaRc.store(&this.bought_Field, String.literal(""));
        JavaRc.store(&this.failure_Field, String.literal(""));
    }
    

    pub fn create4(title: ?*String, counter: bool, autoEquip: bool, bounds: []i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(title, counter, autoEquip, bounds);
        return this;
    }

    pub fn jinit4(this: *Self, title: ?*String, counter: bool, autoEquip: bool, bounds: []i32) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.title, title);
        this.counter = counter;
        this.autoEquip = autoEquip;
        JavaRc.store(&this.bounds, bounds);
    }
    

    pub fn icon(self: *Self, key: ?*String, texture: []?*GDWorldImage) void {
        _ = Inheritance.cast([]?*GDWorldImage, Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "put", .{ key, texture }));
    }
    

    pub fn money(self: *Self, currency: ?*String) i32 {
        const JReturn_6 = i32;
        return (Inheritance.unboxed(i32, Inheritance.call((JavaRc.rd(self.balances) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "getOrDefault", .{ currency, Inheritance.box(@as(i32, 0)) })) orelse return Inheritance.none(JReturn_6));
    }
    

    pub fn amount(self: *Self) i32 {
        return self.amount_Field;
    }
    

    pub fn count(self: *Self) i32 {
        const JReturn_8 = i32;
        return Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "size", .{  });
    }
    

    pub fn level(self: *Self, id: ?*String) i32 {
        const JReturn_9 = i32;
        return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_9))) (Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", .{ id })) orelse return Inheritance.none(JReturn_9))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).level_Field else @as(i32, 0));
    }
    

    pub fn image(self: *Self, id: ?*String) ?*String {
        const JReturn_10 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_10))) JavaRc.rd((Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "get", .{ id })) orelse return Inheritance.none(JReturn_10))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).icon_Field) else String.literal("")));
    }
    

    pub fn equipped(self: *Self, group: ?*String) ?*String {
        const JReturn_11 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((JavaRc.rd(self.equipped_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "getOrDefault", .{ group, String.literal("") })));
    }
    

    pub fn failure(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.failure_Field));
    }
    

    pub fn bought(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.bought_Field));
    }
    

    pub fn closed(self: *Self, frame: i64) bool {
        return (self.closed_Field == frame);
    }
    

    pub fn known(self: *Self, id: ?*String) bool {
        const JReturn_15 = bool;
        return Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "containsKey", .{ id });
    }
    

    pub fn item(self: *Self, id: ?*String) ?*Item {
        const JReturn_16 = ?*Item;
        return Inheritance.upcast(?*Item, Inheritance.cast(?*Item, Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "get", .{ id })));
    }
    

    pub fn money2(self: *Self, currency: ?*String, total: i32) void {
        _ = jcall_N69140: { const jcall_N69140_jo = JavaRc.rd(self.balances); const jcall_N69140_ja = .{ currency, Inheritance.box(@as(i32, @max(0, total))) }; break :jcall_N69140 Inheritance.call((jcall_N69140_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N69140_ja); };
    }
    

    pub fn amount1(self: *Self, total: i32) void {
        self.amount_Field = Inheritance.larger(i32, @as(i32, 0), total);
    }
    

    pub fn reset(self: *Self, layer: ?*GDGameLayer) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.equipped_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.balances) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.amount_Field = 0;
        self.closed_Field = @as(i64, -1);
        self.last = @as(i64, -1);
        JavaRc.store(&self.bought_Field, String.literal(""));
        JavaRc.store(&self.failure_Field, String.literal(""));
        _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ self.counter });
    }
    

    pub fn add(self: *Self, id: ?*String, title: ?*String, description: ?*String, price: i32, icon_: ?*String, category: ?*String) void {
        if (((Inheritance.jx(Inheritance.call((id orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ id })) orelse return))) {
            return;
        }
        const item_: ?*Item = (Inheritance.jx(Item.create6(id, title, description, price, icon_, category)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return; }), "add", .{ item_ })) orelse return);
        _ = Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.byId) orelse { Inheritance.raiseNull(); return; }), "put", .{ id, item_ })) orelse return));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "contains", .{ category })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "add", .{ category })) orelse return);
        }
    }
    

    pub fn equip(self: *Self, item_: ?*Item) void {
        if (((item_ orelse { Inheritance.raiseNull(); return; }).equip_Field and ((item_ orelse { Inheritance.raiseNull(); return; }).level_Field > @as(i32, 0)))) {
            _ = Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.equipped_Field) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).category), JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).id) })) orelse return));
        }
    }
    

    // throws Exception
    pub fn save(self: *Self) ?*String {
        const JReturn_22 = ?*String;
        const data: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_22));
        for ((Inheritance.jx(Inheritance.forEachItems(?*Item, JavaRc.rd(self.items))) orelse return Inheritance.none(JReturn_22))) |item_| {
            const jrcl_N70648 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70648);
            _ = JavaRc.rd(item_);
            if (((item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).level_Field <= @as(i32, 0))) {
                continue;
            }
            const state: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_22));
            _ = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "put", .{ String.literal("level"), (item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).level_Field })) orelse return Inheritance.none(JReturn_22));
            _ = (Inheritance.jx(jcall_N70820: { const jcall_N70820_jo = state; const jcall_N70820_ja = .{ String.literal("equipped"), (Inheritance.jx(Inheritance.call((JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).id) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "equals", .{ (Inheritance.jx(Inheritance.call(self, "equipped", .{ JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).category) })) orelse return Inheritance.none(JReturn_22)) })) orelse return Inheritance.none(JReturn_22)) }; break :jcall_N70820 Inheritance.call((jcall_N70820_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "put", jcall_N70820_ja); }) orelse return Inheritance.none(JReturn_22));
            _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "put", .{ JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).id), state })) orelse return Inheritance.none(JReturn_22));
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(data)));
    }
    

    // throws Exception
    pub fn load(self: *Self, saved: ?*String) void {
        if ((Inheritance.jx(Inheritance.call((saved orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        const data: ?*JSONObject = (Inheritance.jx(Inheritance.callStatic(JSONObject, "create1", .{ saved })) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*Item, JavaRc.rd(self.items))) orelse return)) |item_| {
            const jrcl_N71209 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71209);
            _ = JavaRc.rd(item_);
            if (!(Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).id))) orelse return)) {
                continue;
            }
            const fields: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).id))) orelse return));
            _ = value_N71380: { const value_N71380_jo = item_; const value_N71380_jv = Inheritance.larger(i32, @as(i32, 0), (Inheritance.jx((fields orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("level"))) orelse return)); Inheritance.fieldPointer((value_N71380_jo orelse { Inheritance.raiseNull(); return; }), "level").* = value_N71380_jv; break :value_N71380 {}; };
            if ((Inheritance.jx((fields orelse { Inheritance.raiseNull(); return; }).getBoolean(String.literal("equipped"))) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(self, "equip", .{ item_ })) orelse return);
            }
        }
    }
    

    pub fn open(self: *Self, layer: ?*GDGameLayer, frame: i64) void {
        self.page = 0;
        self.offset = 0;
        JavaRc.store(&self.bought_Field, String.literal(""));
        JavaRc.store(&self.failure_Field, String.literal(""));
        self.last = frame;
        self.closed_Field = @as(i64, -1);
        _ = Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ true });
    }
    

    pub fn spendTokens(self: *Self, item_: ?*Item) void {
        if ((item_ orelse { Inheritance.raiseNull(); return; }).locked) {
            JavaRc.store(&self.failure_Field, String.literal("Locked"));
            return;
        }
        if ((Inheritance.jx((item_ orelse { Inheritance.raiseNull(); return; }).maxed()) orelse return)) {
            if ((item_ orelse { Inheritance.raiseNull(); return; }).equip_Field) {
                _ = (Inheritance.jx(Inheritance.call(self, "equip", .{ item_ })) orelse return);
            } else {
                JavaRc.store(&self.failure_Field, String.literal("MaxLevel"));
            }
            return;
        }
        const funds: i32 = (Inheritance.jx(self.money(JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).currency))) orelse return);
        const price: i32 = (Inheritance.jx((item_ orelse { Inheritance.raiseNull(); return; }).price()) orelse return);
        if ((funds < price)) {
            JavaRc.store(&self.failure_Field, String.literal("NotEnoughMoney"));
            return;
        }
        _ = (Inheritance.jx(self.money2(JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).currency), (funds -% price))) orelse return);
        (item_ orelse { Inheritance.raiseNull(); return; }).level_Field +%= 1;
        if (self.autoEquip) {
            _ = (Inheritance.jx(Inheritance.call(self, "equip", .{ item_ })) orelse return);
        }
        JavaRc.store(&self.bought_Field, Inheritance.upcast(@TypeOf(self.bought_Field), (item_ orelse { Inheritance.raiseNull(); return; }).id));
    }
    

    pub fn current(self: *Self, item_: ?*Item) bool {
        const JReturn_28 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_28)) or (Inheritance.jx(Inheritance.call((Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "get", .{ self.page })) orelse return Inheritance.none(JReturn_28))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "equals", .{ JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).category) })) orelse return Inheritance.none(JReturn_28)));
    }
    

    pub fn columns(self: *Self) i32 {
        const JReturn_29 = i32;
        return Inheritance.larger(i32, @as(i32, 1), (Inheritance.at(self.bounds, 2) orelse return Inheritance.none(JReturn_29)).*);
    }
    

    pub fn rowHeight(self: *Self) i32 {
        const JReturn_30 = i32;
        return (if (((Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_30)) > @as(i32, 1))) Inheritance.smaller(i32, (Inheritance.at(self.bounds, 8) orelse return Inheritance.none(JReturn_30)).*, @divTrunc((((Inheritance.at(self.bounds, 20) orelse return Inheritance.none(JReturn_30)).* -% (Inheritance.at(self.bounds, 3) orelse return Inheritance.none(JReturn_30)).*)), @as(i32, 2))) else (Inheritance.at(self.bounds, 8) orelse return Inheritance.none(JReturn_30)).*);
    }
    

    pub fn capacity(self: *Self) i32 {
        const JReturn_31 = i32;
        return ((Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_31)) *% Inheritance.larger(i32, @as(i32, 1), (Inheritance.quotient(i32, (((Inheritance.at(self.bounds, 20) orelse return Inheritance.none(JReturn_31)).* +% (Inheritance.at(self.bounds, 3) orelse return Inheritance.none(JReturn_31)).*)), (((Inheritance.jx(self.rowHeight()) orelse return Inheritance.none(JReturn_31)) +% (Inheritance.at(self.bounds, 3) orelse return Inheritance.none(JReturn_31)).*))) orelse return Inheritance.none(JReturn_31))));
    }
    

    pub fn left(self: *Self, index: i32) i32 {
        const JReturn_32 = i32;
        return ((Inheritance.at(self.bounds, 5) orelse return Inheritance.none(JReturn_32)).* +% ((Inheritance.remainder(i32, index, (Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_32))) orelse return Inheritance.none(JReturn_32)) *% (((Inheritance.at(self.bounds, 7) orelse return Inheritance.none(JReturn_32)).* +% (Inheritance.at(self.bounds, 4) orelse return Inheritance.none(JReturn_32)).*))));
    }
    

    pub fn top(self: *Self, index: i32) i32 {
        const JReturn_33 = i32;
        return ((Inheritance.at(self.bounds, 6) orelse return Inheritance.none(JReturn_33)).* +% ((Inheritance.quotient(i32, index, (Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_33))) orelse return Inheritance.none(JReturn_33)) *% (((Inheritance.jx(self.rowHeight()) orelse return Inheritance.none(JReturn_33)) +% (Inheritance.at(self.bounds, 3) orelse return Inheritance.none(JReturn_33)).*))));
    }
    

    pub fn visibleCount(self: *Self) i32 {
        const JReturn_34 = i32;
        var size: i32 = 0;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Item, JavaRc.rd(self.items))) orelse return Inheritance.none(JReturn_34))) |item_| {
            const jrcl_N73832 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73832);
            _ = JavaRc.rd(item_);
            if ((Inheritance.jx(self.current(item_)) orelse return Inheritance.none(JReturn_34))) {
                size +%= 1;
            }
        }
        return size;
    }
    

    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        if ((self.counter or (self.last == (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return)))) {
            return;
        }
        self.last = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        JavaRc.store(&self.bought_Field, String.literal(""));
        JavaRc.store(&self.failure_Field, String.literal(""));
        if (!(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return)) {
            return;
        }
        const x: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).dialogCoordinate(layer, true)) orelse return);
        const y: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).dialogCoordinate(layer, false)) orelse return);
        if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Escape"))) orelse return) or (((((x >= (Inheritance.at(self.bounds, 13) orelse return).*) and (x < ((Inheritance.at(self.bounds, 13) orelse return).* +% (Inheritance.at(self.bounds, 15) orelse return).*))) and (y >= (Inheritance.at(self.bounds, 14) orelse return).*)) and (y < ((Inheritance.at(self.bounds, 14) orelse return).* +% (Inheritance.at(self.bounds, 16) orelse return).*)))))) {
            self.closed_Field = self.last;
            _ = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ false })) orelse return);
            return;
        }
        if ((((((Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) > @as(i32, 1)) and (x >= (Inheritance.at(self.bounds, 9) orelse return).*)) and (y >= (Inheritance.at(self.bounds, 10) orelse return).*)) and (y < ((Inheritance.at(self.bounds, 10) orelse return).* +% (Inheritance.at(self.bounds, 12) orelse return).*)))) {
            const tab: i32 = (Inheritance.quotient(i32, ((x -% (Inheritance.at(self.bounds, 9) orelse return).*)), (((Inheritance.at(self.bounds, 11) orelse return).* +% (Inheritance.at(self.bounds, 4) orelse return).*))) orelse return);
            if ((tab < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
                self.page = tab;
                self.offset = 0;
            }
            return;
        }
        const size: i32 = (Inheritance.jx(self.visibleCount()) orelse return);
        if ((size > (Inheritance.jx(self.capacity()) orelse return))) {
            const edge: bool = (((x >= ((Inheritance.at(self.bounds, 0) orelse return).* -% @as(i32, 66))) and (x < (Inheritance.at(self.bounds, 0) orelse return).*)) and (y >= (Inheritance.at(self.bounds, 6) orelse return).*));
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Up"))) orelse return) or ((edge and (y < @divTrunc((Inheritance.at(self.bounds, 1) orelse return).*, @as(i32, 2))))))) {
                self.offset = Inheritance.larger(i32, @as(i32, 0), (self.offset -% (Inheritance.jx(self.columns()) orelse return)));
                return;
            }
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Down"))) orelse return) or edge)) {
                if (((self.offset +% (Inheritance.jx(self.capacity()) orelse return)) < size)) {
                    self.offset = (self.offset +% (Inheritance.jx(self.columns()) orelse return));
                }
                return;
            }
        }
        if (((x < @as(i32, 0)) or (y < @as(i32, 0)))) {
            return;
        }
        var available: i32 = 0;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Item, JavaRc.rd(self.items))) orelse return)) |item_| {
            const jrcl_N76145 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76145);
            _ = JavaRc.rd(item_);
            if (!(Inheritance.jx(self.current(item_)) orelse return)) {
                continue;
            }
            const index: i32 = (value_N76237: { const value_N76237_value = available; available +%= 1; break :value_N76237 value_N76237_value; } -% self.offset);
            if ((index < @as(i32, 0))) {
                continue;
            }
            if ((index >= (Inheritance.jx(self.capacity()) orelse return))) {
                break;
            }
            const left_: i32 = (Inheritance.jx(self.left(index)) orelse return);
            const top_: i32 = (Inheritance.jx(self.top(index)) orelse return);
            if (((((x >= left_) and (x < (left_ +% (Inheritance.at(self.bounds, 7) orelse return).*))) and (y >= top_)) and (y < (top_ +% (Inheritance.jx(self.rowHeight()) orelse return))))) {
                _ = (Inheritance.jx(self.spendTokens(item_)) orelse return);
                return;
            }
        }
    }
    

    pub fn glyph(self: *Self, g: ?*Graphics, key: ?*String, x: i32, y: i32, size: i32) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ key })) orelse return)) {
            _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(Inheritance.cast([]?*GDWorldImage, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return)), 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).draw(g, x, y, 0, size, size)) orelse return);
        }
    }
    

    pub fn paintRow(self: *Self, g: ?*Graphics, item_: ?*Item, left_: i32, top_: i32) void {
        const w: i32 = (Inheritance.at(self.bounds, 7) orelse return).*;
        const h: i32 = (Inheritance.jx(self.rowHeight()) orelse return);
        _ = (Inheritance.jx(GDSettingsDialog.box(g, left_, top_, w, h, (if ((item_ orelse { Inheritance.raiseNull(); return; }).locked) @as(i32, 0x503b54) else @as(i32, 0x283f5e)))) orelse return);
        const state: ?*String = Inheritance.upcast(?*String, (if ((item_ orelse { Inheritance.raiseNull(); return; }).locked) JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).lockReason) else (if ((Inheritance.jx((item_ orelse { Inheritance.raiseNull(); return; }).maxed()) orelse return)) ((if ((Inheritance.jx(Inheritance.call((JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).id) orelse { Inheritance.raiseNull(); return; }), "equals", .{ (Inheritance.jx(Inheritance.call(self, "equipped", .{ JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).category) })) orelse return) })) orelse return)) String.literal("Equipped") else (if ((item_ orelse { Inheritance.raiseNull(); return; }).equip_Field) String.literal("Equip") else String.literal("Owned")))) else String.plus(String.plus((Inheritance.jx((item_ orelse { Inheritance.raiseNull(); return; }).price()) orelse return), String.literal(" ")), JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).currency)))));
        if (((Inheritance.jx(self.columns()) orelse return) == @as(i32, 1))) {
            _ = (Inheritance.jx(self.glyph(g, JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).icon_Field), (left_ +% @as(i32, 14)), (top_ +% @divTrunc(((h -% @as(i32, 54))), @as(i32, 2))), 54)) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.text(g, String.plus(JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).title), ((if (((item_ orelse { Inheritance.raiseNull(); return; }).max > @as(i32, 1))) String.plus(String.plus(String.plus(String.literal("   "), (item_ orelse { Inheritance.raiseNull(); return; }).level_Field), String.literal("/")), (item_ orelse { Inheritance.raiseNull(); return; }).max) else String.literal("")))), (left_ +% @as(i32, 86)), (top_ +% @divTrunc(h, @as(i32, 3))), 0xffffff)) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.text(g, JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).description), (left_ +% @as(i32, 86)), (top_ +% @divTrunc((@as(i32, 2) *% h), @as(i32, 3))), 0x99c4ef)) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.box(g, ((left_ +% w) -% @as(i32, 177)), (top_ +% @as(i32, 16)), 158, (h -% @as(i32, 32)), (if ((item_ orelse { Inheritance.raiseNull(); return; }).locked) @as(i32, 0x7e4863) else @as(i32, 0x1b7260)))) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, state, ((left_ +% w) -% @as(i32, 98)), (top_ +% @divTrunc(h, @as(i32, 2))))) orelse return);
        } else {
            const center: i32 = (left_ +% @divTrunc(w, @as(i32, 2)));
            _ = (Inheritance.jx(self.glyph(g, JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).icon_Field), (center -% @as(i32, 40)), (top_ +% @as(i32, 22)), 80)) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, JavaRc.rd((item_ orelse { Inheritance.raiseNull(); return; }).title), center, (top_ +% @as(i32, 122)))) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.box(g, (left_ +% @as(i32, 8)), ((top_ +% h) -% @as(i32, 63)), (w -% @as(i32, 16)), 50, 0x1b7260)) orelse return);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, state, center, ((top_ +% h) -% @as(i32, 38)))) orelse return);
        }
    }
    

    pub fn paintNotice(g: ?*Graphics, x: i32, y: i32, message: ?*String) void {
        if (Self.jclinit()) return Inheritance.none(void);
        const font: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        { // try
            {
            jtry_41: {
            _ = (Inheritance.jx(jcall_N79501: { const jcall_N79501_jo = g; const jcall_N79501_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 26 })) orelse break :jtry_41) }; break :jcall_N79501 Inheritance.call((jcall_N79501_jo orelse { Inheritance.raiseNull(); break :jtry_41; }), "setFont", jcall_N79501_ja); }) orelse break :jtry_41);
            const w: i32 = ((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); break :jtry_41; }), "getFont", .{  })) orelse break :jtry_41) orelse { Inheritance.raiseNull(); break :jtry_41; }), "stringWidth", .{ message })) orelse break :jtry_41) +% @as(i32, 22));
            _ = (Inheritance.jx(GDSettingsDialog.box(g, (x -% @divTrunc(w, @as(i32, 2))), (y -% @as(i32, 20)), w, 40, 0x18354e)) orelse break :jtry_41);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, message, x, y)) orelse break :jtry_41);
            }
            }
            const jsaved_41 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setFont", .{ font })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_41);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn paint(self: *Self, g: ?*Graphics, x: i32, y: i32) void {
        @setEvalBranchQuota(5032);
        const original: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        const width: i32 = (Inheritance.at(self.bounds, 0) orelse return).*;
        const height: i32 = (Inheritance.at(self.bounds, 1) orelse return).*;
        { // try
            var jgo_43: u8 = 0;
            jfin_43: {
            jtry_43: {
            _ = (Inheritance.jx(jcall_N80347: { const jcall_N80347_jo = g; const jcall_N80347_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 22 })) orelse break :jtry_43) }; break :jcall_N80347 Inheritance.call((jcall_N80347_jo orelse { Inheritance.raiseNull(); break :jtry_43; }), "setFont", jcall_N80347_ja); }) orelse break :jtry_43);
            if (self.counter) {
                _ = (Inheritance.jx(GDSettingsDialog.box(g, (x +% @as(i32, 5)), (y +% @as(i32, 5)), (width -% @as(i32, 10)), (height -% @as(i32, 10)), 0x162944)) orelse break :jtry_43);
                _ = (Inheritance.jx(self.glyph(g, JavaRc.rd(self.title), (x +% @as(i32, 13)), (y +% @as(i32, 7)), 32)) orelse break :jtry_43);
                _ = (Inheritance.jx(GDSettingsDialog.text(g, (Inheritance.jx(String.valueOf(self.amount_Field)) orelse break :jtry_43), (x +% @as(i32, 51)), (y +% @divTrunc(height, @as(i32, 2))), 0xffffff)) orelse break :jtry_43);
                { jgo_43 = 1; break :jfin_43; }
            }
            _ = (Inheritance.jx(GDSettingsDialog.box(g, (x +% @as(i32, 15)), (y +% @as(i32, 15)), (width -% @as(i32, 30)), (height -% @as(i32, 30)), 0x18263a)) orelse break :jtry_43);
            _ = (Inheritance.jx(jcall_N81001: { const jcall_N81001_jo = g; const jcall_N81001_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 30 })) orelse break :jtry_43) }; break :jcall_N81001 Inheritance.call((jcall_N81001_jo orelse { Inheritance.raiseNull(); break :jtry_43; }), "setFont", jcall_N81001_ja); }) orelse break :jtry_43);
            _ = (Inheritance.jx(GDSettingsDialog.text(g, JavaRc.rd(self.title), (x +% (Inheritance.at(self.bounds, 5) orelse break :jtry_43).*), (y +% @as(i32, 64)), 0xffffff)) orelse break :jtry_43);
            _ = (Inheritance.jx(jcall_N81226: { const jcall_N81226_jo = g; const jcall_N81226_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 22 })) orelse break :jtry_43) }; break :jcall_N81226 Inheritance.call((jcall_N81226_jo orelse { Inheritance.raiseNull(); break :jtry_43; }), "setFont", jcall_N81226_ja); }) orelse break :jtry_43);
            _ = (Inheritance.jx(GDSettingsDialog.text(g, String.plus(String.plus(String.plus(String.literal("Coins "), (Inheritance.jx(self.money(String.literal("Coins"))) orelse break :jtry_43)), String.literal("     Gems ")), (Inheritance.jx(self.money(String.literal("Gems"))) orelse break :jtry_43)), (x +% @divTrunc(width, @as(i32, 2))), (y +% @as(i32, 64)), 0xfadb77)) orelse break :jtry_43);
            _ = (Inheritance.jx(GDSettingsDialog.box(g, (x +% (Inheritance.at(self.bounds, 13) orelse break :jtry_43).*), (y +% (Inheritance.at(self.bounds, 14) orelse break :jtry_43).*), (Inheritance.at(self.bounds, 15) orelse break :jtry_43).*, (Inheritance.at(self.bounds, 16) orelse break :jtry_43).*, 0x9b4564)) orelse break :jtry_43);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, String.literal("X"), ((x +% (Inheritance.at(self.bounds, 13) orelse break :jtry_43).*) +% @divTrunc((Inheritance.at(self.bounds, 15) orelse break :jtry_43).*, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, 14) orelse break :jtry_43).*) +% @divTrunc((Inheritance.at(self.bounds, 16) orelse break :jtry_43).*, @as(i32, 2))))) orelse break :jtry_43);
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); break :jtry_43; }), "size", .{  })) orelse break :jtry_43) > @as(i32, 1))) {
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); break :jtry_43; }), "size", .{  })) orelse break :jtry_43))) : (i +%= 1) {
                    const jrcl_N81993 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81993);
                    const tab: i32 = ((x +% (Inheritance.at(self.bounds, 9) orelse break :jtry_43).*) +% (i *% (((Inheritance.at(self.bounds, 11) orelse break :jtry_43).* +% (Inheritance.at(self.bounds, 4) orelse break :jtry_43).*))));
                    _ = (Inheritance.jx(GDSettingsDialog.box(g, tab, (y +% (Inheritance.at(self.bounds, 10) orelse break :jtry_43).*), (Inheritance.at(self.bounds, 11) orelse break :jtry_43).*, (Inheritance.at(self.bounds, 12) orelse break :jtry_43).*, (if ((self.page == i)) @as(i32, 0x3574aa) else @as(i32, 0x324763)))) orelse break :jtry_43);
                    _ = (Inheritance.jx(GDSettingsDialog.center(g, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); break :jtry_43; }), "get", .{ i })) orelse break :jtry_43)), (tab +% @divTrunc((Inheritance.at(self.bounds, 11) orelse break :jtry_43).*, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, 10) orelse break :jtry_43).*) +% @divTrunc((Inheritance.at(self.bounds, 12) orelse break :jtry_43).*, @as(i32, 2))))) orelse break :jtry_43);
                    }
                }
            }
            var available: i32 = 0;
            for ((Inheritance.jx(Inheritance.forEachItems(?*Item, JavaRc.rd(self.items))) orelse break :jtry_43)) |item_| {
                const jrcl_N82736 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82736);
                _ = JavaRc.rd(item_);
                if (!(Inheritance.jx(self.current(item_)) orelse break :jtry_43)) {
                    continue;
                }
                const index: i32 = (value_N82828: { const value_N82828_value = available; available +%= 1; break :value_N82828 value_N82828_value; } -% self.offset);
                if ((index < @as(i32, 0))) {
                    continue;
                }
                if ((index >= (Inheritance.jx(self.capacity()) orelse break :jtry_43))) {
                    break;
                }
                _ = (Inheritance.jx(self.paintRow(g, item_, (x +% (Inheritance.jx(self.left(index)) orelse break :jtry_43)), (y +% (Inheritance.jx(self.top(index)) orelse break :jtry_43)))) orelse break :jtry_43);
            }
            const count_: i32 = (Inheritance.jx(self.visibleCount()) orelse break :jtry_43);
            if ((count_ > (Inheritance.jx(self.capacity()) orelse break :jtry_43))) {
                const edge: i32 = ((x +% width) -% @as(i32, 61));
                _ = (Inheritance.jx(GDSettingsDialog.box(g, edge, (y +% (Inheritance.at(self.bounds, 6) orelse break :jtry_43).*), 39, 50, 0x316eaf)) orelse break :jtry_43);
                _ = (Inheritance.jx(GDSettingsDialog.center(g, String.literal("^"), (edge +% @as(i32, 20)), ((y +% (Inheritance.at(self.bounds, 6) orelse break :jtry_43).*) +% @as(i32, 25)))) orelse break :jtry_43);
                _ = (Inheritance.jx(GDSettingsDialog.box(g, edge, ((y +% height) -% @as(i32, 89)), 39, 50, 0x316eaf)) orelse break :jtry_43);
                _ = (Inheritance.jx(GDSettingsDialog.center(g, String.literal("v"), (edge +% @as(i32, 20)), ((y +% height) -% @as(i32, 64)))) orelse break :jtry_43);
                _ = (Inheritance.jx(GDSettingsDialog.text(g, String.plus(String.plus(String.plus(String.plus(((self.offset +% @as(i32, 1))), String.literal(" - ")), Inheritance.smaller(i32, count_, (self.offset +% (Inheritance.jx(self.capacity()) orelse break :jtry_43)))), String.literal(" / ")), count_), (x +% (Inheritance.at(self.bounds, 5) orelse break :jtry_43).*), (y +% @as(i32, 139)), 0xb5deff)) orelse break :jtry_43);
            }
            }
            }
            const jsaved_43 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setFont", .{ original })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_43);
            if (Inheritance.thrown()) return;
            if (jgo_43 == 1) { return; }
        }
    }
    pub const Item = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Item";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        id: ?*String = null,
        title: ?*String = null,
        description: ?*String = null,
        icon_Field: ?*String = null,
        category: ?*String = null,
        base: i32 = 0,
        currency: ?*String = null,
        lockReason: ?*String = null,
        multiplier: f64 = 0.0,
        level_Field: i32 = 0,
        max: i32 = 0,
        equip_Field: bool = false,
        locked: bool = false,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            JavaRc.store(&this.currency, String.literal("Coins"));
            JavaRc.store(&this.lockReason, String.literal(""));
            this.multiplier = @as(f64, @floatFromInt(@as(i32, 1)));
            
            this.max = 1;
            
            
    }
        

        pub fn create6(id: ?*String, title: ?*String, description: ?*String, price_: i32, icon_: ?*String, category: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit6(id, title, description, price_, icon_, category);
            return this;
        }

        pub fn jinit6(this: *Self1, id: ?*String, title: ?*String, description: ?*String, price_: i32, icon_: ?*String, category: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.id, id);
            JavaRc.store(&this.title, title);
            JavaRc.store(&this.description, description);
            this.base = Inheritance.larger(i32, @as(i32, 0), price_);
            JavaRc.store(&this.icon_Field, icon_);
            JavaRc.store(&this.category, category);
        }
        

        pub fn price(self: *Self1) i32 {
            return Inheritance.number(i32, Inheritance.smaller(i64, @as(i64, @as(i32, std.math.maxInt(i32))), Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.base)) * std.math.pow(f64, self.multiplier, @as(f64, @floatFromInt(self.level_Field)))))));
        }
        

        pub fn maxed(self: *Self1) bool {
            return ((self.max > @as(i32, 0)) and (self.level_Field >= self.max));
        }
    };
};

