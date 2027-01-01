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
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDGlobals = @import("org/allbinary/game/canvas/GDGlobals.zig").GDGlobals;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDInstructionVariables = @import("org/allbinary/game/canvas/GDInstructionVariables.zig").GDInstructionVariables;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;

// Local save slots for primitive scene variables and sprite placements. 
pub const GDSceneSave = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDSceneSave";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    settings: ?*HashMap = null,
    saveFrame: i64 = 0,
    loadFrame: i64 = 0,
    lastSave: i64 = 0,
    lastLoad: i64 = 0,
    saved: bool = false,
    loaded: bool = false,
    pub const DEFAULT: ?*String = String.literal("default");

    fn initFields(this: *Self) void {
        JavaRc.store(&this.settings, (Inheritance.jx(HashMap.create()) orelse return));
        this.saveFrame = @as(i64, -1);
        this.loadFrame = @as(i64, -1);
        this.lastSave = @as(i64, -1);
        this.lastLoad = @as(i64, -1);
        
        
    }

    pub fn create() *Self {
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
    

    pub fn clear(self: *Self) void {
        self.saveFrame = @as(i64, -1);
        self.loadFrame = @as(i64, -1);
        self.lastSave = @as(i64, -1);
        self.lastLoad = @as(i64, -1);
        _ = Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn configure(self: *Self, name: ?*String, standard: bool, profiles: ?*String) void {
        _ = Inheritance.cast(?*Profiles, jcall_N67804: { const jcall_N67804_jo = JavaRc.rd(self.settings); const jcall_N67804_ja = .{ name, (Inheritance.jx(Profiles.create2(standard, profiles)) orelse return) }; break :jcall_N67804 Inheritance.call((jcall_N67804_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N67804_ja); });
    }
    

    pub fn completed(self: *Self, save: bool, success: bool, frame: i64) bool {
        return (if (save) ((self.saveFrame == frame) and (self.saved == success)) else ((self.loadFrame == frame) and (self.loaded == success)));
    }
    

    pub fn elapsed(self: *Self, save: bool, now: i64) f64 {
        const then: i64 = (if (save) self.lastSave else self.lastLoad);
        return (if ((then < @as(i64, 0))) @as(f64, @floatFromInt(-1)) else (@as(f64, @floatFromInt(((now -% then)))) * @as(f64, 0.001)));
    }
    

    pub fn allowed(self: *Self, variable: ?*String, profile: ?*String) bool {
        const JReturn_11 = bool;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "containsKey", .{ variable })) orelse return Inheritance.none(JReturn_11))) {
            return Inheritance.call((Inheritance.cast(?*Profiles, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.settings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "get", .{ variable })) orelse return Inheritance.none(JReturn_11))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "allows", .{ profile });
        }
        return ((Inheritance.jx(Inheritance.call((profile orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_11)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSceneSave.DEFAULT) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "equals", .{ profile })) orelse return Inheritance.none(JReturn_11)));
    }
    

    // throws Exception
    pub fn variables(self: *Self, vars: ?*GDInstructionVariables, scope: ?Object, names: ?*ArrayList, profile: ?*String, data: ?*JSONObject, save: bool) void {
        for ((Inheritance.jx(Inheritance.forEachItems(?*String, names)) orelse return)) |name| {
            const jrcl_N68741 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68741);
            _ = JavaRc.rd(name);
            if (!(Inheritance.jx(self.allowed(name, profile)) orelse return)) {
                continue;
            }
            if (save) {
                const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((vars orelse { Inheritance.raiseNull(); return; }).get(scope, name)) orelse return));
                if (((Object.instanceOf(Object.of(value), Number) or Object.instanceOf(Object.of(value), String)) or Object.instanceOf(Object.of(value), Boolean))) {
                    _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return; }), "put", .{ name, value })) orelse return);
                }
            } else if ((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).has(name)) orelse return)) {
                _ = (Inheritance.jx(jcall_N68880: { const jcall_N68880_jo = vars; const jcall_N68880_ja = .{ scope, name, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).get(name)) orelse return) }; break :jcall_N68880 (jcall_N68880_jo orelse { Inheritance.raiseNull(); return; }).set(jcall_N68880_ja[0], jcall_N68880_ja[1], jcall_N68880_ja[2]); }) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn capture(factory: ?*GDExtensionObjectList) ?*JSONArray {
        const JReturn_14 = ?*JSONArray;
        const records: ?*JSONArray = (Inheritance.jx(JSONArray.create()) orelse return Inheritance.none(JReturn_14));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "instances").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).size()) orelse return Inheritance.none(JReturn_14)))) : (i +%= 1) {
            const jrcl_N69503 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69503);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "instances").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).get(i)) orelse return Inheritance.none(JReturn_14)))) orelse return Inheritance.none(JReturn_14)));
            if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).isDestroyed()) orelse return Inheritance.none(JReturn_14))) {
                continue;
            }
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "gdObject").*));
            const row: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(jcall_N69767: { const jcall_N69767_jo = row; const jcall_N69767_ja = .{ String.literal("x"), (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).X()) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N69767 Inheritance.call((jcall_N69767_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", jcall_N69767_ja); }) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(jcall_N69829: { const jcall_N69829_jo = row; const jcall_N69829_ja = .{ String.literal("y"), (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).Y()) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N69829 Inheritance.call((jcall_N69829_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", jcall_N69829_ja); }) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(jcall_N69891: { const jcall_N69891_jo = row; const jcall_N69891_ja = .{ String.literal("angle"), @as(i32, (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).Angle()) orelse return Inheritance.none(JReturn_14))) }; break :jcall_N69891 Inheritance.call((jcall_N69891_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", jcall_N69891_ja); }) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(Inheritance.call((row orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", .{ String.literal("animation"), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "animation").* })) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(Inheritance.call((row orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", .{ String.literal("z"), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "zOrder").* })) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(Inheritance.call((row orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", .{ String.literal("layer"), JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "gdLayerName").*) })) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(jcall_N70134: { const jcall_N70134_jo = row; const jcall_N70134_ja = .{ String.literal("visible"), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N70134 Inheritance.call((jcall_N70134_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", jcall_N70134_ja); }) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(Inheritance.call((records orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", .{ row })) orelse return Inheritance.none(JReturn_14));
            }
        }
        return Inheritance.upcast(?*JSONArray, records);
    }
    

    // throws Exception
    pub fn restore(state: ?*GDInstructionState, factory: ?*GDExtensionObjectList, records: ?*JSONArray) void {
        {
            var i: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) -% @as(i32, 1));
            while ((i >= (Inheritance.jx((records orelse { Inheritance.raiseNull(); return; }).length()) orelse return))) : (i -%= 1) {
            const jrcl_N70426 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70426);
            _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }).setDestroyed(true)) orelse return);
            }
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((records orelse { Inheritance.raiseNull(); return; }).length()) orelse return))) : (i +%= 1) {
            const jrcl_N70675 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70675);
            const row: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((records orelse { Inheritance.raiseNull(); return; }).getJSONObject(i)) orelse return));
            const x: i32 = (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("x"))) orelse return);
            const y: i32 = (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("y"))) orelse return);
            const layerName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getString(String.literal("layer"))) orelse return));
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (if ((i < (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) Inheritance.toObject((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return)) else Inheritance.toObject((Inheritance.jx(Inheritance.call((factory orelse { Inheritance.raiseNull(); return; }), "create_Method", .{ state, x, y, layerName })) orelse return))));
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            JavaRc.store(&Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*), layerName));
            _ = value_N71293: { const value_N71293_jo = anyType; const value_N71293_jv = (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("z"))) orelse return); Inheritance.fieldPointer((value_N71293_jo orelse { Inheritance.raiseNull(); return; }), "zOrder").* = value_N71293_jv; break :value_N71293 {}; };
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).setPosition(x, y, Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "zOrder").*)) orelse return);
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            if ((Inheritance.jx(jcall_N71473: { const jcall_N71473_jo = anyType; const jcall_N71473_ja = .{ (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("animation"))) orelse return) }; break :jcall_N71473 (jcall_N71473_jo orelse { Inheritance.raiseNull(); return; }).setAnimationByIndex(jcall_N71473_ja[0]); }) orelse return)) {
                _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
            }
            _ = (Inheritance.jx(jcall_N71578: { const jcall_N71578_jo = anyType; const jcall_N71578_ja = .{ Inheritance.number(i16, (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getInt(String.literal("angle"))) orelse return)), layer }; break :jcall_N71578 (jcall_N71578_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N71578_ja[0], jcall_N71578_ja[1]); }) orelse return);
            if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).hasPhysics()) orelse return)) {
                _ = (Inheritance.jx(((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physics()) orelse return) orelse { Inheritance.raiseNull(); return; }).restorePlacement(layer)) orelse return);
            }
            _ = (Inheritance.jx(jcall_N71762: { const jcall_N71762_jo = layer; const jcall_N71762_ja = .{ (Inheritance.jx((row orelse { Inheritance.raiseNull(); return; }).getBoolean(String.literal("visible"))) orelse return) }; break :jcall_N71762 Inheritance.call((jcall_N71762_jo orelse { Inheritance.raiseNull(); return; }), "setVisible", jcall_N71762_ja); }) orelse return);
            }
        }
    }
    

    pub fn run(self: *Self, state: ?*GDInstructionState, scene: ?*GDSceneGlobals, globals: ?*GDGlobals, definition: ?*Definition, slot: ?*String, profile: ?*String, save: bool, client: ?*AbeClientInformationInterface) bool {
        const JReturn_19 = bool;
        const name: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("GDState_"), (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((slot orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "replace", .{ @as(u16, '/'), @as(u16, '_') })) orelse return Inheritance.none(JReturn_19)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "replace", .{ @as(u16, '\\'), @as(u16, '_') })) orelse return Inheritance.none(JReturn_19))));
        { // try
            jtry_20: {
            var data: ?*JSONObject = null;
            if (save) {
                data = (Inheritance.jx(JSONObject.create()) orelse break :jtry_20);
                _ = (Inheritance.jx(jcall_N72390: { const jcall_N72390_jo = data; const jcall_N72390_ja = .{ String.literal("globals"), (Inheritance.jx(JSONObject.create()) orelse break :jtry_20) }; break :jcall_N72390 Inheritance.call((jcall_N72390_jo orelse { Inheritance.raiseNull(); break :jtry_20; }), "put", jcall_N72390_ja); }) orelse break :jtry_20);
                _ = (Inheritance.jx(jcall_N72443: { const jcall_N72443_jo = data; const jcall_N72443_ja = .{ String.literal("scene"), (Inheritance.jx(JSONObject.create()) orelse break :jtry_20) }; break :jcall_N72443 Inheritance.call((jcall_N72443_jo orelse { Inheritance.raiseNull(); break :jtry_20; }), "put", jcall_N72443_ja); }) orelse break :jtry_20);
                _ = (Inheritance.jx(jcall_N72496: { const jcall_N72496_jo = data; const jcall_N72496_ja = .{ String.literal("sprites"), (Inheritance.jx(JSONObject.create()) orelse break :jtry_20) }; break :jcall_N72496 Inheritance.call((jcall_N72496_jo orelse { Inheritance.raiseNull(); break :jtry_20; }), "put", jcall_N72496_ja); }) orelse break :jtry_20);
            } else {
                data = Inheritance.upcast(@TypeOf(data), (Inheritance.jx(((Inheritance.jx(((Inheritance.jx((state orelse { Inheritance.raiseNull(); break :jtry_20; }).load(name, client, false)) orelse break :jtry_20) orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONObject(String.literal("snapshot"))) orelse break :jtry_20) orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONObject(String.literal("value"))) orelse break :jtry_20));
            }
            _ = (Inheritance.jx(Inheritance.call(self, "variables", .{ JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); break :jtry_20; }), "variables").*), globals, JavaRc.rd((definition orelse { Inheritance.raiseNull(); break :jtry_20; }).globals), profile, (Inheritance.jx((data orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONObject(String.literal("globals"))) orelse break :jtry_20), save })) orelse break :jtry_20);
            _ = (Inheritance.jx(Inheritance.call(self, "variables", .{ JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); break :jtry_20; }), "variables").*), scene, JavaRc.rd((definition orelse { Inheritance.raiseNull(); break :jtry_20; }).locals), profile, (Inheritance.jx((data orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONObject(String.literal("scene"))) orelse break :jtry_20), save })) orelse break :jtry_20);
            const sprites: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((data orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONObject(String.literal("sprites"))) orelse break :jtry_20));
            for ((Inheritance.jx(Inheritance.forEachItems(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd((definition orelse { Inheritance.raiseNull(); break :jtry_20; }).types) orelse { Inheritance.raiseNull(); break :jtry_20; }), "keySet", .{  })) orelse break :jtry_20))) orelse break :jtry_20)) |@"type"| {
                const jrcl_N72884 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72884);
                _ = JavaRc.rd(@"type");
                if (!(Inheritance.jx(Inheritance.call((Inheritance.cast(?*Profiles, (Inheritance.jx(Inheritance.call((JavaRc.rd((definition orelse { Inheritance.raiseNull(); break :jtry_20; }).profiles) orelse { Inheritance.raiseNull(); break :jtry_20; }), "get", .{ @"type" })) orelse break :jtry_20)) orelse { Inheritance.raiseNull(); break :jtry_20; }), "allows", .{ profile })) orelse break :jtry_20)) {
                    continue;
                }
                const factory: ?*GDExtensionObjectList = Inheritance.upcast(?*GDExtensionObjectList, Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((JavaRc.rd((definition orelse { Inheritance.raiseNull(); break :jtry_20; }).types) orelse { Inheritance.raiseNull(); break :jtry_20; }), "get", .{ @"type" })) orelse break :jtry_20)));
                if (save) {
                    _ = (Inheritance.jx(jcall_N73232: { const jcall_N73232_jo = sprites; const jcall_N73232_ja = .{ @"type", (Inheritance.jx(GDSceneSave.capture(factory)) orelse break :jtry_20) }; break :jcall_N73232 Inheritance.call((jcall_N73232_jo orelse { Inheritance.raiseNull(); break :jtry_20; }), "put", jcall_N73232_ja); }) orelse break :jtry_20);
                } else if ((Inheritance.jx((sprites orelse { Inheritance.raiseNull(); break :jtry_20; }).has(@"type")) orelse break :jtry_20)) {
                    _ = (Inheritance.jx(GDSceneSave.restore(state, factory, (Inheritance.jx((sprites orelse { Inheritance.raiseNull(); break :jtry_20; }).getJSONArray(@"type")) orelse break :jtry_20))) orelse break :jtry_20);
                }
            }
            if (save) {
                _ = (Inheritance.jx(jcall_N73488: { const jcall_N73488_jo = state; const jcall_N73488_ja = .{ name, (Inheritance.jx(JSONObject.create()) orelse break :jtry_20), String.literal("snapshot"), data, client }; break :jcall_N73488 Inheritance.call((jcall_N73488_jo orelse { Inheritance.raiseNull(); break :jtry_20; }), "storeValue", jcall_N73488_ja); }) orelse break :jtry_20);
                self.lastSave = (Inheritance.jx((state orelse { Inheritance.raiseNull(); break :jtry_20; }).sceneTime()) orelse break :jtry_20);
                self.saved = true;
            } else {
                self.lastLoad = (Inheritance.jx((state orelse { Inheritance.raiseNull(); break :jtry_20; }).sceneTime()) orelse break :jtry_20);
                self.loaded = true;
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |_| {
            if (save) {
                self.saved = false;
            } else {
                self.loaded = false;
            }
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_19);
        }
        if (save) {
            self.saveFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_19));
        } else {
            self.loadFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_19));
        }
        return (if (save) self.saved else self.loaded);
    }
    pub const Profiles = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Profiles";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        standard: bool = false,
        names: []?*String = &.{},

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create2(standard: bool, names: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(standard, names);
            return this;
        }

        pub fn jinit2(this: *Self1, standard: bool, names: ?*String) void {
            _ = &this;
            this.initFields();
            this.standard = standard;
            JavaRc.store(&this.names, Inheritance.upcast(@TypeOf(this.names), (Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return)));
        }
        

        pub fn allows(self: *Self1, profile: ?*String) bool {
            const JReturn_2 = bool;
            for ((Inheritance.notNull((Inheritance.jx(Inheritance.call((profile orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "split", .{ String.literal(",") })) orelse return Inheritance.none(JReturn_2))) orelse return Inheritance.none(JReturn_2))) |candidate| {
                const jrcl_N66066 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66066);
                _ = JavaRc.rd(candidate);
                const value: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((candidate orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "trim", .{  })) orelse return Inheritance.none(JReturn_2)));
                if (((((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_2)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.Declaring(GDSceneSave, "DEFAULT").DEFAULT) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ value })) orelse return Inheritance.none(JReturn_2)))) and self.standard)) {
                    return true;
                }
                if ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_2))) {
                    continue;
                }
                for ((Inheritance.notNull(JavaRc.rd(self.names)) orelse return Inheritance.none(JReturn_2))) |name| {
                    const jrcl_N66292 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66292);
                    _ = JavaRc.rd(name);
                    if ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "trim", .{  })) orelse return Inheritance.none(JReturn_2)) })) orelse return Inheritance.none(JReturn_2))) {
                        return true;
                    }
                }
            }
            return false;
        }
    };
    pub const Definition = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Definition";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        profiles: ?*HashMap = null,
        types: ?*HashMap = null,
        globals: ?*ArrayList = null,
        locals: ?*ArrayList = null,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.profiles, (Inheritance.jx(HashMap.create()) orelse return));
            JavaRc.store(&this.types, (Inheritance.jx(HashMap.create()) orelse return));
            JavaRc.store(&this.globals, (Inheritance.jx(ArrayList.create()) orelse return));
            JavaRc.store(&this.locals, (Inheritance.jx(ArrayList.create()) orelse return));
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
        

        pub fn variable(self: *Self1, name: ?*String, global: bool) void {
            if (global) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.globals) orelse { Inheritance.raiseNull(); return; }), "add", .{ name })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.locals) orelse { Inheritance.raiseNull(); return; }), "add", .{ name })) orelse return);
            }
        }
        

        pub fn anyType(self: *Self1, name: ?*String, factory: ?*GDExtensionObjectList, standard: bool, profiles: ?*String) void {
            _ = Inheritance.cast(?*Profiles, (Inheritance.jx(jcall_N67032: { const jcall_N67032_jo = JavaRc.rd(self.profiles); const jcall_N67032_ja = .{ name, (Inheritance.jx(Profiles.create2(standard, profiles)) orelse return) }; break :jcall_N67032 Inheritance.call((jcall_N67032_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N67032_ja); }) orelse return));
            _ = Inheritance.cast(?*GDExtensionObjectList, Inheritance.call((JavaRc.rd(self.types) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, factory }));
        }
    };
};

