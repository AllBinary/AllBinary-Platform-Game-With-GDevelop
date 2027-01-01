// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Array = @import("java/lang/reflect/Array.zig").Array;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Arrays = @import("java/util/Arrays.zig").Arrays;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Map = @import("java/util/Map.zig").Map;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDGlobals = @import("org/allbinary/game/canvas/GDGlobals.zig").GDGlobals;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionOperands = @import("org/allbinary/game/canvas/GDInstructionOperands.zig").GDInstructionOperands;
const GDInstructionVariables = @import("org/allbinary/game/canvas/GDInstructionVariables.zig").GDInstructionVariables;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDShadowClones = @import("org/allbinary/game/canvas/GDShadowClones.zig").GDShadowClones;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;
const Number = @import("java/lang/Number.zig").Number;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const UnsupportedOperationException = @import("java/lang/UnsupportedOperationException.zig").UnsupportedOperationException;
const Math = @import("java/lang/Math.zig").Math;
const Entry = Map.Entry;

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
pub const GDExtensionExpression = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDExtensionExpression";
    base: GDNode = undefined,
    game: ?*GDGlobals = null,
    registry: ?Object = null,
    names: []?*String = &.{},
    result: ?Object = null,

    fn initFields(this: *Self) void {
        
        
        
        JavaRc.store(&this.result, Inheritance.box(@as(i32, 0)));
    }
    

    pub fn create4(id: i32, game: ?*GDGlobals, registry: ?Object, names: []?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(id, game, registry, names);
        return this;
    }

    pub fn jinit4(this: *Self, id: i32, game: ?*GDGlobals, registry: ?Object, names: []?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ id }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.game, game);
        JavaRc.store(&this.names, names);
        JavaRc.store(&this.registry, registry);
        Inheritance.bindOverrides(this);
    }
    

    pub fn processExtensionParams(self: *Self, objects: []?Object, ints: []i32, longs: []i64, floats: []f32) bool {
        _ = longs;
        _ = floats;
        const JReturn_2 = bool;
        const frame: ?*Frame = (Inheritance.jx(Frame.create3((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_2)), JavaRc.rd(self.game), JavaRc.rd(self.registry))) orelse return Inheritance.none(JReturn_2));
        if (((!Object.isNull(objects) and ((Inheritance.arrayLength(objects) orelse return Inheritance.none(JReturn_2)) > @as(i32, 0))) and Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(objects, 0) orelse return Inheritance.none(JReturn_2)).*)), HashMap))) {
            for ((Inheritance.jx(Inheritance.forEachItems(?*Entry, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*HashMap, JavaRc.rd((Inheritance.at(objects, 0) orelse return Inheritance.none(JReturn_2)).*))) orelse return Inheritance.none(JReturn_2))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "entrySet", .{  })) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))) |entry| {
                const jrcl_N66509 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66509);
                _ = JavaRc.rd(entry);
                if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getValue", .{  })) orelse return Inheritance.none(JReturn_2))), GDGameLayer)) {
                    _ = (Inheritance.jx(jcall_N66566: { const jcall_N66566_jo = frame; const jcall_N66566_ja = .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getKey", .{  })) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2)), (Inheritance.jx(Inheritance.call((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getValue", .{  })) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N66566 Inheritance.call((jcall_N66566_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "bind", jcall_N66566_ja); }) orelse return Inheritance.none(JReturn_2));
                }
            }
        }
        {
            var i: i32 = 1;
            while ((i < (Inheritance.arrayLength(self.names) orelse return Inheritance.none(JReturn_2)))) : (i +%= 1) {
            const jrcl_N66782 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66782);
            if (((!Object.isNull(objects) and (i < (Inheritance.arrayLength(objects) orelse return Inheritance.none(JReturn_2)))) and !Object.isNull(JavaRc.rd((Inheritance.at(objects, i) orelse return Inheritance.none(JReturn_2)).*)))) {
                _ = (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).bind(JavaRc.rd((Inheritance.at(self.names, i) orelse return Inheritance.none(JReturn_2)).*), JavaRc.rd((Inheritance.at(objects, i) orelse return Inheritance.none(JReturn_2)).*))) orelse return Inheritance.none(JReturn_2));
            } else if ((!Object.isNull(ints) and (i < (Inheritance.arrayLength(ints) orelse return Inheritance.none(JReturn_2))))) {
                _ = (Inheritance.jx(Inheritance.call((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "bind", .{ JavaRc.rd((Inheritance.at(self.names, i) orelse return Inheritance.none(JReturn_2)).*), Inheritance.box(@as(i32, JavaRc.rd((Inheritance.at(ints, i) orelse return Inheritance.none(JReturn_2)).*))) })) orelse return Inheritance.none(JReturn_2));
            }
            }
        }
        { // try
            jtry_5: {
            if (((!Object.isNull(objects) and ((Inheritance.arrayLength(objects) orelse break :jtry_5) > @as(i32, 0))) and Object.instanceOfArray(Object.of(JavaRc.rd((Inheritance.at(objects, 0) orelse break :jtry_5).*)), [][]?*String))) {
                for ((Inheritance.notNull((Inheritance.jx(Inheritance.cast([][]?*String, JavaRc.rd((Inheritance.at(objects, 0) orelse break :jtry_5).*))) orelse break :jtry_5)) orelse break :jtry_5)) |entry| {
                    const jrcl_N67409 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67409);
                    _ = JavaRc.rd(entry);
                    _ = (Inheritance.jx((frame orelse { Inheritance.raiseNull(); break :jtry_5; }).defaultValue(JavaRc.rd((Inheritance.at(entry, 0) orelse break :jtry_5).*), JavaRc.rd((Inheritance.at(entry, 1) orelse break :jtry_5).*), JavaRc.rd((Inheritance.at(entry, 2) orelse break :jtry_5).*))) orelse break :jtry_5);
                }
            }
            _ = (Inheritance.jx(self.evaluate(frame)) orelse break :jtry_5);
            JavaRc.store(&self.result, Inheritance.upcast(@TypeOf(self.result), (if ((frame orelse { Inheritance.raiseNull(); break :jtry_5; }).hasReturn) Inheritance.toObject(JavaRc.rd((frame orelse { Inheritance.raiseNull(); break :jtry_5; }).returned)) else Inheritance.toObject((Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (frame orelse { Inheritance.raiseNull(); break :jtry_5; }).result })) orelse break :jtry_5)))));
            return true;
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |problem| {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ problem })) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_2);
            unreachable;
        }
    }
    

    // throws Exception
    pub fn applyTo(self: *Self, caller: ?*GDInstruction, layer: ?*GDGameLayer, defaults: [][]?*String) void {
        const args: []?Object = array_N68026: { const array_N68026_array = Inheritance.allocateArray(?Object, (Inheritance.arraySize((Inheritance.arrayLength(self.names) orelse return)) orelse return)) catch unreachable; @memset(array_N68026_array, null); break :array_N68026 array_N68026_array; }; defer Inheritance.freeArray(args);
        JavaRc.store(&(Inheritance.at(args, 0) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, 0) orelse return).*), defaults));
        JavaRc.store(&(Inheritance.at(args, 1) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, 1) orelse return).*), layer));
        _ = value_N68186: { const value_N68186_ja = args; const value_N68186_ji = 2; const value_N68186_jv = Inheritance.upcast(@TypeOf(value_N68186_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, 2) orelse return).*), (Inheritance.jx((caller orelse { Inheritance.raiseNull(); return; }).p(1)) orelse return))); JavaRc.store(&(Inheritance.at(value_N68186_ja, value_N68186_ji) orelse return).*, value_N68186_jv); break :value_N68186 {}; };
        {
            var i: i32 = 3;
            while ((i < (Inheritance.arrayLength(args) orelse return))) : (i +%= 1) {
            const jrcl_N68252 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68252);
            const argument: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((caller orelse { Inheritance.raiseNull(); return; }).p((i -% @as(i32, 1)))) orelse return));
            if ((Inheritance.jx(self.numericParameter(i)) orelse return)) {
                _ = value_N68449: { const value_N68449_ja = args; const value_N68449_ji = i; const value_N68449_jv = Inheritance.upcast(@TypeOf(value_N68449_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, i) orelse return).*), (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (Inheritance.jx((caller orelse { Inheritance.raiseNull(); return; }).n((i -% @as(i32, 1)))) orelse return) })) orelse return))); JavaRc.store(&(Inheritance.at(value_N68449_ja, value_N68449_ji) orelse return).*, value_N68449_jv); break :value_N68449 {}; };
            } else {
                JavaRc.store(&(Inheritance.at(args, i) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, i) orelse return).*), argument));
            }
            }
        }
        _ = self.processExtensionParams(args, array_N68689: { const array_N68689_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return)) orelse return)) catch unreachable; @memset(array_N68689_array, 0); break :array_N68689 array_N68689_array; }, array_N68728: { const array_N68728_array = Inheritance.allocateArray(i64, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return)) orelse return)) catch unreachable; @memset(array_N68728_array, 0); break :array_N68728 array_N68728_array; }, array_N68767: { const array_N68767_array = Inheritance.allocateArray(f32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return)) orelse return)) catch unreachable; @memset(array_N68767_array, 0.0); break :array_N68767 array_N68767_array; });
    }
    

    // throws Exception
    pub fn processBehavior(self: *Self, scene: ?*GDSceneGlobals, params: []?*String, types: []?*String, index: i32, picks: []?*GDGameLayer, factories: []?*GDExtensionObjectList) bool {
        const JReturn_9 = bool;
        const frame: ?*Frame = (Inheritance.jx(Frame.create3(scene, JavaRc.rd(self.game), JavaRc.rd(self.registry))) orelse return Inheritance.none(JReturn_9));
        const layers: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_9));
        JavaRc.store(&(frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).base.context, Inheritance.upcast(@TypeOf((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).base.context), picks));
        _ = (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).collect(JavaRc.rd((Inheritance.at(params, 0) orelse return Inheritance.none(JReturn_9)).*), layers)) orelse return Inheritance.none(JReturn_9));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "size", .{  })) orelse return Inheritance.none(JReturn_9)))) : (i +%= 1) {
            const jrcl_N69201 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69201);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", .{ i })) orelse return Inheritance.none(JReturn_9))));
            if (((index >= @as(i32, 0)) and (i != index))) {
                continue;
            }
            if (((((Inheritance.arrayLength(picks) orelse return Inheritance.none(JReturn_9)) > @as(i32, 0)) and !(Inheritance.jx(GDExtensionExpression.contains(picks, layer)) orelse return Inheritance.none(JReturn_9))) and (Inheritance.jx(GDExtensionExpression.hasSelection(picks, layers)) orelse return Inheritance.none(JReturn_9)))) {
                continue;
            }
            const args: []?Object = array_N69538: { const array_N69538_array = Inheritance.allocateArray(?Object, (Inheritance.arraySize((Inheritance.arrayLength(self.names) orelse return Inheritance.none(JReturn_9))) orelse return Inheritance.none(JReturn_9))) catch unreachable; @memset(array_N69538_array, null); break :array_N69538 array_N69538_array; }; defer Inheritance.freeArray(args);
            JavaRc.store(&(Inheritance.at(args, 1) orelse return Inheritance.none(JReturn_9)).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, 1) orelse return Inheritance.none(JReturn_9)).*), layer));
            {
                var p: i32 = 1;
                while (((p < (Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9))) and (p < (Inheritance.arrayLength(params) orelse return Inheritance.none(JReturn_9))))) : (p +%= 1) {
                const jrcl_N69651 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69651);
                if (((((Inheritance.jx(Inheritance.call(String.literal("objectListOrEmptyIfJustDeclared").?, "equals", .{ JavaRc.rd((Inheritance.at(types, p) orelse return Inheritance.none(JReturn_9)).*) })) orelse return Inheritance.none(JReturn_9)) or (Inheritance.jx(Inheritance.call(String.literal("objectList").?, "equals", .{ JavaRc.rd((Inheritance.at(types, p) orelse return Inheritance.none(JReturn_9)).*) })) orelse return Inheritance.none(JReturn_9)))) and ((Inheritance.arrayLength(factories) orelse return Inheritance.none(JReturn_9)) > @as(i32, 0)))) {
                    JavaRc.store(&(Inheritance.at(args, (p +% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, (p +% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*), (Inheritance.at(factories, 0) orelse return Inheritance.none(JReturn_9)).*));
                } else if ((Inheritance.jx(Inheritance.call(String.literal("expression").?, "equals", .{ JavaRc.rd((Inheritance.at(types, p) orelse return Inheritance.none(JReturn_9)).*) })) orelse return Inheritance.none(JReturn_9))) {
                    _ = value_N69986: { const value_N69986_ja = args; const value_N69986_ji = (p +% @as(i32, 1)); const value_N69986_jv = Inheritance.upcast(@TypeOf(value_N69986_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, (p +% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*), (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).number(JavaRc.rd((Inheritance.at(params, p) orelse return Inheritance.none(JReturn_9)).*))) orelse return Inheritance.none(JReturn_9)) })) orelse return Inheritance.none(JReturn_9)))); JavaRc.store(&(Inheritance.at(value_N69986_ja, value_N69986_ji) orelse return Inheritance.none(JReturn_9)).*, value_N69986_jv); break :value_N69986 {}; };
                } else {
                    _ = value_N69872: { const value_N69872_ja = args; const value_N69872_ji = (p +% @as(i32, 1)); const value_N69872_jv = Inheritance.upcast(@TypeOf(value_N69872_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, (p +% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*), (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).text(JavaRc.rd((Inheritance.at(params, p) orelse return Inheritance.none(JReturn_9)).*))) orelse return Inheritance.none(JReturn_9)))); JavaRc.store(&(Inheritance.at(value_N69872_ja, value_N69872_ji) orelse return Inheritance.none(JReturn_9)).*, value_N69872_jv); break :value_N69872 {}; };
                }
                }
            }
            if (((((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9)) == ((Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9)) +% @as(i32, 2))) and (Inheritance.jx(Inheritance.call(String.literal("Value").?, "equals", .{ JavaRc.rd((Inheritance.at(self.names, ((Inheritance.arrayLength(self.names) orelse return Inheritance.none(JReturn_9)) -% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*) })) orelse return Inheritance.none(JReturn_9))) and ((Inheritance.arrayLength(params) orelse return Inheritance.none(JReturn_9)) > (Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9))))) {
                const valueIndex: i32 = (if ((Inheritance.jx(Inheritance.call(String.literal("=").?, "equals", .{ JavaRc.rd((Inheritance.at(params, ((Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9)) -% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*) })) orelse return Inheritance.none(JReturn_9))) (Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9)) else ((Inheritance.arrayLength(types) orelse return Inheritance.none(JReturn_9)) +% @as(i32, 1)));
                if ((valueIndex < (Inheritance.arrayLength(params) orelse return Inheritance.none(JReturn_9)))) {
                    _ = value_N70767: { const value_N70767_ja = args; const value_N70767_ji = ((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9)) -% @as(i32, 1)); const value_N70767_jv = Inheritance.upcast(@TypeOf(value_N70767_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9)) -% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*), Inheritance.box(@as(f64, (Inheritance.jx((frame orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).number(JavaRc.rd((Inheritance.at(params, valueIndex) orelse return Inheritance.none(JReturn_9)).*))) orelse return Inheritance.none(JReturn_9)))))); JavaRc.store(&(Inheritance.at(value_N70767_ja, value_N70767_ji) orelse return Inheritance.none(JReturn_9)).*, value_N70767_jv); break :value_N70767 {}; };
                }
            }
            _ = (Inheritance.jx(self.processExtensionParams(args, array_N70925: { const array_N70925_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9))) orelse return Inheritance.none(JReturn_9))) catch unreachable; @memset(array_N70925_array, 0); break :array_N70925 array_N70925_array; }, array_N70964: { const array_N70964_array = Inheritance.allocateArray(i64, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9))) orelse return Inheritance.none(JReturn_9))) catch unreachable; @memset(array_N70964_array, 0); break :array_N70964 array_N70964_array; }, array_N71003: { const array_N71003_array = Inheritance.allocateArray(f32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_9))) orelse return Inheritance.none(JReturn_9))) catch unreachable; @memset(array_N71003_array, 0.0); break :array_N71003 array_N71003_array; })) orelse return Inheritance.none(JReturn_9));
            }
        }
        return true;
    }
    

    pub fn contains(picks: []?*GDGameLayer, layer: ?*GDGameLayer) bool {
        const JReturn_12 = bool;
        for ((Inheritance.notNull(picks) orelse return Inheritance.none(JReturn_12))) |picked| {
            _ = JavaRc.rd(picked);
            if (Object.same(picked, layer)) {
                return true;
            }
        }
        return false;
    }
    

    pub fn hasSelection(picks: []?*GDGameLayer, layers: ?*ArrayList) bool {
        const JReturn_14 = bool;
        for ((Inheritance.notNull(picks) orelse return Inheritance.none(JReturn_14))) |picked| {
            const jrcl_N71551 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71551);
            _ = JavaRc.rd(picked);
            if ((Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "contains", .{ picked })) orelse return Inheritance.none(JReturn_14))) {
                return true;
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn initializeBehavior(self: *Self, layers: ?*BasicArrayList, behavior: ?*String, defaults: [][]?*String) void {
        const variables: ?*GDInstructionVariables = Inheritance.upcast(?*GDInstructionVariables, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return) orelse { Inheritance.raiseNull(); return; }), "instructions").* orelse { Inheritance.raiseNull(); return; }), "variables").*));
        const initialized: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("__behavior."), behavior), String.literal(".__initialized")));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N71925 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71925);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((Inheritance.jx(Inheritance.call((variables orelse { Inheritance.raiseNull(); return; }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), initialized })) orelse return)) {
                continue;
            }
            const parameters: []?Object = Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, defaults), Inheritance.upcast(?Object, layer), Inheritance.upcast(?Object, behavior) }); defer Inheritance.freeArray(parameters);
            _ = (Inheritance.jx(self.processExtensionParams(parameters, array_N72213: { const array_N72213_array = Inheritance.allocateArray(i32, @intCast(3)) catch unreachable; @memset(array_N72213_array, 0); break :array_N72213 array_N72213_array; }, array_N72236: { const array_N72236_array = Inheritance.allocateArray(i64, @intCast(3)) catch unreachable; @memset(array_N72236_array, 0); break :array_N72236 array_N72236_array; }, array_N72259: { const array_N72259_array = Inheritance.allocateArray(f32, @intCast(3)) catch unreachable; @memset(array_N72259_array, 0.0); break :array_N72259 array_N72259_array; })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((variables orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), initialized, Inheritance.box(@as(bool, true)) })) orelse return);
            }
        }
    }
    

    pub fn stepBehavior(self: *Self, layers: ?*BasicArrayList, behavior: ?*String, defaults: [][]?*String) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N72574 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72574);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return) orelse { Inheritance.raiseNull(); return; }), "instructions").*) orelse { Inheritance.raiseNull(); return; }), "enabled", .{ layer, behavior })) orelse return)) {
                continue;
            }
            const parameters: []?Object = Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, defaults), Inheritance.upcast(?Object, layer), Inheritance.upcast(?Object, behavior) }); defer Inheritance.freeArray(parameters);
            _ = (Inheritance.jx(self.processExtensionParams(parameters, array_N72882: { const array_N72882_array = Inheritance.allocateArray(i32, @intCast(3)) catch unreachable; @memset(array_N72882_array, 0); break :array_N72882 array_N72882_array; }, array_N72905: { const array_N72905_array = Inheritance.allocateArray(i64, @intCast(3)) catch unreachable; @memset(array_N72905_array, 0); break :array_N72905 array_N72905_array; }, array_N72928: { const array_N72928_array = Inheritance.allocateArray(f32, @intCast(3)) catch unreachable; @memset(array_N72928_array, 0.0); break :array_N72928 array_N72928_array; })) orelse return);
            }
        }
    }
    

    pub fn operatorGetter(self: *Self) ?*String {
        _ = &self;
        return String.literal("");
    }
    

    pub fn numericParameter(self: *Self, position: i32) bool {
        _ = position;
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn evaluate(self: *Self, frame: ?*Frame) void {
        _ = frame;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.literal("Missing expression body") })) orelse return)); return; }
    }
    

    pub fn getReturnValue(self: *Self) ?Object {
        return Inheritance.upcast(?Object, JavaRc.rd(self.result));
    }
    pub const Frame = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Frame";
        base: GDInstructionOperands = undefined,
        groups: ?*HashMap = null,
        factories: ?*HashMap = null,
        iterationCount: i32 = 0,
        result: f64 = 0.0,
        returned: ?Object = null,
        hasReturn: bool = false,
        receiverDeleted: bool = false,
        registry: ?Object = null,
        extension: ?*String = null,
        behaviorType: ?*String = null,
        opacity: i32 = 0,
        outlineOpacity: i32 = 0,
        outlineWidth: i32 = 0,
        fillColor: ?*String = null,
        outlineColor: ?*String = null,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.groups, (Inheritance.jx(HashMap.create()) orelse return));
            JavaRc.store(&this.factories, (Inheritance.jx(HashMap.create()) orelse return));
            
            
            JavaRc.store(&this.returned, Inheritance.box(@as(i32, 0)));
            
            
            
            JavaRc.store(&this.extension, String.literal(""));
            JavaRc.store(&this.behaviorType, String.literal(""));
            this.opacity = 255;
            this.outlineOpacity = 255;
            
            JavaRc.store(&this.fillColor, String.literal("255;255;255"));
            JavaRc.store(&this.outlineColor, String.literal("0;0;0"));
    }
        

        pub fn canContinue(self: *Self1) bool {
            const JReturn_24 = bool;
            if ((value_N73640: { self.iterationCount +%= 1; break :value_N73640 self.iterationCount; } > @as(i32, 1000000))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.literal("Extension loop did not finish") })) orelse return Inheritance.none(JReturn_24))); return Inheritance.none(JReturn_24); }
            }
            return true;
        }
        

        // throws Exception
        pub fn repetitions(self: *Self1, expression: ?*String) i32 {
            const JReturn_25 = i32;
            return Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ expression })) orelse return Inheritance.none(JReturn_25))));
        }
        

        // throws Exception
        pub fn indexedPath(self: *Self1, path: ?*String) ?*String {
            const JReturn_26 = ?*String;
            var start: i32 = (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_26));
            if ((start < @as(i32, 0))) {
                return Inheritance.upcast(?*String, path);
            }
            const result: ?*StringBuilder = (Inheritance.jx(Inheritance.callStatic(StringBuilder, "create1", .{ (Inheritance.jx(path.?.substring2(0, start)) orelse return Inheritance.none(JReturn_26)) })) orelse return Inheritance.none(JReturn_26));
            while ((start >= @as(i32, 0))) {
                const jrcl_N74088 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74088);
                const end: i32 = (Inheritance.jx(path.?.indexOf2(@as(u16, ']'), (start +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_26));
                if ((end < @as(i32, 0))) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ path })) orelse return Inheritance.none(JReturn_26))); return Inheritance.none(JReturn_26); }
                }
                const key: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path.?.substring2((start +% @as(i32, 1)), end)) orelse return Inheritance.none(JReturn_26)));
                if ((Inheritance.jx(Inheritance.call((key orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "contains", .{ String.literal("GetArgumentAsString(") })) orelse return Inheritance.none(JReturn_26))) {
                    _ = (Inheritance.jx(jcall_N74640: { const jcall_N74640_jo = (Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_26)); const jcall_N74640_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ key })) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N74640 Inheritance.call((jcall_N74640_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", jcall_N74640_ja); }) orelse return Inheritance.none(JReturn_26));
                } else if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ key })) orelse return Inheritance.none(JReturn_26))), String)) {
                    _ = (Inheritance.jx(jcall_N74542: { const jcall_N74542_jo = (Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_26)); const jcall_N74542_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ key })) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N74542 Inheritance.call((jcall_N74542_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", jcall_N74542_ja); }) orelse return Inheritance.none(JReturn_26));
                } else {
                    _ = (Inheritance.jx(jcall_N74444: { const jcall_N74444_jo = (Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_26)); const jcall_N74444_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ key })) orelse return Inheritance.none(JReturn_26))) }; break :jcall_N74444 Inheritance.call((jcall_N74444_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", jcall_N74444_ja); }) orelse return Inheritance.none(JReturn_26));
                }
                start = (Inheritance.jx(path.?.indexOf2(@as(u16, '['), (end +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_26));
                _ = (Inheritance.jx(jcall_N74799: { const jcall_N74799_jo = result; const jcall_N74799_ja = .{ path, (end +% @as(i32, 1)), (if ((start < @as(i32, 0))) (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "length", .{  })) orelse return Inheritance.none(JReturn_26)) else start) }; break :jcall_N74799 Inheritance.call((jcall_N74799_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "append", jcall_N74799_ja); }) orelse return Inheritance.none(JReturn_26));
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(result)));
        }
        

        pub fn create3(scene: ?*GDSceneGlobals, game: ?*GDGlobals, registry: ?Object) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(scene, game, registry);
            return this;
        }

        pub fn jinit3(this: *Self1, scene: ?*GDSceneGlobals, game: ?*GDGlobals, registry: ?Object) void {
            _ = &this;
            Inheritance.construct(&this.base, "create2", .{ scene, game }); if (Inheritance.thrown()) return;
            this.initFields(); if (Inheritance.thrown()) return;
            JavaRc.store(&this.registry, registry);
            Inheritance.bindOverrides(this);
        }
        

        pub fn bind(self: *Self1, name: ?*String, value: ?Object) void {
            const layers_: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return);
            if (Object.instanceOf(Object.of(value), GDExtensionObjectList)) {
                const factory: ?*GDExtensionObjectList = Inheritance.upcast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.cast(?*GDExtensionObjectList, value)) orelse return));
                _ = Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, factory })) orelse return));
                _ = (Inheritance.jx(Inheritance.call(self, "bind", .{ name, JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) })) orelse return);
                return;
            }
            if (Object.instanceOf(Object.of(value), BasicArrayList)) {
                const group: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.cast(?*BasicArrayList, value)) orelse return));
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx((group orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
                    const jrcl_N76060 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76060);
                    _ = (Inheritance.jx(jcall_N76072: { const jcall_N76072_jo = layers_; const jcall_N76072_ja = .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((group orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return) }; break :jcall_N76072 Inheritance.call((jcall_N76072_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N76072_ja); }) orelse return);
                    }
                }
            } else if (Object.instanceOfArray(Object.of(value), []?*GDGameLayer)) {
                for ((Inheritance.notNull((Inheritance.jx(Inheritance.cast([]?*GDGameLayer, value)) orelse return)) orelse return)) |layer| {
                    const jrcl_N75844 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75844);
                    _ = JavaRc.rd(layer);
                    if (!Object.isNull(layer)) {
                        _ = (Inheritance.jx(Inheritance.call((layers_ orelse { Inheritance.raiseNull(); return; }), "add", .{ layer })) orelse return);
                    }
                }
            } else if (Object.instanceOf(Object.of(value), GDGameLayer)) {
                _ = (Inheritance.jx(Inheritance.call((layers_ orelse { Inheritance.raiseNull(); return; }), "add", .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, value)) orelse return) })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, value })) orelse return);
                return;
            }
            _ = Inheritance.cast(?*ArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, layers_ })) orelse return));
            if (!(Inheritance.jx(Inheritance.call((layers_ orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(self, "select", .{ name, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((layers_ orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)) })) orelse return);
            }
        }
        

        pub fn layers(self: *Self1, name: ?*String) ?*ArrayList {
            const JReturn_32 = ?*ArrayList;
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_32))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("No object argument "), name) })) orelse return Inheritance.none(JReturn_32))); return Inheritance.none(JReturn_32); }
            }
            return Inheritance.upcast(?*ArrayList, Inheritance.cast(?*ArrayList, Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "get", .{ name })));
        }
        

        pub fn snapshot(self: *Self1, name: ?*String) ?*ArrayList {
            const JReturn_33 = ?*ArrayList;
            return Inheritance.callStatic(ArrayList, "create1", .{ (Inheritance.jx(Inheritance.call(self, "layers", .{ name })) orelse return Inheritance.none(JReturn_33)) });
        }
        

        pub fn select(self: *Self1, name: ?*String, layer: ?*GDGameLayer) void {
            _ = Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, layer });
        }
        

        // throws Exception
        pub fn collect(self: *Self1, name: ?*String, list: ?*ArrayList) void {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
                if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)), GDGameLayer)) {
                    _ = (Inheritance.jx(jcall_N77164: { const jcall_N77164_jo = list; const jcall_N77164_ja = .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return))) orelse return) }; break :jcall_N77164 Inheritance.call((jcall_N77164_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N77164_ja); }) orelse return);
                }
            } else {
                _ = (Inheritance.jx(Inheritance.callSuper(&self.base, "collect", .{ name, list })) orelse return);
            }
        }
        

        // throws Exception
        pub fn countInstances(self: *Self1, name: ?*String, picked: bool) i32 {
            const JReturn_36 = i32;
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_36))) {
                return Inheritance.call((Inheritance.cast(?*ArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.groups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "get", .{ name })) orelse return Inheritance.none(JReturn_36))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "size", .{  });
            }
            return Inheritance.callSuper(&self.base, "countInstances", .{ name, picked });
        }
        

        // throws Exception
        pub fn childKeys(self: *Self1, source: ?*String) ?*ArrayList {
            const JReturn_37 = ?*ArrayList;
            const keys: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_37));
            const container: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_37); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), source })) orelse return Inheritance.none(JReturn_37)));
            if (Object.instanceOf(Object.of(container), Map)) {
                for ((Inheritance.jx(Inheritance.forEachItems(?Object, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Map, container)) orelse return Inheritance.none(JReturn_37))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_37); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_37)))) orelse return Inheritance.none(JReturn_37))) |key| {
                    const jrcl_N78010 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78010);
                    _ = JavaRc.rd(key);
                    _ = (Inheritance.jx(jcall_N78023: { const jcall_N78023_jo = keys; const jcall_N78023_ja = .{ (Inheritance.jx(String.valueOf(key)) orelse return Inheritance.none(JReturn_37)) }; break :jcall_N78023 Inheritance.call((jcall_N78023_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_37); }), "add", jcall_N78023_ja); }) orelse return Inheritance.none(JReturn_37));
                }
            } else if ((Inheritance.jx(Object.isArrayObject(Object.of(container))) orelse return Inheritance.none(JReturn_37))) {
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ container })) orelse return Inheritance.none(JReturn_37)))) : (i +%= 1) {
                    const jrcl_N77828 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77828);
                    _ = (Inheritance.jx(jcall_N77840: { const jcall_N77840_jo = keys; const jcall_N77840_ja = .{ (Inheritance.jx(String.valueOf(i)) orelse return Inheritance.none(JReturn_37)) }; break :jcall_N77840 Inheritance.call((jcall_N77840_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_37); }), "add", jcall_N77840_ja); }) orelse return Inheritance.none(JReturn_37));
                    }
                }
            }
            return Inheritance.upcast(?*ArrayList, keys);
        }
        

        // throws Exception
        pub fn bindChild(self: *Self1, source: ?*String, key: ?*String, keyName: ?*String, valueName: ?*String) void {
            const container: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), source })) orelse return));
            const child: ?Object = Inheritance.upcast(?Object, (if (Object.instanceOf(Object.of(container), Map)) Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Map, container)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return)) else Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ container, (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(key, 10)) orelse return) })) orelse return))));
            if (!(Inheritance.jx(Inheritance.call((keyName orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ keyName, key })) orelse return);
            }
            if (!(Inheritance.jx(Inheritance.call((valueName orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ valueName, child })) orelse return);
            }
        }
        

        // throws Exception
        pub fn animateClones(self: *Self1) void {
            const source: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return));
            if ((Inheritance.jx((source orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                return;
            }
            var shadows: ?*GDShadowClones = Inheritance.upcast(?*GDShadowClones, Inheritance.cast(?*GDShadowClones, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "shadows").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ source })) orelse return)));
            if (Object.isNull(shadows)) {
                shadows = (Inheritance.jx(GDShadowClones.create1(source)) orelse return);
                _ = Inheritance.cast(?*GDShadowClones, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "shadows").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ source, shadows })) orelse return));
            }
            _ = jcall_N79221: { const jcall_N79221_jo = shadows; const jcall_N79221_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "state").*), Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return; }), "get", .{ String.literal("Clone") })) orelse return)), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("ClonesCount") })) orelse return)), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("FramesGap") })) orelse return)), (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("OpacityStart") })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("OpacityEnd") })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("ScaleEnd") })) orelse return), (Inheritance.jx(jcall_N79456: { const jcall_N79456_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79456_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchScaleX") })) orelse return) }; break :jcall_N79456 Inheritance.call((jcall_N79456_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79456_ja); }) orelse return), (Inheritance.jx(jcall_N79516: { const jcall_N79516_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79516_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchScaleY") })) orelse return) }; break :jcall_N79516 Inheritance.call((jcall_N79516_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79516_ja); }) orelse return), (Inheritance.jx(jcall_N79576: { const jcall_N79576_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79576_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchAngle") })) orelse return) }; break :jcall_N79576 Inheritance.call((jcall_N79576_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79576_ja); }) orelse return), (Inheritance.jx(jcall_N79636: { const jcall_N79636_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79636_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchAnimation") })) orelse return) }; break :jcall_N79636 Inheritance.call((jcall_N79636_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79636_ja); }) orelse return), (Inheritance.jx(jcall_N79696: { const jcall_N79696_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79696_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchAnimationFrame") })) orelse return) }; break :jcall_N79696 Inheritance.call((jcall_N79696_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79696_ja); }) orelse return), (Inheritance.jx(jcall_N79756: { const jcall_N79756_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79756_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchHorizontalFlip") })) orelse return) }; break :jcall_N79756 Inheritance.call((jcall_N79756_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79756_ja); }) orelse return), (Inheritance.jx(jcall_N79816: { const jcall_N79816_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N79816_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ String.literal("MatchVerticalFlip") })) orelse return) }; break :jcall_N79816 Inheritance.call((jcall_N79816_jo orelse { Inheritance.raiseNull(); return; }), "equals", jcall_N79816_ja); }) orelse return) }; break :jcall_N79221 (jcall_N79221_jo orelse { Inheritance.raiseNull(); return; }).animate(jcall_N79221_ja[0], jcall_N79221_ja[1], jcall_N79221_ja[2], jcall_N79221_ja[3], jcall_N79221_ja[4], jcall_N79221_ja[5], jcall_N79221_ja[6], jcall_N79221_ja[7], jcall_N79221_ja[8], jcall_N79221_ja[9], jcall_N79221_ja[10], jcall_N79221_ja[11], jcall_N79221_ja[12], jcall_N79221_ja[13]); };
        }
        

        // throws Exception
        pub fn snapPointyGrid(self: *Self1) void {
            const width: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("CellWidth") })) orelse return);
            const height: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("CellHeight") })) orelse return);
            if (((width <= @as(f64, @floatFromInt(@as(i32, 0)))) or (height <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
                return;
            }
            const offsetX: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("OffsetX") })) orelse return);
            const offsetY: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ String.literal("OffsetY") })) orelse return);
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "layers", .{ String.literal("Object") })) orelse return))) orelse return)) |layer| {
                const jrcl_N80223 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80223);
                _ = JavaRc.rd(layer);
                const z: f64 = ((((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))) - offsetY)) * @as(f64, @floatFromInt(@as(i32, 4)))) / ((@as(f64, @floatFromInt(@as(i32, 3))) * height)));
                const x: f64 = ((((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return))) - offsetX)) / width) - (@as(f64, 0.5) * z));
                const y: f64 = ((-x) - z);
                var column: f64 = @floor((x + @as(f64, 0.5)));
                var row: f64 = @floor((z + @as(f64, 0.5)));
                const diagonal: f64 = @floor((y + @as(f64, 0.5)));
                const dx: f64 = Inheritance.abs((column - x));
                const dy: f64 = Inheritance.abs((diagonal - y));
                const dz: f64 = Inheritance.abs((row - z));
                if (((dx > dy) and (dx > dz))) {
                    column = ((-diagonal) - row);
                } else if ((dy <= dz)) {
                    row = ((-column) - diagonal);
                }
                const px: i32 = Inheritance.number(i32, Inheritance.rounded(i64, ((((column + (row * @as(f64, 0.5)))) * width) + offsetX)));
                const py: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (((row * @as(f64, 0.75)) * height) + offsetY)));
                _ = (Inheritance.jx(jcall_N81551: { const jcall_N81551_jo = layer; const jcall_N81551_ja = .{ px, py, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N81551 (jcall_N81551_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N81551_ja[0], jcall_N81551_ja[1], jcall_N81551_ja[2]); }) orelse return);
                _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            }
        }
        

        pub fn setNoiseFrequency(self: *Self1) void {
            const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.plus(String.plus(JavaRc.rd(self.extension), String.literal("/")), (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ String.literal("Name") })) orelse return))) orelse return));
            _ = jcall_N81875: { const jcall_N81875_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "noiseFrequencies").*); const jcall_N81875_ja = .{ name, Inheritance.box(@as(f64, (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ String.literal("Frequency") })) orelse return))) orelse return), 10)) orelse return))) }; break :jcall_N81875 Inheritance.call((jcall_N81875_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N81875_ja); };
        }
        

        pub fn readNoiseFrequency(self: *Self1) void {
            const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.plus(String.plus(JavaRc.rd(self.extension), String.literal("/")), (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ String.literal("Name") })) orelse return))) orelse return));
            self.result = (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "noiseFrequencies").*) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ name, Inheritance.box(@as(f64, 0.0)) })) orelse return)) orelse return);
        }
        

        // throws Exception
        pub fn assign(self: *Self1, path: ?*String, op: ?*String, source: ?*String) void {
            _ = Inheritance.call(self, "assign", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ path })) orelse return), op, source });
        }
        

        // throws Exception
        pub fn assign4(self: *Self1, owner: ?Object, path: ?*String, op: ?*String, source: ?*String) void {
            const right: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ source })) orelse return);
            if ((Inheritance.jx(Inheritance.call(String.literal("=").?, "equals", .{ op })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ owner, path, Inheritance.box(@as(f64, right)) })) orelse return);
                return;
            }
            const left: f64 = (if ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }).has(owner, path)) orelse return)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }).get(owner, path)) orelse return))) orelse return)) orelse { Inheritance.raiseNull(); return; }), "doubleValue", .{  })) orelse return) else @as(f64, @floatFromInt(@as(i32, 0))));
            {
                const jselector_48 = op;
                const jcase_48: usize = if (Object.equals(Object.of(jselector_48), String.literal("+"))) 0 else if (Object.equals(Object.of(jselector_48), String.literal("-"))) 1 else if (Object.equals(Object.of(jselector_48), String.literal("*"))) 2 else if (Object.equals(Object.of(jselector_48), String.literal("/"))) 3 else 4;
                if (jcase_48 == 0) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ owner, path, Inheritance.box(@as(f64, (left + right))) })) orelse return);
                    
                }
                if (jcase_48 == 1) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ owner, path, Inheritance.box(@as(f64, (left - right))) })) orelse return);
                    
                }
                if (jcase_48 == 2) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ owner, path, Inheritance.box(@as(f64, (left * right))) })) orelse return);
                    
                }
                if (jcase_48 == 3) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ owner, path, Inheritance.box(@as(f64, (left / right))) })) orelse return);
                    
                }
                if (jcase_48 == 4) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Assignment "), op) })) orelse return)); return; }
                }
            }
        }
        

        // throws Exception
        pub fn firstStep(self: *Self1, event: ?*String) bool {
            const JReturn_49 = bool;
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return Inheritance.none(JReturn_49)));
            const key: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "get", .{ String.literal("Behavior") })) orelse return Inheritance.none(JReturn_49)))) orelse return Inheritance.none(JReturn_49)), String.plus(String.literal("firstStep"), event) })) orelse return Inheritance.none(JReturn_49)));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "gdObject").*), key })) orelse return Inheritance.none(JReturn_49))) {
                return false;
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "gdObject").*), key, JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) })) orelse return Inheritance.none(JReturn_49));
            return true;
        }
        

        // throws Exception
        pub fn timerSeconds(self: *Self1, params: []?*String) f64 {
            const JReturn_50 = f64;
            return jcall_N83920: { const jcall_N83920_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N83920_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(params, 0) orelse return Inheritance.none(JReturn_50)).*) })) orelse return Inheritance.none(JReturn_50)), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(params, 1) orelse return Inheritance.none(JReturn_50)).*) })) orelse return Inheritance.none(JReturn_50)) }; break :jcall_N83920 (jcall_N83920_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }).objectSeconds(jcall_N83920_ja[0], jcall_N83920_ja[1]); };
        }
        

        // throws Exception
        pub fn dispatch(self: *Self1, @"type": ?*String, parameters: []?*String) ?Object {
            const JReturn_51 = ?Object;
            @setEvalBranchQuota(5016);
            const function: ?*GDNode = Inheritance.upcast(?*GDNode, (Inheritance.jx(jcall_N84136: { const jcall_N84136_jo = JavaRc.rd(Inheritance.fieldPointer(self, "game").*); const jcall_N84136_ja = .{ String.plus((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "replace", .{ String.literal("::"), String.literal("__") })) orelse return Inheritance.none(JReturn_51)), String.literal("GDNode")), JavaRc.rd(self.registry) }; break :jcall_N84136 (jcall_N84136_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).extensionNode(jcall_N84136_ja[0], jcall_N84136_ja[1]); }) orelse return Inheritance.none(JReturn_51)));
            const callerSlot: bool = (((Object.instanceOf(Object.of(function), GDExtensionExpression) and ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_51)) == (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "lastIndexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_51)))) and ((Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_51)) > (Inheritance.arrayLength((((Inheritance.jx(Inheritance.cast(?*GDExtensionExpression, function)) orelse return Inheritance.none(JReturn_51))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).names) orelse return Inheritance.none(JReturn_51)))) and Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_51)).*) })) orelse return Inheritance.none(JReturn_51))), GDGameLayer));
            const start: i32 = (if ((((Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_51)) > @as(i32, 0)) and (((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_51)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_51)) or callerSlot)))) @as(i32, 1) else @as(i32, 0));
            const args: []?Object = array_N84718: { const array_N84718_array = Inheritance.allocateArray(?Object, (Inheritance.arraySize(((Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_51)) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N84718_array, null); break :array_N84718 array_N84718_array; };
            {
                var i: i32 = start;
                while ((i < (Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_51)))) : (i +%= 1) {
                const jrcl_N84795 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84795);
                const token: ?*String = Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(parameters, i) orelse return Inheritance.none(JReturn_51)).*));
                const dot: i32 = (Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_51));
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "containsKey", .{ token })) orelse return Inheritance.none(JReturn_51))) {
                    _ = value_N86030: { const value_N86030_ja = args; const value_N86030_ji = ((i -% start) +% @as(i32, 1)); const value_N86030_jv = Inheritance.upcast(@TypeOf(value_N86030_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "get", .{ token })) orelse return Inheritance.none(JReturn_51))))); JavaRc.store(&(Inheritance.at(value_N86030_ja, value_N86030_ji) orelse return Inheritance.none(JReturn_51)).*, value_N86030_jv); break :value_N86030 {}; };
                } else if (((dot > @as(i32, 0)) and Object.instanceOf(Object.of((Inheritance.jx(jcall_N85010: { const jcall_N85010_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N85010_ja = .{ (Inheritance.jx(token.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_51)) }; break :jcall_N85010 Inheritance.call((jcall_N85010_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "get", jcall_N85010_ja); }) orelse return Inheritance.none(JReturn_51))), Map))) {
                    _ = value_N85801: { const value_N85801_ja = args; const value_N85801_ji = ((i -% start) +% @as(i32, 1)); const value_N85801_jv = Inheritance.upcast(@TypeOf(value_N85801_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), (Inheritance.jx(jcall_N85864: { const jcall_N85864_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N85864_ja = .{ (Inheritance.jx(jcall_N85896: { const jcall_N85896_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N85896_ja = .{ (Inheritance.jx(token.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_51)) }; break :jcall_N85896 Inheritance.call((jcall_N85896_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "get", jcall_N85896_ja); }) orelse return Inheritance.none(JReturn_51)), (Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_51)) }; break :jcall_N85864 (jcall_N85864_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).get(jcall_N85864_ja[0], jcall_N85864_ja[1]); }) orelse return Inheritance.none(JReturn_51)))); JavaRc.store(&(Inheritance.at(value_N85801_ja, value_N85801_ji) orelse return Inheritance.none(JReturn_51)).*, value_N85801_jv); break :value_N85801 {}; };
                } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "containsKey", .{ token })) orelse return Inheritance.none(JReturn_51))) {
                    _ = value_N85685: { const value_N85685_ja = args; const value_N85685_ji = ((i -% start) +% @as(i32, 1)); const value_N85685_jv = Inheritance.upcast(@TypeOf(value_N85685_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "get", .{ token })) orelse return Inheritance.none(JReturn_51)))); JavaRc.store(&(Inheritance.at(value_N85685_ja, value_N85685_ji) orelse return Inheritance.none(JReturn_51)).*, value_N85685_jv); break :value_N85685 {}; };
                } else if (((Object.instanceOf(Object.of(function), GDExtensionExpression) and (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*GDExtensionExpression, function)) orelse return Inheritance.none(JReturn_51))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).numericParameter(((i -% start) +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_51))) and !(Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_51)))) {
                    _ = value_N85576: { const value_N85576_ja = args; const value_N85576_ji = ((i -% start) +% @as(i32, 1)); const value_N85576_jv = Inheritance.upcast(@TypeOf(value_N85576_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), Inheritance.box(@as(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ token })) orelse return Inheritance.none(JReturn_51)))))); JavaRc.store(&(Inheritance.at(value_N85576_ja, value_N85576_ji) orelse return Inheritance.none(JReturn_51)).*, value_N85576_jv); break :value_N85576 {}; };
                } else if ((Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "contains", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_51))) {
                    _ = value_N85442: { const value_N85442_ja = args; const value_N85442_ji = ((i -% start) +% @as(i32, 1)); const value_N85442_jv = Inheritance.upcast(@TypeOf(value_N85442_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), (Inheritance.jx(Inheritance.call(self, "property", .{ (Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "replace", .{ String.literal("::this.gdUtil."), String.literal("::") })) orelse return Inheritance.none(JReturn_51)) })) orelse return Inheritance.none(JReturn_51)))); JavaRc.store(&(Inheritance.at(value_N85442_ja, value_N85442_ji) orelse return Inheritance.none(JReturn_51)).*, value_N85442_jv); break :value_N85442 {}; };
                } else {
                    _ = value_N85336: { const value_N85336_ja = args; const value_N85336_ji = ((i -% start) +% @as(i32, 1)); const value_N85336_jv = Inheritance.upcast(@TypeOf(value_N85336_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(args, ((i -% start) +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*), (Inheritance.jx(Inheritance.call(self, "text", .{ token })) orelse return Inheritance.none(JReturn_51)))); JavaRc.store(&(Inheritance.at(value_N85336_ja, value_N85336_ji) orelse return Inheritance.none(JReturn_51)).*, value_N85336_jv); break :value_N85336 {}; };
                }
                }
            }
            if (Object.instanceOf(Object.of(function), GDExtensionExpression)) {
                const action_: ?*GDExtensionExpression = Inheritance.upcast(?*GDExtensionExpression, (Inheritance.jx(Inheritance.cast(?*GDExtensionExpression, function)) orelse return Inheritance.none(JReturn_51)));
                const getterName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((action_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).operatorGetter()) orelse return Inheritance.none(JReturn_51)));
                if (((!(Inheritance.jx(Inheritance.call((getterName orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_51)) and ((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51)) > @as(i32, 2))) and ((Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_51)) >= (start +% @as(i32, 2))))) {
                    const operator: ?*String = Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(parameters, start) orelse return Inheritance.none(JReturn_51)).*));
                    const operand: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, (start +% @as(i32, 1))) orelse return Inheritance.none(JReturn_51)).*) })) orelse return Inheritance.none(JReturn_51));
                    const target_: i32 = ((Inheritance.arrayLength((action_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).names) orelse return Inheritance.none(JReturn_51)) -% @as(i32, 1));
                    _ = (Inheritance.jx(Inheritance.arraycopy(args, 3, args, 1, (target_ -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_51));
                    var value: f64 = operand;
                    if (!(Inheritance.jx(Inheritance.call(String.literal("=").?, "equals", .{ operator })) orelse return Inheritance.none(JReturn_51))) {
                        const getter: ?*GDNode = Inheritance.upcast(?*GDNode, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "game").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }).extensionNode(getterName, JavaRc.rd(self.registry))) orelse return Inheritance.none(JReturn_51)));
                        _ = (Inheritance.jx(Inheritance.call((getter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "processExtensionParams", .{ args, array_N87053: { const array_N87053_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87053_array, 0); break :array_N87053 array_N87053_array; }, array_N87092: { const array_N87092_array = Inheritance.allocateArray(i64, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87092_array, 0); break :array_N87092 array_N87092_array; }, array_N87131: { const array_N87131_array = Inheritance.allocateArray(f32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87131_array, 0.0); break :array_N87131 array_N87131_array; } })) orelse return Inheritance.none(JReturn_51));
                        const previous: f64 = (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx(Inheritance.call((getter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "getReturnValue", .{  })) orelse return Inheritance.none(JReturn_51)))) orelse return Inheritance.none(JReturn_51))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_51));
                        {
                            const jselector_53 = operator;
                            const jcase_53: usize = if (Object.equals(Object.of(jselector_53), String.literal("+"))) 0 else if (Object.equals(Object.of(jselector_53), String.literal("-"))) 1 else if (Object.equals(Object.of(jselector_53), String.literal("*"))) 2 else if (Object.equals(Object.of(jselector_53), String.literal("/"))) 3 else 4;
                            if (jcase_53 == 0) {
                                value = (previous + operand);
                                
                            }
                            if (jcase_53 == 1) {
                                value = (previous - operand);
                                
                            }
                            if (jcase_53 == 2) {
                                value = (previous * operand);
                                
                            }
                            if (jcase_53 == 3) {
                                value = (previous / operand);
                                
                            }
                            if (jcase_53 == 4) {
                                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unsupported operator "), operator) })) orelse return Inheritance.none(JReturn_51))); return Inheritance.none(JReturn_51); }
                            }
                        }
                    }
                    JavaRc.store(&(Inheritance.at(args, target_) orelse return Inheritance.none(JReturn_51)).*, Inheritance.upcast(@TypeOf((Inheritance.at(args, target_) orelse return Inheritance.none(JReturn_51)).*), Inheritance.box(@as(f64, value))));
                }
            }
            _ = (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "processExtensionParams", .{ args, array_N87715: { const array_N87715_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87715_array, 0); break :array_N87715 array_N87715_array; }, array_N87754: { const array_N87754_array = Inheritance.allocateArray(i64, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87754_array, 0); break :array_N87754 array_N87754_array; }, array_N87793: { const array_N87793_array = Inheritance.allocateArray(f32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51))) catch unreachable; @memset(array_N87793_array, 0.0); break :array_N87793 array_N87793_array; } })) orelse return Inheritance.none(JReturn_51));
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "getReturnValue", .{  })));
        }
        

        // throws Exception
        pub fn condition(self: *Self1, @"type": ?*String, inverted: bool, parameters: []?*String) bool {
            const JReturn_54 = bool;
            @setEvalBranchQuota(8216);
            if (self.receiverDeleted) {
                return false;
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "startsWith", .{ String.literal("PlayingCard::PlayingCard::Check") })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(Inheritance.call(self, "checkCard", .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), @"type", (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "getOrDefault", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("GlobalVolume").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "game").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "masterVolume", .{  })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            if (((Inheritance.jx(Inheritance.call(String.literal("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54)) or (Inheritance.jx(Inheritance.call(String.literal("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54)))) {
                return (inverted != (Inheritance.jx(jcall_N88539: { const jcall_N88539_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N88539_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "endsWith", .{ String.literal("BeenChecked") })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N88539 (jcall_N88539_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).justSwitched(jcall_N88539_ja[0], jcall_N88539_ja[1]); }) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                const button: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                return (inverted != (((Inheritance.jx(Inheritance.call((button orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_54)) and (Inheritance.jx(jcall_N88825: { const jcall_N88825_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N88825_ja = .{ button, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseX()) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseY()) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N88825 (jcall_N88825_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).hovered(jcall_N88825_ja[0], jcall_N88825_ja[1], jcall_N88825_ja[2]); }) orelse return Inheritance.none(JReturn_54)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("ObjectTimer").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (((Inheritance.jx(Inheritance.call(self, "timerSeconds", .{ parameters })) orelse return Inheritance.none(JReturn_54)) > (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("CompareObjectTimer").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call(self, "timerSeconds", .{ parameters })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            {
                const jselector_55 = @"type";
                const jcase_55: usize = if (Object.equals(Object.of(jselector_55), String.literal("VarGlobal"))) 0 else if (Object.equals(Object.of(jselector_55), String.literal("NumberVariable")) or Object.equals(Object.of(jselector_55), String.literal("BuiltinCommonInstructions::CompareNumbers"))) 1 else if (Object.equals(Object.of(jselector_55), String.literal("BehaviorActivated"))) 2 else if (Object.equals(Object.of(jselector_55), String.literal("Speed")) or Object.equals(Object.of(jselector_55), String.literal("Vitesse"))) 3 else if (Object.equals(Object.of(jselector_55), String.literal("MouseButtonPressed"))) 4 else if (Object.equals(Object.of(jselector_55), String.literal("IsCursorOnObject"))) 5 else if (Object.equals(Object.of(jselector_55), String.literal("CompareObjectText")) or Object.equals(Object.of(jselector_55), String.literal("TextObject::String"))) 6 else if (Object.equals(Object.of(jselector_55), String.literal("VarObjet"))) 7 else if (Object.equals(Object.of(jselector_55), String.literal("VariableChildExists2"))) 8 else if (Object.equals(Object.of(jselector_55), String.literal("BooleanVariable"))) 9 else if (Object.equals(Object.of(jselector_55), String.literal("StringVariable"))) 10 else if (Object.equals(Object.of(jselector_55), String.literal("CompareArgumentAsString"))) 11 else if (Object.equals(Object.of(jselector_55), String.literal("TiledSpriteObject::Opacity"))) 12 else if (Object.equals(Object.of(jselector_55), String.literal("SceneVariableAsBoolean"))) 13 else if (Object.equals(Object.of(jselector_55), String.literal("DepartScene"))) 14 else if (Object.equals(Object.of(jselector_55), String.literal("KeyFromTextPressed"))) 15 else if (Object.equals(Object.of(jselector_55), String.literal("KeyFromTextReleased"))) 16 else if (Object.equals(Object.of(jselector_55), String.literal("CollisionNP"))) 17 else if (Object.equals(Object.of(jselector_55), String.literal("FlippableCapability::FlippableBehavior::FlippedY")) or Object.equals(Object.of(jselector_55), String.literal("FlippedY"))) 18 else if (Object.equals(Object.of(jselector_55), String.literal("FlippableCapability::FlippableBehavior::FlippedX")) or Object.equals(Object.of(jselector_55), String.literal("FlippedX"))) 19 else if (Object.equals(Object.of(jselector_55), String.literal("Distance"))) 20 else if (Object.equals(Object.of(jselector_55), String.literal("ObjectVariableAsBoolean"))) 21 else if (Object.equals(Object.of(jselector_55), String.literal("PosX")) or Object.equals(Object.of(jselector_55), String.literal("PosY"))) 22 else if (Object.equals(Object.of(jselector_55), String.literal("BoundingBoxCenterX")) or Object.equals(Object.of(jselector_55), String.literal("BoundingBoxLeft")) or Object.equals(Object.of(jselector_55), String.literal("BoundingBoxRight")) or Object.equals(Object.of(jselector_55), String.literal("BoundingBoxCenterY")) or Object.equals(Object.of(jselector_55), String.literal("BoundingBoxTop")) or Object.equals(Object.of(jselector_55), String.literal("BoundingBoxBottom"))) 23 else if (Object.equals(Object.of(jselector_55), String.literal("PickedInstancesCount"))) 24 else if (Object.equals(Object.of(jselector_55), String.literal("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"))) 25 else if (Object.equals(Object.of(jselector_55), String.literal("PlatformBehavior::CanJump"))) 26 else if (Object.equals(Object.of(jselector_55), String.literal("PlatformBehavior::IsJumping"))) 27 else if (Object.equals(Object.of(jselector_55), String.literal("GetArgumentAsBoolean"))) 28 else 29;
                if (jcase_55 == 0) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 1) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 2) {
                    return (inverted != (Inheritance.jx(jcall_N89730: { const jcall_N89730_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N89730_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "getOrDefault", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N89730 Inheritance.call((jcall_N89730_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "enabled", jcall_N89730_ja); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 3) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(jcall_N89982: { const jcall_N89982_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "eventForces").*); const jcall_N89982_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N89982 (jcall_N89982_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).speed(jcall_N89982_ja[0]); }) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 4) {
                    return (inverted != (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "state").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).pointerDown()) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 5) {
                    return (inverted != (Inheritance.jx(jcall_N90249: { const jcall_N90249_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N90249_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseX()) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseY()) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N90249 (jcall_N90249_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).hovered(jcall_N90249_ja[0], jcall_N90249_ja[1], jcall_N90249_ja[2]); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 6) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(((Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).Text()) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "compareTo", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), @as(f64, @floatFromInt(@as(i32, 0))))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 7) {
                    const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                    const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                    const current: ?Object = Inheritance.upcast(?Object, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*), path })) orelse return Inheritance.none(JReturn_54))) (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*), path })) orelse return Inheritance.none(JReturn_54)) else Inheritance.box(@as(i32, 0))));
                    const numericText: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(String.valueOf(current)) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "trim", .{  })) orelse return Inheritance.none(JReturn_54)));
                    const number_: f64 = (if ((Inheritance.jx(Inheritance.call((numericText orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_54))) @as(f64, @floatFromInt(@as(i32, 0))) else (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(numericText, 10)) orelse return Inheritance.none(JReturn_54)));
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(number_, JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 8) {
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "containsKey", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54))) {
                        return (inverted != (Inheritance.jx(jcall_N91376: { const jcall_N91376_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N91376_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N91376 (jcall_N91376_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).has(jcall_N91376_ja[0], jcall_N91376_ja[1]); }) orelse return Inheritance.none(JReturn_54)));
                    }
                    
                }
                if (jcase_55 == 9) {
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "contains", .{ String.literal("[") })) orelse return Inheritance.none(JReturn_54))) {
                        return (inverted != (((Inheritance.jx(jcall_N91617: { const jcall_N91617_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N91617_ja = .{ (Inheritance.jx(jcall_N91648: { const jcall_N91648_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N91648_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N91648 Inheritance.call((jcall_N91648_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", jcall_N91648_ja); }) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N91617 Inheritance.call((jcall_N91617_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", jcall_N91617_ja); }) orelse return Inheritance.none(JReturn_54)) == (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                    }
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "containsKey", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54))) {
                        return (inverted != (((Inheritance.jx(Inheritance.call(self, "truth", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)) == (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                    }
                    if ((Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54))) {
                        return (inverted != (((Inheritance.jx(jcall_N92112: { const jcall_N92112_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N92112_ja = .{ (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N92112 Inheritance.call((jcall_N92112_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", jcall_N92112_ja); }) orelse return Inheritance.none(JReturn_54)) == (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                    }
                    
                }
                if (jcase_55 == 10) {
                    if (((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "containsKey", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) or (Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) {
                        const source: ?Object = Inheritance.upcast(?Object, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "containsKey", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54))) Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54))) else Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                        return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(((Inheritance.jx(String.valueOf(source)) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "compareTo", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), @as(f64, @floatFromInt(@as(i32, 0))))) orelse return Inheritance.none(JReturn_54)));
                    }
                    
                }
                if (jcase_55 == 11) {
                    const argument: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx(jcall_N92804: { const jcall_N92804_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N92804_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), String.literal("") }; break :jcall_N92804 Inheritance.call((jcall_N92804_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "getOrDefault", jcall_N92804_ja); }) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((argument orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "compareTo", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), @as(f64, @floatFromInt(@as(i32, 0))))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 12) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).opacity)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 13) {
                    return (inverted != (((Inheritance.jx(jcall_N93296: { const jcall_N93296_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N93296_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N93296 Inheritance.call((jcall_N93296_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", jcall_N93296_ja); }) orelse return Inheritance.none(JReturn_54)) == (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                }
                if (jcase_55 == 14) {
                    return (inverted != Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "sceneStarted").*);
                }
                if (jcase_55 == 15) {
                    return (inverted != (Inheritance.jx(jcall_N93548: { const jcall_N93548_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N93548_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N93548 (jcall_N93548_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).held(jcall_N93548_ja[0]); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 16) {
                    return (inverted != (Inheritance.jx(jcall_N93665: { const jcall_N93665_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N93665_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N93665 (jcall_N93665_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).justReleased(jcall_N93665_ja[0]); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 17) {
                    return (inverted != (Inheritance.jx(Inheritance.call(self, "collides", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 18) {
                    return (inverted != ((Inheritance.fieldPointer((Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "scaleY").* < @as(f32, @floatFromInt(@as(i32, 0))))));
                }
                if (jcase_55 == 19) {
                    return (inverted != ((Inheritance.fieldPointer((Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "scaleX").* < @as(f32, @floatFromInt(@as(i32, 0))))));
                }
                if (jcase_55 == 20) {
                    const dx: f64 = ((Inheritance.jx(Inheritance.call(self, "number", .{ String.plus(JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*), String.literal(".CenterX()")) })) orelse return Inheritance.none(JReturn_54)) - (Inheritance.jx(Inheritance.call(self, "number", .{ String.plus(JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), String.literal(".CenterX()")) })) orelse return Inheritance.none(JReturn_54)));
                    const dy: f64 = ((Inheritance.jx(Inheritance.call(self, "number", .{ String.plus(JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*), String.literal(".CenterY()")) })) orelse return Inheritance.none(JReturn_54)) - (Inheritance.jx(Inheritance.call(self, "number", .{ String.plus(JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), String.literal(".CenterY()")) })) orelse return Inheritance.none(JReturn_54)));
                    return (inverted != ((Inheritance.callStatic(Math, "hypot", .{ dx, dy }) <= (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                }
                if (jcase_55 == 21) {
                    const flag: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(jcall_N94615: { const jcall_N94615_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N94615_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) }; break :jcall_N94615 Inheritance.call((jcall_N94615_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", jcall_N94615_ja); }) orelse return Inheritance.none(JReturn_54)));
                    return (inverted != (((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ flag })) orelse return Inheritance.none(JReturn_54)) == (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))));
                }
                if (jcase_55 == 22) {
                    const position: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ String.plus(String.plus(String.plus(JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*), String.literal(".")), (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "substring", .{ 3 })) orelse return Inheritance.none(JReturn_54))), String.literal("()")) })) orelse return Inheritance.none(JReturn_54));
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(position, JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 23) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(GDInstructionOperands.property(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*), @"type")) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 24) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "layers", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "size", .{  })) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 25) {
                    return (inverted != (Inheritance.jx(jcall_N95682: { const jcall_N95682_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.fieldPointer(self, "scene").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "instructions").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "platforms").*); const jcall_N95682_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N95682 (jcall_N95682_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).moving(jcall_N95682_ja[0]); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 26) {
                    return (inverted != (Inheritance.jx(jcall_N95821: { const jcall_N95821_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "platforms").*); const jcall_N95821_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N95821 Inheritance.call((jcall_N95821_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "canJump", jcall_N95821_ja); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 27) {
                    return (inverted != (Inheritance.jx(jcall_N95946: { const jcall_N95946_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "platforms").*); const jcall_N95946_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N95946 (jcall_N95946_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).jumping(jcall_N95946_ja[0]); }) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 28) {
                    return (inverted != (Inheritance.jx(Inheritance.call(self, "truth", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(jcall_N96114: { const jcall_N96114_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N96114_ja = .{ (Inheritance.jx(GDInstructionOperands.unquote(JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*))) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N96114 Inheritance.call((jcall_N96114_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", jcall_N96114_ja); }) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)));
                }
                if (jcase_55 == 29) {
                    
                }
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("LayerVisible") })) orelse return Inheritance.none(JReturn_54))) {
                const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return Inheritance.none(JReturn_54)));
                return (inverted != (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_54)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdLayerName").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)))));
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("Visible") })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_54)));
            }
            if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("SourisX") })) orelse return Inheritance.none(JReturn_54)) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("SourisY") })) orelse return Inheritance.none(JReturn_54)))) {
                const layer: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                const coordinate: f64 = @as(f64, @floatFromInt((if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("SourisX") })) orelse return Inheritance.none(JReturn_54))) ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseX()) orelse return Inheritance.none(JReturn_54)) +% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "state").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).cameraLeft(layer)) orelse return Inheritance.none(JReturn_54))) else ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).MouseY()) orelse return Inheritance.none(JReturn_54)) +% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "state").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).cameraTop(layer)) orelse return Inheritance.none(JReturn_54))))));
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare(coordinate, JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("SourisBouton") })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "touchStarted").*);
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ String.literal("Egal") })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            const property_: i32 = (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "lastIndexOf", .{ String.literal("::Property") })) orelse return Inheritance.none(JReturn_54));
            if ((property_ > @as(i32, 0))) {
                const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)), (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "substring", .{ (property_ +% @as(i32, 10)) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)));
                const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(jcall_N97692: { const jcall_N97692_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N97692_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*), name }; break :jcall_N97692 Inheritance.call((jcall_N97692_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", jcall_N97692_ja); }) orelse return Inheritance.none(JReturn_54)));
                if (((Inheritance.arrayLength(parameters) orelse return Inheritance.none(JReturn_54)) == @as(i32, 2))) {
                    return (inverted != (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", .{ value })) orelse return Inheritance.none(JReturn_54)));
                }
                if (Object.instanceOf(Object.of(value), String)) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*String, value)) orelse return Inheritance.none(JReturn_54))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "compareTo", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)) })) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*), @as(f64, @floatFromInt(@as(i32, 0))))) orelse return Inheritance.none(JReturn_54)));
                }
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_54))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "startsWith", .{ String.plus(JavaRc.rd(self.extension), String.literal("::")) })) orelse return Inheritance.none(JReturn_54))) {
                return (inverted != (Inheritance.jx(jcall_N98356: { const jcall_N98356_jo = JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE); const jcall_N98356_ja = .{ (Inheritance.jx(Inheritance.call(self, "dispatch", .{ @"type", parameters })) orelse return Inheritance.none(JReturn_54)) }; break :jcall_N98356 Inheritance.call((jcall_N98356_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "equals", jcall_N98356_ja); }) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("VarScene").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_54))) {
                    return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                }
                const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)));
                const left: ?Object = Inheritance.upcast(?Object, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), path })) orelse return Inheritance.none(JReturn_54))) (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), path })) orelse return Inheritance.none(JReturn_54)) else Inheritance.box(@as(i32, 0))));
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, left)) orelse return Inheritance.none(JReturn_54))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_54)), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("Angle").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_54))) {
                const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "get", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
                return (inverted != (Inheritance.jx(GDInstructionOperands.compare(@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).Angle()) orelse return Inheritance.none(JReturn_54)))), JavaRc.rd((Inheritance.at(parameters, 1) orelse return Inheritance.none(JReturn_54)).*), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return Inheritance.none(JReturn_54)).*) })) orelse return Inheritance.none(JReturn_54)))) orelse return Inheritance.none(JReturn_54)));
            }
            const instruction: ?*GDInstruction = (Inheritance.jx(GDInstruction.create6(JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), JavaRc.rd(Inheritance.fieldPointer(self, "game").*), array_N99456: { const array_N99456_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(0)) catch unreachable; @memset(array_N99456_array, null); break :array_N99456 array_N99456_array; }, @"type", inverted, parameters)) orelse return Inheritance.none(JReturn_54));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).base.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }), "putAll", .{ JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) })) orelse return Inheritance.none(JReturn_54));
            return (instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_54); }).execute();
        }
        

        pub fn truth(self: *Self1, value: ?*String) bool {
            _ = &self;
            const JReturn_56 = bool;
            return (((Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_56)) or (Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_56))) or (Inheritance.jx(Inheritance.call(String.literal("1").?, "equals", .{ value })) orelse return Inheritance.none(JReturn_56)));
        }
        

        pub fn overlap(self: *Self1, a: ?*GDGameLayer, b: ?*GDGameLayer) bool {
            _ = &self;
            const JReturn_57 = bool;
            return ((((!Object.same(a, b) and ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).X()) orelse return Inheritance.none(JReturn_57)) < (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "X2", .{  })) orelse return Inheritance.none(JReturn_57)))) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "X2", .{  })) orelse return Inheritance.none(JReturn_57)) > (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).X()) orelse return Inheritance.none(JReturn_57)))) and ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).Y()) orelse return Inheritance.none(JReturn_57)) < (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "Y2", .{  })) orelse return Inheritance.none(JReturn_57)))) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "Y2", .{  })) orelse return Inheritance.none(JReturn_57)) > (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).Y()) orelse return Inheritance.none(JReturn_57))));
        }
        

        pub fn collides(self: *Self1, first: ?*String, second: ?*String) bool {
            const JReturn_58 = bool;
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }), "containsKey", .{ first })) orelse return Inheritance.none(JReturn_58))) {
                return false;
            }
            const a: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ first })) orelse return Inheritance.none(JReturn_58)));
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "layers", .{ second })) orelse return Inheritance.none(JReturn_58)))) orelse return Inheritance.none(JReturn_58))) |b| {
                const jrcl_N100487 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100487);
                _ = JavaRc.rd(b);
                if ((Inheritance.jx(Inheritance.call(self, "overlap", .{ a, b })) orelse return Inheritance.none(JReturn_58))) {
                    return true;
                }
            }
            return false;
        }
        

        pub fn separate(self: *Self1, a: ?*GDGameLayer, b: ?*GDGameLayer) void {
            if (!(Inheritance.jx(Inheritance.call(self, "overlap", .{ a, b })) orelse return)) {
                return;
            }
            const left: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return) -% (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "X2", .{  })) orelse return));
            const right: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "X2", .{  })) orelse return) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return));
            const top: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) -% (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "Y2", .{  })) orelse return));
            const bottom: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "Y2", .{  })) orelse return) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return));
            const dx: i32 = (if ((Inheritance.abs(left) < Inheritance.abs(right))) left else right);
            const dy: i32 = (if ((Inheritance.abs(top) < Inheritance.abs(bottom))) top else bottom);
            const horizontal: bool = (Inheritance.abs(dx) < Inheritance.abs(dy));
            _ = (Inheritance.jx(jcall_N101593: { const jcall_N101593_jo = a; const jcall_N101593_ja = .{ ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% ((if (horizontal) dx else @as(i32, 0)))), ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% ((if (horizontal) @as(i32, 0) else dy))), (Inheritance.jx(Inheritance.call((a orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N101593 (jcall_N101593_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N101593_ja[0], jcall_N101593_ja[1], jcall_N101593_ja[2]); }) orelse return);
            _ = (a orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
        }
        

        pub fn target(self: *Self1, name: ?*String) ?*GDGameLayer {
            const JReturn_61 = ?*GDGameLayer;
            const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_61); }), "get", .{ name })) orelse return Inheritance.none(JReturn_61)));
            if (!(Object.instanceOf(Object.of(value), GDGameLayer))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Missing object "), name) })) orelse return Inheritance.none(JReturn_61))); return Inheritance.none(JReturn_61); }
            }
            return Inheritance.upcast(?*GDGameLayer, Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, value)) orelse return Inheritance.none(JReturn_61))));
        }
        

        pub fn propertyPath(self: *Self1, behavior: ?*String, property_: ?*String) ?*String {
            _ = &self;
            return Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.literal("__behavior."), behavior), String.literal(".")), property_));
        }
        

        // throws Exception
        pub fn defaultValue(self: *Self1, key: ?*String, @"type": ?*String, value: ?*String) void {
            const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ String.literal("Behavior") })) orelse return))) orelse return), key })) orelse return));
            const owner: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return));
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*), path })) orelse return)) {
                var initial: ?Object = null;
                if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Number") })) orelse return)) {
                    initial = Inheritance.upcast(@TypeOf(initial), Inheritance.box(@as(f64, (if ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) 0.0 else (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "replace", .{ @as(u16, ','), @as(u16, '.') })) orelse return), 10)) orelse return)))));
                } else if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Boolean") })) orelse return)) {
                    initial = Inheritance.upcast(@TypeOf(initial), (Inheritance.jx(Inheritance.callStatic(Boolean, "valueOf", .{ value })) orelse return));
                } else {
                    initial = Inheritance.upcast(@TypeOf(initial), value);
                }
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*), path, initial })) orelse return);
            }
        }
        

        pub fn fieldPath(self: *Self1, key: ?*String) ?*String {
            const JReturn_64 = ?*String;
            return Inheritance.upcast(?*String, Inheritance.call(self, "propertyPath", .{ (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ String.literal("Behavior") })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)), key }));
        }
        

        // throws Exception
        pub fn hasBehaviorField(self: *Self1, key: ?*String) bool {
            const JReturn_65 = bool;
            return (((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_65); }), "containsKey", .{ String.literal("Behavior") })) orelse return Inheritance.none(JReturn_65)) and Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_65); }), "get", .{ String.literal("Object") })) orelse return Inheritance.none(JReturn_65))), GDGameLayer)) and (Inheritance.jx(jcall_N103612: { const jcall_N103612_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N103612_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return Inheritance.none(JReturn_65)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_65); }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "fieldPath", .{ key })) orelse return Inheritance.none(JReturn_65)) }; break :jcall_N103612 Inheritance.call((jcall_N103612_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_65); }), "has", jcall_N103612_ja); }) orelse return Inheritance.none(JReturn_65)));
        }
        

        // throws Exception
        pub fn behaviorField(self: *Self1, key: ?*String) ?Object {
            const JReturn_66 = ?Object;
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, jcall_N103784: { const jcall_N103784_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N103784_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return Inheritance.none(JReturn_66)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "fieldPath", .{ key })) orelse return Inheritance.none(JReturn_66)) }; break :jcall_N103784 Inheritance.call((jcall_N103784_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "get", jcall_N103784_ja); }));
        }
        

        // throws Exception
        pub fn text(self: *Self1, value: ?*String) ?*String {
            const JReturn_67 = ?*String;
            const expression: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "trim", .{  })) orelse return Inheritance.none(JReturn_67)));
            if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "containsKey", .{ expression })) orelse return Inheritance.none(JReturn_67)) and (Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ expression })) orelse return Inheritance.none(JReturn_67)))) {
                const field: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ expression })) orelse return Inheritance.none(JReturn_67)));
                if (Object.instanceOf(Object.of(field), String)) {
                    return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.cast(?*String, field)) orelse return Inheritance.none(JReturn_67))));
                }
            }
            const dot: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_67));
            const separator: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_67));
            if ((((((((dot > @as(i32, 0)) and (separator > dot)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "endsWith", .{ String.literal("()") })) orelse return Inheritance.none(JReturn_67))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "indexOf", .{ @as(u16, '(') })) orelse return Inheritance.none(JReturn_67)) == ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "length", .{  })) orelse return Inheritance.none(JReturn_67)) -% @as(i32, 2)))) and Object.instanceOf(Object.of((Inheritance.jx(jcall_N104569: { const jcall_N104569_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N104569_ja = .{ (Inheritance.jx(expression.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_67)) }; break :jcall_N104569 Inheritance.call((jcall_N104569_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "get", jcall_N104569_ja); }) orelse return Inheritance.none(JReturn_67))), GDGameLayer)) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "indexOf", .{ @as(u16, ' ') })) orelse return Inheritance.none(JReturn_67)) < @as(i32, 0))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "indexOf", .{ @as(u16, '+') })) orelse return Inheritance.none(JReturn_67)) < @as(i32, 0)))) {
                return Inheritance.upcast(?*String, String.valueOf((Inheritance.jx(Inheritance.call(self, "property", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "replace", .{ String.literal("::this.gdUtil."), String.literal("::") })) orelse return Inheritance.none(JReturn_67)) })) orelse return Inheritance.none(JReturn_67))));
            }
            return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "text", .{ value }));
        }
        

        // throws Exception
        pub fn property(self: *Self1, expression: ?*String) ?Object {
            const JReturn_68 = ?Object;
            const dot: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_68));
            const marker: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_68));
            const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2((dot +% @as(i32, 1)), marker)) orelse return Inheritance.none(JReturn_68)));
            const behavior: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "getOrDefault", .{ name, name })) orelse return Inheritance.none(JReturn_68)))) orelse return Inheritance.none(JReturn_68)));
            const owner: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ (Inheritance.jx(expression.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_68)) })) orelse return Inheritance.none(JReturn_68)));
            const member: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2((marker +% @as(i32, 2)), ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "length", .{  })) orelse return Inheritance.none(JReturn_68)) -% @as(i32, 2)))) orelse return Inheritance.none(JReturn_68)));
            if (((Inheritance.jx(Inheritance.call(String.literal("PlayingCard").?, "equals", .{ behavior })) orelse return Inheritance.none(JReturn_68)) or (((Inheritance.jx(Inheritance.call(String.literal("Behavior").?, "equals", .{ name })) orelse return Inheritance.none(JReturn_68)) and (Inheritance.jx(Inheritance.call(String.literal("PlayingCard").?, "equals", .{ JavaRc.rd(self.behaviorType) })) orelse return Inheritance.none(JReturn_68)))))) {
                if ((((Inheritance.jx(Inheritance.call(String.literal("Value").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_68)) or (Inheritance.jx(Inheritance.call(String.literal("SuiteId").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_68))) or (Inheritance.jx(Inheritance.call(String.literal("Id").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_68)))) {
                    return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(f64, GDInstructionOperands.cardNumber((Inheritance.jx(Inheritance.call(self, "cardId", .{ owner, behavior })) orelse return Inheritance.none(JReturn_68)), member)))));
                }
            }
            if ((Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "equals", .{ String.literal("MaxSpeed") })) orelse return Inheritance.none(JReturn_68))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(f64, (JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }).maximumSpeed(owner)))));
            }
            if ((Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "startsWith", .{ String.literal("Property") })) orelse return Inheritance.none(JReturn_68))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, jcall_N105968: { const jcall_N105968_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N105968_ja = .{ JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ behavior, (Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "substring", .{ 8 })) orelse return Inheritance.none(JReturn_68)) })) orelse return Inheritance.none(JReturn_68)) }; break :jcall_N105968 Inheritance.call((jcall_N105968_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "get", jcall_N105968_ja); }));
            }
            const @"type": ?*String = Inheritance.upcast(?*String, (if (((Inheritance.jx(Inheritance.call(String.literal("Behavior").?, "equals", .{ name })) orelse return Inheritance.none(JReturn_68)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.behaviorType) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_68)))) JavaRc.rd(self.behaviorType) else behavior));
            const node: ?*GDNode = Inheritance.upcast(?*GDNode, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "game").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }).extensionNode(String.plus(String.plus(String.plus(String.plus(String.plus(JavaRc.rd(self.extension), String.literal("__")), @"type"), String.literal("__")), member), String.literal("GDNode")), JavaRc.rd(self.registry))) orelse return Inheritance.none(JReturn_68)));
            _ = (Inheritance.jx(Inheritance.call((node orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "processExtensionParams", .{ Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, self), Inheritance.upcast(?Object, owner), Inheritance.upcast(?Object, behavior) }), array_N106480: { const array_N106480_array = Inheritance.allocateArray(i32, @intCast(3)) catch unreachable; @memset(array_N106480_array, 0); break :array_N106480 array_N106480_array; }, array_N106503: { const array_N106503_array = Inheritance.allocateArray(i64, @intCast(3)) catch unreachable; @memset(array_N106503_array, 0); break :array_N106503 array_N106503_array; }, array_N106526: { const array_N106526_array = Inheritance.allocateArray(f32, @intCast(3)) catch unreachable; @memset(array_N106526_array, 0.0); break :array_N106526 array_N106526_array; } })) orelse return Inheritance.none(JReturn_68));
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call((node orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "getReturnValue", .{  })));
        }
        

        // throws Exception
        pub fn number(self: *Self1, source: ?*String) f64 {
            const JReturn_69 = f64;
            const expression: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "trim", .{  })) orelse return Inheritance.none(JReturn_69)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "replace", .{ String.literal("::this.gdUtil."), String.literal("::") })) orelse return Inheritance.none(JReturn_69)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_69)));
            if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "startsWith", .{ String.literal("PlayingCard::") })) orelse return Inheritance.none(JReturn_69))) {
                return Inheritance.callSuper(&self.base, "number", .{ expression });
            }
            if (((Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ expression })) orelse return Inheritance.none(JReturn_69)) and Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call(self, "behaviorField", .{ expression })) orelse return Inheritance.none(JReturn_69))), Number))) {
                return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx(Inheritance.call(self, "behaviorField", .{ expression })) orelse return Inheritance.none(JReturn_69)))) orelse return Inheritance.none(JReturn_69))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "doubleValue", .{  });
            }
            if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "startsWith", .{ String.literal("Inventories[") })) orelse return Inheritance.none(JReturn_69))) {
                return Inheritance.callSuper(&self.base, "number", .{ (Inheritance.jx(Inheritance.call(self, "structurePath", .{ expression })) orelse return Inheritance.none(JReturn_69)) });
            }
            if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "startsWith", .{ String.literal("round(") })) orelse return Inheritance.none(JReturn_69)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_69)))) {
                return @as(f64, @floatFromInt(@round((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2(6, ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "length", .{  })) orelse return Inheritance.none(JReturn_69)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_69)) })) orelse return Inheritance.none(JReturn_69)))));
            }
            if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "startsWith", .{ String.literal("RandomFloatInRange(") })) orelse return Inheritance.none(JReturn_69)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_69)))) {
                const args: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2(19, ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "length", .{  })) orelse return Inheritance.none(JReturn_69)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_69)));
                const split: i32 = (Inheritance.jx(GDInstructionOperands.operator(args, String.literal(","))) orelse return Inheritance.none(JReturn_69));
                return @as(f64, @floatCast(jcall_N107555: { const jcall_N107555_jo = JavaRc.rd(Inheritance.fieldPointer(self, "util").*); const jcall_N107555_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(args.?.substring2(0, split)) orelse return Inheritance.none(JReturn_69)) })) orelse return Inheritance.none(JReturn_69)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((args orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "substring", .{ (split +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_69)) })) orelse return Inheritance.none(JReturn_69)) }; break :jcall_N107555 Inheritance.call((jcall_N107555_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "RandomFloatInRange", jcall_N107555_ja); }));
            }
            if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "startsWith", .{ String.literal("max(") })) orelse return Inheritance.none(JReturn_69)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_69)))) {
                const args: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2(4, ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "length", .{  })) orelse return Inheritance.none(JReturn_69)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_69)));
                const split: i32 = (Inheritance.jx(GDInstructionOperands.operator(args, String.literal(","))) orelse return Inheritance.none(JReturn_69));
                return Inheritance.larger(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(args.?.substring2(0, split)) orelse return Inheritance.none(JReturn_69)) })) orelse return Inheritance.none(JReturn_69)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((args orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "substring", .{ (split +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_69)) })) orelse return Inheritance.none(JReturn_69)));
            }
            const dot: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_69));
            if ((((((((((dot > @as(i32, 0)) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_69)) > dot)) and Object.instanceOf(Object.of((Inheritance.jx(jcall_N108333: { const jcall_N108333_jo = JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*); const jcall_N108333_ja = .{ (Inheritance.jx(expression.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_69)) }; break :jcall_N108333 Inheritance.call((jcall_N108333_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "get", jcall_N108333_ja); }) orelse return Inheritance.none(JReturn_69))), GDGameLayer)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "endsWith", .{ String.literal("()") })) orelse return Inheritance.none(JReturn_69))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '(') })) orelse return Inheritance.none(JReturn_69)) == ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "length", .{  })) orelse return Inheritance.none(JReturn_69)) -% @as(i32, 2)))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '*') })) orelse return Inheritance.none(JReturn_69)) < @as(i32, 0))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '/') })) orelse return Inheritance.none(JReturn_69)) < @as(i32, 0))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '+') })) orelse return Inheritance.none(JReturn_69)) < @as(i32, 0))) and ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "indexOf", .{ @as(u16, '-') })) orelse return Inheritance.none(JReturn_69)) < @as(i32, 0)))) {
                return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx(Inheritance.call(self, "property", .{ expression })) orelse return Inheritance.none(JReturn_69)))) orelse return Inheritance.none(JReturn_69))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_69); }), "doubleValue", .{  });
            }
            return Inheritance.callSuper(&self.base, "number", .{ expression });
        }
        

        pub fn paintColor(self: *Self1, drawing: ?*GDPrimitiveDrawing, color_: ?*String, alpha: i32) void {
            _ = &self;
            const first: i32 = (Inheritance.jx(Inheritance.call((color_ orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, ';') })) orelse return);
            const last: i32 = (Inheritance.jx(Inheritance.call((color_ orelse { Inheritance.raiseNull(); return; }), "lastIndexOf", .{ @as(u16, ';') })) orelse return);
            const rgb: i32 = ((((Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(color_.?.substring2(0, first)) orelse return), 10)) orelse return) *% @as(i32, 65536)) +% ((Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(color_.?.substring2((first +% @as(i32, 1)), last)) orelse return), 10)) orelse return) *% @as(i32, 256))) +% (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(Inheritance.call((color_ orelse { Inheritance.raiseNull(); return; }), "substring", .{ (last +% @as(i32, 1)) })) orelse return), 10)) orelse return));
            _ = jcall_N109301: { const jcall_N109301_jo = drawing; const jcall_N109301_ja = .{ (Inheritance.jx(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).createInstanceA((alpha << 24), rgb)) orelse return) }; break :jcall_N109301 (jcall_N109301_jo orelse { Inheritance.raiseNull(); return; }).addFillColor(jcall_N109301_ja[0]); };
        }
        

        // throws Exception
        pub fn draw(self: *Self1, kind: ?*String, args: []?*String) void {
            const drawing: ?*GDPrimitiveDrawing = Inheritance.upcast(?*GDPrimitiveDrawing, (Inheritance.jx(Inheritance.cast(?*GDPrimitiveDrawing, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(args, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "primitiveDrawing").*))) orelse return));
            {
                const jselector_72 = kind;
                const jcase_72: usize = if (Object.equals(Object.of(jselector_72), String.literal("FillOpacity"))) 0 else if (Object.equals(Object.of(jselector_72), String.literal("OutlineOpacity"))) 1 else if (Object.equals(Object.of(jselector_72), String.literal("OutlineSize"))) 2 else if (Object.equals(Object.of(jselector_72), String.literal("FillColor"))) 3 else if (Object.equals(Object.of(jselector_72), String.literal("OutlineColor"))) 4 else if (Object.equals(Object.of(jselector_72), String.literal("Rectangle"))) 5 else if (Object.equals(Object.of(jselector_72), String.literal("Circle"))) 6 else 7;
                if (jcase_72 == 0) {
                    self.opacity = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 2) orelse return).*) })) orelse return));
                    return;
                }
                if (jcase_72 == 1) {
                    self.outlineOpacity = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 2) orelse return).*) })) orelse return));
                    return;
                }
                if (jcase_72 == 2) {
                    self.outlineWidth = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 2) orelse return).*) })) orelse return));
                    return;
                }
                if (jcase_72 == 3) {
                    JavaRc.store(&self.fillColor, Inheritance.upcast(@TypeOf(self.fillColor), (Inheritance.jx(Inheritance.call(self, "color", .{ JavaRc.rd((Inheritance.at(args, 1) orelse return).*) })) orelse return)));
                    return;
                }
                if (jcase_72 == 4) {
                    JavaRc.store(&self.outlineColor, Inheritance.upcast(@TypeOf(self.outlineColor), (Inheritance.jx(Inheritance.call(self, "color", .{ JavaRc.rd((Inheritance.at(args, 1) orelse return).*) })) orelse return)));
                    return;
                }
                if (jcase_72 == 5) {
                    const x: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 1) orelse return).*) })) orelse return));
                    const y: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 2) orelse return).*) })) orelse return));
                    const right: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 3) orelse return).*) })) orelse return));
                    const bottom: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 4) orelse return).*) })) orelse return));
                    const border: i32 = self.outlineWidth;
                    if ((border > @as(i32, 0))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "paintColor", .{ drawing, JavaRc.rd(self.outlineColor), self.outlineOpacity })) orelse return);
                        _ = (Inheritance.jx((drawing orelse { Inheritance.raiseNull(); return; }).addFillRectangle(x, y, right, bottom)) orelse return);
                    }
                    _ = (Inheritance.jx(Inheritance.call(self, "paintColor", .{ drawing, JavaRc.rd(self.fillColor), self.opacity })) orelse return);
                    _ = (Inheritance.jx((drawing orelse { Inheritance.raiseNull(); return; }).addFillRectangle((x +% border), (y +% border), (right -% border), (bottom -% border))) orelse return);
                    return;
                }
                if (jcase_72 == 6) {
                    const cx: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 1) orelse return).*) })) orelse return));
                    const cy: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 2) orelse return).*) })) orelse return));
                    const radius: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(args, 3) orelse return).*) })) orelse return));
                    _ = (Inheritance.jx(Inheritance.call(self, "paintColor", .{ drawing, JavaRc.rd(self.fillColor), self.opacity })) orelse return);
                    {
                        var row: i32 = (-%radius);
                        while ((row <= radius)) : (row +%= 1) {
                        const jrcl_N111243 = JavaRc.enter(); defer JavaRc.leave(jrcl_N111243);
                        const chord: i32 = Inheritance.toInteger(i32, @sqrt(((@as(f64, @floatFromInt(radius)) * @as(f64, @floatFromInt(radius))) - (@as(f64, @floatFromInt(row)) * @as(f64, @floatFromInt(row))))));
                        _ = (Inheritance.jx((drawing orelse { Inheritance.raiseNull(); return; }).addFillRectangle((cx -% chord), (cy +% row), ((cx +% chord) +% @as(i32, 1)), ((cy +% row) +% @as(i32, 1)))) orelse return);
                        }
                    }
                    return;
                }
                if (jcase_72 == 7) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.plus(String.literal("Primitive drawing "), kind) })) orelse return)); return; }
                }
                unreachable;
            }
        }
        

        // throws Exception
        pub fn color(self: *Self1, arg: ?*String) ?*String {
            const JReturn_74 = ?*String;
            return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_74); }), "contains", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_74))) (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call(self, "property", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_74); }), "replace", .{ String.literal("::this.gdUtil."), String.literal("::") })) orelse return Inheritance.none(JReturn_74)) })) orelse return Inheritance.none(JReturn_74)))) orelse return Inheritance.none(JReturn_74)) else (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_74))));
        }
        

        // throws Exception
        pub fn action(self: *Self1, @"type": ?*String, inverted: bool, parameters: []?*String) void {
            _ = inverted;
            @setEvalBranchQuota(9568);
            if (self.receiverDeleted) {
                return;
            }
            {
                const jselector_76 = @"type";
                const jcase_76: usize = if (Object.equals(Object.of(jselector_76), String.literal("PlayingCard::PlayingCard::SetCardId"))) 0 else if (Object.equals(Object.of(jselector_76), String.literal("Tween::TweenBehavior::AddObjectWidthTween2")) or Object.equals(Object.of(jselector_76), String.literal("Tween::TweenBehavior::AddObjectHeightTween2"))) 1 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::ChangeColor"))) 2 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::ShowShadow"))) 3 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::SetOutline"))) 4 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::SetShadow"))) 5 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::Text::SetFontSize"))) 6 else if (Object.equals(Object.of(jselector_76), String.literal("TextObject::String"))) 7 else if (Object.equals(Object.of(jselector_76), String.literal("TiledSpriteObject::Opacity")) or Object.equals(Object.of(jselector_76), String.literal("SetX")) or Object.equals(Object.of(jselector_76), String.literal("SetY"))) 8 else if (Object.equals(Object.of(jselector_76), String.literal("RotateTowardAngle"))) 9 else if (Object.equals(Object.of(jselector_76), String.literal("SetAngle"))) 10 else if (Object.equals(Object.of(jselector_76), String.literal("AddForceTowardPosition")) or Object.equals(Object.of(jselector_76), String.literal("RotateTowardPosition"))) 11 else if (Object.equals(Object.of(jselector_76), String.literal("AddForceAL"))) 12 else if (Object.equals(Object.of(jselector_76), String.literal("ClearForces")) or Object.equals(Object.of(jselector_76), String.literal("Arreter"))) 13 else if (Object.equals(Object.of(jselector_76), String.literal("SetNumberVariable"))) 14 else if (Object.equals(Object.of(jselector_76), String.literal("SetBooleanVariable"))) 15 else if (Object.equals(Object.of(jselector_76), String.literal("SetStringVariable"))) 16 else if (Object.equals(Object.of(jselector_76), String.literal("PlaySound"))) 17 else if (Object.equals(Object.of(jselector_76), String.literal("SceneVariablePushNumber")) or Object.equals(Object.of(jselector_76), String.literal("SceneVariableRemoveAt")) or Object.equals(Object.of(jselector_76), String.literal("GlobalVariableRemoveAt")) or Object.equals(Object.of(jselector_76), String.literal("GlobalVariablePushString")) or Object.equals(Object.of(jselector_76), String.literal("PushStringToObjectVariable")) or Object.equals(Object.of(jselector_76), String.literal("CopyVariableToArgument")) or Object.equals(Object.of(jselector_76), String.literal("CopyVariableToArgument2")) or Object.equals(Object.of(jselector_76), String.literal("CopyArgumentToVariable")) or Object.equals(Object.of(jselector_76), String.literal("CopyArgumentToVariable2")) or Object.equals(Object.of(jselector_76), String.literal("SetZOrder")) or Object.equals(Object.of(jselector_76), String.literal("VariableRemoveChild"))) 18 else if (Object.equals(Object.of(jselector_76), String.literal("ResetTimer"))) 19 else if (Object.equals(Object.of(jselector_76), String.literal("RemoveTimer"))) 20 else if (Object.equals(Object.of(jselector_76), String.literal("ModVarGlobal"))) 21 else if (Object.equals(Object.of(jselector_76), String.literal("ModVarGlobalTxt"))) 22 else if (Object.equals(Object.of(jselector_76), String.literal("SetGlobalVariableAsBoolean"))) 23 else if (Object.equals(Object.of(jselector_76), String.literal("ResetObjectTimer"))) 24 else if (Object.equals(Object.of(jselector_76), String.literal("RemoveObjectTimer"))) 25 else if (Object.equals(Object.of(jselector_76), String.literal("SetReturnBoolean"))) 26 else if (Object.equals(Object.of(jselector_76), String.literal("SetReturnString"))) 27 else if (Object.equals(Object.of(jselector_76), String.literal("EnableEffect")) or Object.equals(Object.of(jselector_76), String.literal("SetEffectStringParameter"))) 28 else if (Object.equals(Object.of(jselector_76), String.literal("SetSceneVariableAsBoolean"))) 29 else if (Object.equals(Object.of(jselector_76), String.literal("Create"))) 30 else if (Object.equals(Object.of(jselector_76), String.literal("ChangeWidth")) or Object.equals(Object.of(jselector_76), String.literal("ChangeHeight"))) 31 else if (Object.equals(Object.of(jselector_76), String.literal("Delete"))) 32 else if (Object.equals(Object.of(jselector_76), String.literal("TopDownMovementBehavior::SimulateLeftKey")) or Object.equals(Object.of(jselector_76), String.literal("TopDownMovementBehavior::SimulateRightKey")) or Object.equals(Object.of(jselector_76), String.literal("TopDownMovementBehavior::SimulateUpKey")) or Object.equals(Object.of(jselector_76), String.literal("TopDownMovementBehavior::SimulateDownKey"))) 33 else if (Object.equals(Object.of(jselector_76), String.literal("PlatformBehavior::SimulateRightKey")) or Object.equals(Object.of(jselector_76), String.literal("PlatformBehavior::SimulateLeftKey"))) 34 else if (Object.equals(Object.of(jselector_76), String.literal("PlatformBehavior::MaxSpeed"))) 35 else if (Object.equals(Object.of(jselector_76), String.literal("PlatformBehavior::IgnoreDefaultControls"))) 36 else if (Object.equals(Object.of(jselector_76), String.literal("PlatformBehavior::ChangePlatformType"))) 37 else if (Object.equals(Object.of(jselector_76), String.literal("SetBooleanObjectVariable")) or Object.equals(Object.of(jselector_76), String.literal("SetObjectVariableAsBoolean"))) 38 else if (Object.equals(Object.of(jselector_76), String.literal("SeparateFromObjects"))) 39 else if (Object.equals(Object.of(jselector_76), String.literal("SetStringObjectVariable"))) 40 else if (Object.equals(Object.of(jselector_76), String.literal("SetNumberObjectVariable")) or Object.equals(Object.of(jselector_76), String.literal("ModVarObjet"))) 41 else 42;
                if (jcase_76 == 0) {
                    _ = (Inheritance.jx(Inheritance.call(self, "setCardId", .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) })) orelse return);
                    return;
                }
                if (jcase_76 == 1) {
                    _ = (Inheritance.jx(jcall_N112353: { const jcall_N112353_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "tweens").*); const jcall_N112353_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("WidthTween2") })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 4) orelse return).*) })) orelse return), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "state").*) orelse { Inheritance.raiseNull(); return; }).sceneTime()) orelse return), Inheritance.toInteger(i64, ((@as(f64, @floatFromInt(@as(i32, 1000))) * (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 5) orelse return).*) })) orelse return)))), (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 6) orelse return).*) })) orelse return) }; break :jcall_N112353 (jcall_N112353_jo orelse { Inheritance.raiseNull(); return; }).startSize(jcall_N112353_ja[0], jcall_N112353_ja[1], jcall_N112353_ja[2], jcall_N112353_ja[3], jcall_N112353_ja[4], jcall_N112353_ja[5], jcall_N112353_ja[6], jcall_N112353_ja[7]); }) orelse return);
                    return;
                }
                if (jcase_76 == 2) {
                    _ = value_N112779: { const value_N112779_jo = (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }).textStyle()) orelse return); const value_N112779_jv = (Inheritance.jx(GDRichText.rgb((Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return); Inheritance.fieldPointer((value_N112779_jo orelse { Inheritance.raiseNull(); return; }), "color").* = value_N112779_jv; break :value_N112779 {}; };
                    return;
                }
                if (jcase_76 == 3) {
                    _ = value_N112952: { const value_N112952_jo = (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }).textStyle()) orelse return); const value_N112952_jv = ((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) or (Inheritance.jx((if (JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*)) |value_N113079| std.ascii.eqlIgnoreCase(value_N113079.bytes, "true") else false)) orelse return)); Inheritance.fieldPointer((value_N112952_jo orelse { Inheritance.raiseNull(); return; }), "shadow").* = value_N112952_jv; break :value_N112952 {}; };
                    return;
                }
                if (jcase_76 == 4) {
                    const outline: ?*GDRichText = Inheritance.upcast(?*GDRichText, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }).textStyle()) orelse return));
                    _ = value_N113248: { const value_N113248_jo = outline; const value_N113248_jv = (Inheritance.jx(GDRichText.rgb((Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return); Inheritance.fieldPointer((value_N113248_jo orelse { Inheritance.raiseNull(); return; }), "outline").* = value_N113248_jv; break :value_N113248 {}; };
                    _ = value_N113350: { const value_N113350_jo = outline; const value_N113350_jv = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return)); Inheritance.fieldPointer((value_N113350_jo orelse { Inheritance.raiseNull(); return; }), "outlineWidth").* = value_N113350_jv; break :value_N113350 {}; };
                    return;
                }
                if (jcase_76 == 5) {
                    const shadow: ?*GDRichText = Inheritance.upcast(?*GDRichText, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }).textStyle()) orelse return));
                    _ = value_N113553: { const value_N113553_jo = shadow; const value_N113553_jv = (Inheritance.jx(GDRichText.rgb((Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return); Inheritance.fieldPointer((value_N113553_jo orelse { Inheritance.raiseNull(); return; }), "shadowColor").* = value_N113553_jv; break :value_N113553 {}; };
                    _ = value_N113655: { const value_N113655_jo = shadow; const value_N113655_jv = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return)); Inheritance.fieldPointer((value_N113655_jo orelse { Inheritance.raiseNull(); return; }), "distance").* = value_N113655_jv; break :value_N113655 {}; };
                    _ = value_N113741: { const value_N113741_jo = shadow; const value_N113741_jv = (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 4) orelse return).*) })) orelse return); Inheritance.fieldPointer((value_N113741_jo orelse { Inheritance.raiseNull(); return; }), "direction").* = value_N113741_jv; break :value_N113741 {}; };
                    return;
                }
                if (jcase_76 == 6) {
                    _ = value_N113838: { const value_N113838_jo = (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }).textStyle()) orelse return); const value_N113838_jv = Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return))); Inheritance.fieldPointer((value_N113838_jo orelse { Inheritance.raiseNull(); return; }), "size").* = value_N113838_jv; break :value_N113838 {}; };
                    return;
                }
                if (jcase_76 == 7) {
                    const label: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    const content: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return));
                    _ = (Inheritance.jx(jcall_N114185: { const jcall_N114185_jo = label; const jcall_N114185_ja = .{ (if ((Inheritance.jx(Inheritance.call(String.literal("+").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return)) String.plus((Inheritance.jx((label orelse { Inheritance.raiseNull(); return; }).Text()) orelse return), content) else content) }; break :jcall_N114185 Inheritance.call((jcall_N114185_jo orelse { Inheritance.raiseNull(); return; }), "setText", jcall_N114185_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 8) {
                    const eventAction: ?*String = Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("SetX") })) orelse return)) String.literal("MettreX") else (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("SetY") })) orelse return)) String.literal("MettreY") else (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("TiledSpriteObject::Opacity") })) orelse return)) String.literal("Opacity") else @"type"))));
                    const actionArgs: []?*String = (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ parameters, (Inheritance.arrayLength(parameters) orelse return) })) orelse return);
                    if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("SetX") })) orelse return) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("SetY") })) orelse return))) {
                        _ = value_N114716: { const value_N114716_ja = actionArgs; const value_N114716_ji = 2; const value_N114716_jv = Inheritance.upcast(@TypeOf(value_N114716_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(actionArgs, 2) orelse return).*), (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return))) orelse return))); JavaRc.store(&(Inheritance.at(value_N114716_ja, value_N114716_ji) orelse return).*, value_N114716_jv); break :value_N114716 {}; };
                    }
                    const action_: ?*GDInstruction = (Inheritance.jx(GDInstruction.create6(JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), JavaRc.rd(Inheritance.fieldPointer(self, "game").*), array_N114886: { const array_N114886_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(0)) catch unreachable; @memset(array_N114886_array, null); break :array_N114886 array_N114886_array; }, eventAction, false, actionArgs)) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((action_ orelse { Inheritance.raiseNull(); return; }).base.arguments) orelse { Inheritance.raiseNull(); return; }), "putAll", .{ JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) })) orelse return);
                    _ = (Inheritance.jx((action_ orelse { Inheritance.raiseNull(); return; }).execute()) orelse return);
                    return;
                }
                if (jcase_76 == 9) {
                    const turning: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    const difference: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ ((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((turning orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))), 360.0 });
                    const speedLimit: f64 = Inheritance.abs((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return));
                    const maxTurn: f64 = (if ((speedLimit == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 180))) else (speedLimit * (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return; }).TimeDelta()) orelse return)));
                    _ = (Inheritance.jx(jcall_N115515: { const jcall_N115515_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "eventForces").*); const jcall_N115515_ja = .{ turning, Inheritance.larger(f64, (-maxTurn), Inheritance.smaller(f64, maxTurn, difference)) }; break :jcall_N115515 (jcall_N115515_jo orelse { Inheritance.raiseNull(); return; }).rotate(jcall_N115515_ja[0], jcall_N115515_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 10) {
                    const rotated: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    _ = (Inheritance.jx(jcall_N115760: { const jcall_N115760_jo = JavaRc.rd(Inheritance.fieldPointer((rotated orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N115760_ja = .{ Inheritance.number(i16, Inheritance.rounded(i64, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return))), rotated }; break :jcall_N115760 (jcall_N115760_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N115760_ja[0], jcall_N115760_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 11) {
                    const aimed: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    const dx: f64 = ((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((aimed orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return))));
                    const dy: f64 = ((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((aimed orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return))));
                    if (((dx == @as(f64, @floatFromInt(@as(i32, 0)))) and (dy == @as(f64, @floatFromInt(@as(i32, 0)))))) {
                        return;
                    }
                    const direction: f64 = std.math.radiansToDegrees(std.math.atan2(dy, dx));
                    if ((Inheritance.jx(Inheritance.call(String.literal("AddForceTowardPosition").?, "equals", .{ @"type" })) orelse return)) {
                        _ = (Inheritance.jx(jcall_N117032: { const jcall_N117032_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "eventForces").*); const jcall_N117032_ja = .{ aimed, direction, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return) }; break :jcall_N117032 (jcall_N117032_jo orelse { Inheritance.raiseNull(); return; }).add(jcall_N117032_ja[0], jcall_N117032_ja[1], jcall_N117032_ja[2]); }) orelse return);
                    } else {
                        const current: f64 = @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((aimed orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)));
                        const speed: f64 = Inheritance.abs((Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return));
                        const limit: f64 = (if ((speed == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 180))) else (speed * (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "util").*) orelse { Inheritance.raiseNull(); return; }).TimeDelta()) orelse return)));
                        const turn: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ (direction - current), @as(f64, @floatFromInt(@as(i32, 360))) });
                        _ = (Inheritance.jx(jcall_N116835: { const jcall_N116835_jo = JavaRc.rd(Inheritance.fieldPointer((aimed orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N116835_ja = .{ Inheritance.number(i16, Inheritance.rounded(i64, (current + Inheritance.larger(f64, (-limit), Inheritance.smaller(f64, limit, turn))))), aimed }; break :jcall_N116835 (jcall_N116835_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N116835_ja[0], jcall_N116835_ja[1]); }) orelse return);
                    }
                    return;
                }
                if (jcase_76 == 12) {
                    _ = (Inheritance.jx(jcall_N117169: { const jcall_N117169_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "eventForces").*); const jcall_N117169_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) }; break :jcall_N117169 (jcall_N117169_jo orelse { Inheritance.raiseNull(); return; }).add(jcall_N117169_ja[0], jcall_N117169_ja[1], jcall_N117169_ja[2]); }) orelse return);
                    return;
                }
                if (jcase_76 == 13) {
                    _ = (Inheritance.jx(jcall_N117386: { const jcall_N117386_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "eventForces").*); const jcall_N117386_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) }; break :jcall_N117386 (jcall_N117386_jo orelse { Inheritance.raiseNull(); return; }).stop(jcall_N117386_ja[0]); }) orelse return);
                    return;
                }
                if (jcase_76 == 14) {
                    if ((Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)) {
                        _ = (Inheritance.jx(Inheritance.call(self, "assign", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "fieldPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return);
                        return;
                    }
                    _ = (Inheritance.jx(Inheritance.call(self, "assign", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return);
                    return;
                }
                if (jcase_76 == 15) {
                    if ((Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)) {
                        _ = (Inheritance.jx(jcall_N117878: { const jcall_N117878_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N117878_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "fieldPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) }; break :jcall_N117878 Inheritance.call((jcall_N117878_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N117878_ja); }) orelse return);
                        return;
                    }
                    
                }
                if (jcase_76 == 16) {
                    if ((!(Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) and (Inheritance.jx(Inheritance.call(String.literal("=").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) {
                        _ = (Inheritance.jx(jcall_N118180: { const jcall_N118180_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N118180_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) }; break :jcall_N118180 Inheritance.call((jcall_N118180_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N118180_ja); }) orelse return);
                        return;
                    }
                    if ((Inheritance.jx(Inheritance.call(self, "hasBehaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)) {
                        const prefix: ?*String = Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call(String.literal("+").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return)) (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call(self, "behaviorField", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return))) orelse return) else String.literal("")));
                        _ = (Inheritance.jx(jcall_N118535: { const jcall_N118535_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N118535_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ String.literal("Object") })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Inheritance.call(self, "fieldPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), String.plus(prefix, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return)) }; break :jcall_N118535 Inheritance.call((jcall_N118535_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N118535_ja); }) orelse return);
                        return;
                    }
                    
                }
                if (jcase_76 == 17) {
                    _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "game").*) orelse { Inheritance.raiseNull(); return; }).playExtensionSound(JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*))) orelse return);
                    return;
                }
                if (jcase_76 == 18) {
                    const operation: ?*String = Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call(String.literal("CopyArgumentToVariable").?, "equals", .{ @"type" })) orelse return)) String.literal("CopyArgumentToVariable2") else @"type"));
                    const copyOut: bool = ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("CopyVariableToArgument") })) orelse return) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("CopyVariableToArgument2") })) orelse return));
                    const operands: []?*String = (if (copyOut) Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*)), Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return)) }) else parameters);
                    const instruction: ?*GDInstruction = (Inheritance.jx(GDInstruction.create6(JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), JavaRc.rd(Inheritance.fieldPointer(self, "game").*), array_N119393: { const array_N119393_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(0)) catch unreachable; @memset(array_N119393_array, null); break :array_N119393 array_N119393_array; }, operation, false, operands)) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return; }).base.arguments) orelse { Inheritance.raiseNull(); return; }), "putAll", .{ JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) })) orelse return);
                    _ = (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return; }).execute()) orelse return);
                    return;
                }
                if (jcase_76 == 19) {
                    _ = (Inheritance.jx(jcall_N119574: { const jcall_N119574_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N119574_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) }; break :jcall_N119574 (jcall_N119574_jo orelse { Inheritance.raiseNull(); return; }).resetTimer(jcall_N119574_ja[0]); }) orelse return);
                    return;
                }
                if (jcase_76 == 20) {
                    _ = (Inheritance.jx(jcall_N119677: { const jcall_N119677_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N119677_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) }; break :jcall_N119677 (jcall_N119677_jo orelse { Inheritance.raiseNull(); return; }).removeTimer(jcall_N119677_ja[0]); }) orelse return);
                    return;
                }
                if (jcase_76 == 21) {
                    _ = (Inheritance.jx(Inheritance.call(self, "assign", .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return);
                    return;
                }
                if (jcase_76 == 22) {
                    {
                        const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                        const before: ?*String = Inheritance.upcast(?*String, (if (((Inheritance.jx(Inheritance.call(String.literal("+").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "has", .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), path })) orelse return))) (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), path })) orelse return)))) orelse return) else String.literal("")));
                        _ = (Inheritance.jx(jcall_N120239: { const jcall_N120239_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N120239_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), path, String.plus(before, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return)) }; break :jcall_N120239 Inheritance.call((jcall_N120239_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N120239_ja); }) orelse return);
                        return;
                    }
                }
                if (jcase_76 == 23) {
                    _ = (Inheritance.jx(jcall_N120383: { const jcall_N120383_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N120383_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "game").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) }; break :jcall_N120383 Inheritance.call((jcall_N120383_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N120383_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 24) {
                    _ = (Inheritance.jx(jcall_N120544: { const jcall_N120544_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N120544_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) }; break :jcall_N120544 (jcall_N120544_jo orelse { Inheritance.raiseNull(); return; }).resetObjectTimer(jcall_N120544_ja[0], jcall_N120544_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 25) {
                    _ = (Inheritance.jx(jcall_N120691: { const jcall_N120691_jo = JavaRc.rd(Inheritance.fieldPointer(self, "state").*); const jcall_N120691_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return) }; break :jcall_N120691 (jcall_N120691_jo orelse { Inheritance.raiseNull(); return; }).removeObjectTimer(jcall_N120691_ja[0], jcall_N120691_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 26) {
                    JavaRc.store(&self.returned, Inheritance.upcast(@TypeOf(self.returned), Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)))));
                    self.hasReturn = true;
                    return;
                }
                if (jcase_76 == 27) {
                    JavaRc.store(&self.returned, Inheritance.upcast(@TypeOf(self.returned), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)));
                    self.hasReturn = true;
                    return;
                }
                if (jcase_76 == 28) {
                    const effect: ?*GDInstruction = (Inheritance.jx(GDInstruction.create6(JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), JavaRc.rd(Inheritance.fieldPointer(self, "game").*), array_N121167: { const array_N121167_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(0)) catch unreachable; @memset(array_N121167_array, null); break :array_N121167 array_N121167_array; }, @"type", false, parameters)) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((effect orelse { Inheritance.raiseNull(); return; }).base.arguments) orelse { Inheritance.raiseNull(); return; }), "putAll", .{ JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) })) orelse return);
                    _ = (Inheritance.jx((effect orelse { Inheritance.raiseNull(); return; }).execute()) orelse return);
                    return;
                }
                if (jcase_76 == 29) {
                    _ = (Inheritance.jx(jcall_N121348: { const jcall_N121348_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N121348_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "scene").*), (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) }; break :jcall_N121348 Inheritance.call((jcall_N121348_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N121348_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 30) {
                    const name: ?*String = Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*));
                    if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
                        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("No creation binding for "), name) })) orelse return)); return; }
                    }
                    const created: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N121690: { const jcall_N121690_jo = Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.factories) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)); const jcall_N121690_ja = .{ JavaRc.rd(Inheritance.fieldPointer(self, "state").*), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return)), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return)), (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 4) orelse return).*) })) orelse return) }; break :jcall_N121690 Inheritance.call((jcall_N121690_jo orelse { Inheritance.raiseNull(); return; }), "create_Method", jcall_N121690_ja); }) orelse return));
                    _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "layers", .{ name })) orelse return) orelse { Inheritance.raiseNull(); return; }), "add", .{ created })) orelse return);
                    _ = (Inheritance.jx(Inheritance.call(self, "select", .{ name, created })) orelse return);
                    return;
                }
                if (jcase_76 == 31) {
                    const target_: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    const size: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return));
                    if (!(Inheritance.jx(Inheritance.call(String.literal("=").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return)) {
                        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.plus(String.plus(@"type", String.literal(" ")), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*)) })) orelse return)); return; }
                    }
                    _ = (Inheritance.jx(jcall_N122379: { const jcall_N122379_jo = JavaRc.rd(Inheritance.fieldPointer((target_ orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N122379_ja = .{ (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("ChangeWidth") })) orelse return)) size else Inheritance.fieldPointer((Inheritance.fieldPointer((target_ orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("ChangeHeight") })) orelse return)) size else Inheritance.fieldPointer((Inheritance.fieldPointer((target_ orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*) }; break :jcall_N122379 (jcall_N122379_jo orelse { Inheritance.raiseNull(); return; }).updateSize(jcall_N122379_ja[0], jcall_N122379_ja[1]); }) orelse return);
                    _ = (Inheritance.jx((target_ orelse { Inheritance.raiseNull(); return; }).updateSize()) orelse return);
                    return;
                }
                if (jcase_76 == 32) {
                    for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "layers", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return))) orelse return)) |anyType| {
                        const jrcl_N122629 = JavaRc.enter(); defer JavaRc.leave(jrcl_N122629);
                        _ = JavaRc.rd(anyType);
                        if (!(Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                            _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setDestroyed(true)) orelse return);
                        }
                    }
                    _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "layers", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
                    if (((Inheritance.jx(Inheritance.call(String.literal("Object").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ String.literal("Behavior") })) orelse return))) {
                        self.receiverDeleted = true;
                    }
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "remove", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return);
                    return;
                }
                if (jcase_76 == 33) {
                    _ = (Inheritance.jx(jcall_N123117: { const jcall_N123117_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "topDown").*); const jcall_N123117_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(@"type".?.substring2(((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ String.literal("::Simulate") })) orelse return) +% @as(i32, 10)), ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) -% @as(i32, 3)))) orelse return) }; break :jcall_N123117 (jcall_N123117_jo orelse { Inheritance.raiseNull(); return; }).control(jcall_N123117_ja[0], jcall_N123117_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 34) {
                    _ = (Inheritance.jx(jcall_N123350: { const jcall_N123350_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "platforms").*); const jcall_N123350_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("RightKey") })) orelse return)) String.literal("Right") else String.literal("Left")) }; break :jcall_N123350 Inheritance.call((jcall_N123350_jo orelse { Inheritance.raiseNull(); return; }), "control", jcall_N123350_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 35) {
                    _ = (Inheritance.jx(jcall_N123510: { const jcall_N123510_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "platforms").*); const jcall_N123510_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return) }; break :jcall_N123510 (jcall_N123510_jo orelse { Inheritance.raiseNull(); return; }).setMaximumSpeed(jcall_N123510_ja[0], jcall_N123510_ja[1]); }) orelse return);
                    return;
                }
                if (jcase_76 == 36) {
                    _ = (Inheritance.jx(jcall_N123668: { const jcall_N123668_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "platforms").*); const jcall_N123668_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) }; break :jcall_N123668 Inheritance.call((jcall_N123668_jo orelse { Inheritance.raiseNull(); return; }), "ignoreControls", jcall_N123668_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 37) {
                    _ = (Inheritance.jx(jcall_N123823: { const jcall_N123823_jo = JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "state").* orelse { Inheritance.raiseNull(); return; }), "platforms").*); const jcall_N123823_ja = .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), (Inheritance.jx(Inheritance.call(String.literal("Jumpthru").?, "equals", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) })) orelse return) }; break :jcall_N123823 Inheritance.call((jcall_N123823_jo orelse { Inheritance.raiseNull(); return; }), "jumpThrough", jcall_N123823_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 38) {
                    _ = (Inheritance.jx(jcall_N124014: { const jcall_N124014_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N124014_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return))) }; break :jcall_N124014 Inheritance.call((jcall_N124014_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N124014_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 39) {
                    for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "layers", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return)) |other| {
                        const jrcl_N124191 = JavaRc.enter(); defer JavaRc.leave(jrcl_N124191);
                        _ = JavaRc.rd(other);
                        _ = (Inheritance.jx(Inheritance.call(self, "separate", .{ (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return), other })) orelse return);
                    }
                    return;
                }
                if (jcase_76 == 40) {
                    const ownerLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return));
                    const fieldName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "indexedPath", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return));
                    const prefix: ?*String = Inheritance.upcast(?*String, (if (((Inheritance.jx(Inheritance.call(String.literal("+").?, "equals", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((ownerLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), fieldName })) orelse return))) (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((ownerLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), fieldName })) orelse return))) orelse return) else String.literal("")));
                    _ = (Inheritance.jx(jcall_N124789: { const jcall_N124789_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N124789_ja = .{ JavaRc.rd(Inheritance.fieldPointer((ownerLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), fieldName, String.plus(prefix, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return)) }; break :jcall_N124789 Inheritance.call((jcall_N124789_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N124789_ja); }) orelse return);
                    return;
                }
                if (jcase_76 == 41) {
                    _ = (Inheritance.jx(Inheritance.call(self, "assign", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return);
                    return;
                }
                if (jcase_76 == 42) {
                    
                }
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("PrimitiveDrawing::") })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(self, "draw", .{ (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("PrimitiveDrawing::").?, "length", .{  })) orelse return) })) orelse return), parameters })) orelse return);
                return;
            }
            if (((((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Montre") })) orelse return) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Cache") })) orelse return)) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Show") })) orelse return)) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Hide") })) orelse return))) {
                _ = (Inheritance.jx(jcall_N125398: { const jcall_N125398_jo = (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return); const jcall_N125398_ja = .{ ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Montre") })) orelse return) or (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Show") })) orelse return)) }; break :jcall_N125398 Inheritance.call((jcall_N125398_jo orelse { Inheritance.raiseNull(); return; }), "setVisible", jcall_N125398_ja); }) orelse return);
                return;
            }
            const separator: i32 = (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "lastIndexOf", .{ String.literal("::") })) orelse return);
            if ((separator > @as(i32, 0))) {
                const member: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "substring", .{ (separator +% @as(i32, 2)) })) orelse return));
                if (((Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("SetProperty") })) orelse return) and ((Inheritance.arrayLength(parameters) orelse return) == @as(i32, 3)))) {
                    const behavior: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return));
                    const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ behavior, (Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return; }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("SetProperty").?, "length", .{  })) orelse return) })) orelse return) })) orelse return));
                    _ = (Inheritance.jx(jcall_N126040: { const jcall_N126040_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N126040_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*), path, Inheritance.box(@as(bool, (Inheritance.jx(Inheritance.call(self, "truth", .{ JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) })) orelse return))) }; break :jcall_N126040 Inheritance.call((jcall_N126040_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N126040_ja); }) orelse return);
                    return;
                }
                if (((Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("SetProperty") })) orelse return) and ((Inheritance.arrayLength(parameters) orelse return) == @as(i32, 4)))) {
                    const behavior: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "arguments").*) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*) })) orelse return))) orelse return));
                    const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "propertyPath", .{ behavior, (Inheritance.jx(Inheritance.call((member orelse { Inheritance.raiseNull(); return; }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("SetProperty").?, "length", .{  })) orelse return) })) orelse return) })) orelse return));
                    const owner: ?Object = Inheritance.upcast(?Object, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
                    if (Object.instanceOf(Object.of((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "variables").*) orelse { Inheritance.raiseNull(); return; }).get(owner, path)) orelse return)), String)) {
                        _ = (Inheritance.jx(jcall_N126782: { const jcall_N126782_jo = JavaRc.rd(Inheritance.fieldPointer(self, "variables").*); const jcall_N126782_ja = .{ owner, path, (Inheritance.jx(Inheritance.call(self, "text", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return) }; break :jcall_N126782 Inheritance.call((jcall_N126782_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N126782_ja); }) orelse return);
                    } else {
                        _ = (Inheritance.jx(Inheritance.call(self, "assign", .{ owner, path, JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*), JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return);
                    }
                    return;
                }
                if ((((Inheritance.arrayLength(parameters) orelse return) >= @as(i32, 4)) and (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(parameters, 2) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("=") })) orelse return))) {
                    const node: ?*GDNode = Inheritance.upcast(?*GDNode, (Inheritance.jx(jcall_N127000: { const jcall_N127000_jo = JavaRc.rd(Inheritance.fieldPointer(self, "game").*); const jcall_N127000_ja = .{ String.plus((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "replace", .{ String.literal("::"), String.literal("__") })) orelse return), String.literal("GDNode")), JavaRc.rd(self.registry) }; break :jcall_N127000 (jcall_N127000_jo orelse { Inheritance.raiseNull(); return; }).extensionNode(jcall_N127000_ja[0], jcall_N127000_ja[1]); }) orelse return));
                    const objects: []?Object = Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, self), Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(self, "target", .{ JavaRc.rd((Inheritance.at(parameters, 0) orelse return).*) })) orelse return)), Inheritance.upcast(?Object, JavaRc.rd((Inheritance.at(parameters, 1) orelse return).*)), Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((Inheritance.at(parameters, 3) orelse return).*) })) orelse return) })) orelse return)) });
                    _ = (Inheritance.jx(Inheritance.call((node orelse { Inheritance.raiseNull(); return; }), "processExtensionParams", .{ objects, array_N127341: { const array_N127341_array = Inheritance.allocateArray(i32, @intCast(4)) catch unreachable; @memset(array_N127341_array, 0); break :array_N127341 array_N127341_array; }, array_N127364: { const array_N127364_array = Inheritance.allocateArray(i64, @intCast(4)) catch unreachable; @memset(array_N127364_array, 0); break :array_N127364 array_N127364_array; }, array_N127387: { const array_N127387_array = Inheritance.allocateArray(f32, @intCast(4)) catch unreachable; @memset(array_N127387_array, 0.0); break :array_N127387 array_N127387_array; } })) orelse return);
                    return;
                }
            }
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.plus(JavaRc.rd(self.extension), String.literal("::")) })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(self, "dispatch", .{ @"type", parameters })) orelse return);
                return;
            }
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.plus(String.literal("Extension action "), @"type") })) orelse return)); return; }
        }
        

        // throws Exception
        pub fn setResult(self: *Self1, expression: ?*String) void {
            self.result = (Inheritance.jx(Inheritance.call(self, "number", .{ expression })) orelse return);
        }
    };
};

