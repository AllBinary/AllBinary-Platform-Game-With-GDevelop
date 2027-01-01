// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Array = @import("java/lang/reflect/Array.zig").Array;
const Field = @import("java/lang/reflect/Field.zig").Field;
const Modifier = @import("java/lang/reflect/Modifier.zig").Modifier;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Arrays = @import("java/util/Arrays.zig").Arrays;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Map = @import("java/util/Map.zig").Map;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDVariableNameUtil = @import("org/allbinary/game/canvas/GDVariableNameUtil.zig").GDVariableNameUtil;
const GDVariableNames = @import("org/allbinary/game/canvas/GDVariableNames.zig").GDVariableNames;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Short = @import("java/lang/Short.zig").Short;
const Character = @import("java/lang/Character.zig").Character;
const Float = @import("java/lang/Float.zig").Float;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;
const Class = @import("java/lang/Class.zig").Class;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

pub const GDInstructionVariables = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDInstructionVariables";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    dynamic: ?*WeakHashMap = null,
    fields: ?*HashMap = null,
    removed: ?Object = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.dynamic, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.fields, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.removed, (Inheritance.jx(Object.create()) orelse return));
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
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn field(self: *Self, owner: ?Object, key: ?*String) ?*Field {
        const JReturn_2 = ?*Field;
        const @"type": ?*anyopaque = Inheritance.upcast(?*anyopaque, (Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(owner).?.class)))) orelse return Inheritance.none(JReturn_2)));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.fields) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "containsKey", .{ @"type" })) orelse return Inheritance.none(JReturn_2))) {
            const names: ?*HashMap = (Inheritance.jx(HashMap.create()) orelse return Inheritance.none(JReturn_2));
            for ((Inheritance.notNull((Inheritance.jx(@import("java/lang/Class.zig").Class.getFields(@"type")) orelse return Inheritance.none(JReturn_2))) orelse return Inheritance.none(JReturn_2))) |field_| {
                const jrcl_N66310 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66310);
                _ = JavaRc.rd(field_);
                if (!(Inheritance.jx(Inheritance.callStatic(Modifier, "isStatic", .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getModifiers", .{  })) orelse return Inheritance.none(JReturn_2)) })) orelse return Inheritance.none(JReturn_2))) {
                    const previous: ?*Field = Inheritance.upcast(?*Field, Inheritance.cast(?*Field, (Inheritance.jx(jcall_N66400: { const jcall_N66400_jo = names; const jcall_N66400_ja = .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getName", .{  })) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N66400 Inheritance.call((jcall_N66400_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", jcall_N66400_ja); }) orelse return Inheritance.none(JReturn_2))));
                    if ((Object.isNull(previous) or (Inheritance.jx(jcall_N66499: { const jcall_N66499_jo = (Inheritance.jx(Inheritance.call((previous orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getDeclaringClass", .{  })) orelse return Inheritance.none(JReturn_2)); const jcall_N66499_ja = .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getDeclaringClass", .{  })) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N66499 Inheritance.call((jcall_N66499_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "isAssignableFrom", jcall_N66499_ja); }) orelse return Inheritance.none(JReturn_2)))) {
                        _ = Inheritance.cast(?*Field, (Inheritance.jx(jcall_N66567: { const jcall_N66567_jo = names; const jcall_N66567_ja = .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getName", .{  })) orelse return Inheritance.none(JReturn_2)), field_ }; break :jcall_N66567 Inheritance.call((jcall_N66567_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "put", jcall_N66567_ja); }) orelse return Inheritance.none(JReturn_2)));
                    }
                }
            }
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fields) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "put", .{ @"type", names })) orelse return Inheritance.none(JReturn_2)));
        }
        if ((!(Inheritance.jx(Inheritance.call((key orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_2)) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((key orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_2))))) orelse return Inheritance.none(JReturn_2)))) {
            return Inheritance.upcast(?*Field, Inheritance.cast(?*Field, Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fields) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ @"type" })) orelse return Inheritance.none(JReturn_2))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ String.plus(String.literal("_"), key) })));
        }
        return Inheritance.upcast(?*Field, Inheritance.cast(?*Field, Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fields) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ @"type" })) orelse return Inheritance.none(JReturn_2))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ key })));
    }
    

    // throws Exception
    pub fn get(self: *Self, owner: ?Object, path: ?*String) ?Object {
        const JReturn_4 = ?Object;
        if ((Object.isNull(owner) or Object.same(owner, JavaRc.rd(self.removed)))) {
            return Inheritance.upcast(?Object, JavaRc.rd(self.removed));
        }
        const dot: i32 = (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_4));
        if ((dot > @as(i32, 0))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, self.get((Inheritance.jx(self.get(owner, (Inheritance.jx(path.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4)), (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_4)))));
        }
        if ((((Inheritance.jx(Object.isArrayObject(Object.of(owner))) orelse return Inheritance.none(JReturn_4)) and !(Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_4))) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_4))))) orelse return Inheritance.none(JReturn_4)))) {
            const index: i32 = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(path, 10)) orelse return Inheritance.none(JReturn_4));
            if (((index >= @as(i32, 0)) and (index < (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ owner })) orelse return Inheritance.none(JReturn_4))))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.callStatic(Array, "get", .{ owner, index })));
            }
        }
        if (((((Object.instanceOf(Object.of(owner), ArrayList) or Object.instanceOf(Object.of(owner), BasicArrayList))) and !(Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_4))) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_4))))) orelse return Inheritance.none(JReturn_4)))) {
            const index: i32 = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(path, 10)) orelse return Inheritance.none(JReturn_4));
            if (Object.instanceOf(Object.of(owner), ArrayList)) {
                const list: ?*ArrayList = Inheritance.upcast(?*ArrayList, (Inheritance.jx(Inheritance.cast(?*ArrayList, owner)) orelse return Inheritance.none(JReturn_4)));
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (if ((index < (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "size", .{  })) orelse return Inheritance.none(JReturn_4)))) Inheritance.toObject((Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ index })) orelse return Inheritance.none(JReturn_4))) else Inheritance.toObject(JavaRc.rd(self.removed)))));
            }
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.cast(?*BasicArrayList, owner)) orelse return Inheritance.none(JReturn_4)));
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (if ((index < (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).size()) orelse return Inheritance.none(JReturn_4)))) Inheritance.toObject((Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).get(index)) orelse return Inheritance.none(JReturn_4))) else Inheritance.toObject(JavaRc.rd(self.removed)))));
        }
        if (Object.instanceOf(Object.of(owner), Map)) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Map, owner)) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ path })));
        }
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "containsKey", .{ owner })) orelse return Inheritance.none(JReturn_4)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ owner })) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "containsKey", .{ path })) orelse return Inheritance.none(JReturn_4)))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ owner })) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ path })));
        }
        const field_: ?*Field = Inheritance.upcast(?*Field, (Inheritance.jx(self.field(owner, path)) orelse return Inheritance.none(JReturn_4)));
        if (Object.isNull(field_)) {
            if (Object.instanceOf(Object.of(owner), GDVariableNames)) {
                const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*GDVariableNames, owner)) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getVariableByName", .{ path })) orelse return Inheritance.none(JReturn_4)));
                if (!Object.same(value, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDVariableNameUtil.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "NOT_FOUND").*))) {
                    return Inheritance.upcast(?Object, value);
                }
            }
            return Inheritance.upcast(?Object, JavaRc.rd(self.removed));
        }
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ owner })));
    }
    

    // throws Exception
    pub fn has(self: *Self, owner: ?Object, path: ?*String) bool {
        const JReturn_5 = bool;
        if (((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_5)) > @as(i32, 0))) {
            const dot: i32 = (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_5));
            return ((Inheritance.jx(self.has(owner, (Inheritance.jx(path.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)) and (Inheritance.jx(self.has((Inheritance.jx(self.get(owner, (Inheritance.jx(path.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)), (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)));
        }
        const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, path)) orelse return Inheritance.none(JReturn_5)));
        return (!Object.same(value, JavaRc.rd(self.removed)) and !Object.isNull(value));
    }
    

    pub fn convert(@"type": ?*anyopaque, value: ?Object) ?Object {
        const JReturn_6 = ?Object;
        if (Object.same(@"type", @as(?*anyopaque, @ptrCast(@constCast(Object.classOf(String)))))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Object.toString(Object.of(value))));
        }
        if (Object.instanceOf(Object.of(value), Number)) {
            const number: ?*Number = Inheritance.upcast(?*Number, (Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_6)));
            if (Object.same(@"type", JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(i32, Inheritance.call((number orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "intValue", .{  })))));
            }
            if (Object.same(@"type", JavaRc.rd(Inheritance.Declaring(Long, "TYPE").TYPE))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(i64, Inheritance.call((number orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "longValue", .{  })))));
            }
            if (Object.same(@"type", JavaRc.rd(Inheritance.Declaring(Float, "TYPE").TYPE))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(f32, Inheritance.call((number orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "floatValue", .{  })))));
            }
            if (Object.same(@"type", JavaRc.rd(Inheritance.Declaring(Double, "TYPE").TYPE))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(f64, Inheritance.call((number orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "doubleValue", .{  })))));
            }
            if (Object.same(@"type", JavaRc.rd(Inheritance.Declaring(Short, "TYPE").TYPE))) {
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.box(@as(i16, Inheritance.call((number orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "shortValue", .{  })))));
            }
        }
        return Inheritance.upcast(?Object, value);
    }
    

    // throws Exception
    pub fn set(self: *Self, owner: ?Object, path: ?*String, value: ?Object) void {
        if ((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        const dot: i32 = (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, '.') })) orelse return);
        if ((dot > @as(i32, 0))) {
            const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path.?.substring2(0, dot)) orelse return));
            if (!(Inheritance.jx(self.has(owner, name)) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(self, "set", .{ owner, name, (Inheritance.jx(HashMap.create()) orelse return) })) orelse return);
            }
            _ = (Inheritance.jx(self.set((Inheritance.jx(self.get(owner, name)) orelse return), (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return), value)) orelse return);
            return;
        }
        if ((((Inheritance.jx(Object.isArrayObject(Object.of(owner))) orelse return) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "charAt", .{ 0 })) orelse return)))) orelse return)) and !Object.same(value, JavaRc.rd(self.removed)))) {
            const index: i32 = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(path, 10)) orelse return);
            if (((index >= @as(i32, 0)) and (index < (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ owner })) orelse return)))) {
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ owner, index, (Inheritance.jx(GDInstructionVariables.convert((Inheritance.jx(@import("java/lang/Class.zig").Class.getComponentType((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(owner).?.class)))) orelse return))) orelse return), value)) orelse return) })) orelse return);
                return;
            }
        }
        if (Object.instanceOf(Object.of(owner), Map)) {
            const values: ?*Map = Inheritance.upcast(?*Map, (Inheritance.jx(Inheritance.cast(?*Map, owner)) orelse return));
            if (Object.same(value, JavaRc.rd(self.removed))) {
                _ = (Inheritance.jx(Inheritance.call((values orelse { Inheritance.raiseNull(); return; }), "remove", .{ path })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((values orelse { Inheritance.raiseNull(); return; }), "put", .{ path, value })) orelse return);
            }
            return;
        }
        const field_: ?*Field = Inheritance.upcast(?*Field, (Inheritance.jx(self.field(owner, path)) orelse return));
        if ((((Object.isNull(field_) and !Object.same(value, JavaRc.rd(self.removed))) and Object.instanceOf(Object.of(owner), GDVariableNames)) and (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*GDVariableNames, owner)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "setVariableByName", .{ path, value })) orelse return))) {
            return;
        }
        if (((((!Object.isNull(field_) and !Object.same(value, JavaRc.rd(self.removed))) and !(Inheritance.jx(Inheritance.callStatic(Modifier, "isFinal", .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return; }), "getModifiers", .{  })) orelse return) })) orelse return)) and ((!(Inheritance.jx(@import("java/lang/Class.zig").Class.isPrimitive((Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return; }), "getType", .{  })) orelse return))) orelse return) or !(Object.instanceOf(Object.of(value), String))))) and ((!(Inheritance.jx(Object.isArrayObject(Object.of(value))) orelse return) or (Inheritance.jx(jcall_N72100: { const jcall_N72100_jo = (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return; }), "getType", .{  })) orelse return); const jcall_N72100_ja = .{ (Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(value).?.class)))) orelse return) }; break :jcall_N72100 Inheritance.call((jcall_N72100_jo orelse { Inheritance.raiseNull(); return; }), "isAssignableFrom", jcall_N72100_ja); }) orelse return))))) {
            _ = (Inheritance.jx(jcall_N72235: { const jcall_N72235_jo = field_; const jcall_N72235_ja = .{ owner, (Inheritance.jx(GDInstructionVariables.convert((Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return; }), "getType", .{  })) orelse return), value)) orelse return) }; break :jcall_N72235 Inheritance.call((jcall_N72235_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N72235_ja); }) orelse return);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ owner })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return; }), "get", .{ owner })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ path })) orelse return);
            }
        } else {
            _ = (Inheritance.jx(self.putDynamic(owner, path, value)) orelse return);
        }
    }
    

    pub fn putDynamic(self: *Self, owner: ?Object, path: ?*String, value: ?Object) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ owner })) orelse return)) {
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(jcall_N72633: { const jcall_N72633_jo = JavaRc.rd(self.dynamic); const jcall_N72633_ja = .{ owner, (Inheritance.jx(HashMap.create()) orelse return) }; break :jcall_N72633 Inheritance.call((jcall_N72633_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N72633_ja); }) orelse return));
        }
        _ = Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return; }), "get", .{ owner })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "put", .{ path, value });
    }
    

    // throws Exception
    pub fn appendAll(self: *Self, owner: ?Object, source: ?*String, name: ?*String) void {
        const array: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, source)) orelse return));
        const target: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, name)) orelse return));
        if ((Object.instanceOfArray(Object.of(array), [][]?*String) and Object.instanceOfArray(Object.of(target), [][]?*String))) {
            const rows: [][]?*String = (Inheritance.jx(Inheritance.cast([][]?*String, array)) orelse return);
            const previous: [][]?*String = (Inheritance.jx(Inheritance.cast([][]?*String, target)) orelse return);
            const joined: [][]?*String = array_N73315: { const array_N73315_array = Inheritance.allocateArray([]?*String, (Inheritance.arraySize(((Inheritance.arrayLength(previous) orelse return) +% (Inheritance.arrayLength(rows) orelse return))) orelse return)) catch unreachable; @memset(array_N73315_array, &.{}); break :array_N73315 array_N73315_array; };
            _ = (Inheritance.jx(Inheritance.arraycopy(previous, 0, joined, 0, (Inheritance.arrayLength(previous) orelse return))) orelse return);
            {
                var index: i32 = 0;
                while ((index < (Inheritance.arrayLength(rows) orelse return))) : (index +%= 1) {
                const jrcl_N73495 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73495);
                _ = value_N73507: { const value_N73507_ja = joined; const value_N73507_ji = ((Inheritance.arrayLength(previous) orelse return) +% index); const value_N73507_jv = Inheritance.upcast(@TypeOf(value_N73507_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(joined, ((Inheritance.arrayLength(previous) orelse return) +% index)) orelse return).*), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ JavaRc.rd((Inheritance.at(rows, index) orelse return).*), (Inheritance.arrayLength((Inheritance.at(rows, index) orelse return).*) orelse return) })) orelse return))); JavaRc.store(&(Inheritance.at(value_N73507_ja, value_N73507_ji) orelse return).*, value_N73507_jv); break :value_N73507 {}; };
                }
            }
            _ = (Inheritance.jx(Inheritance.call(self, "set", .{ owner, name, joined })) orelse return);
            return;
        }
        const start: i32 = (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ target })) orelse return);
        const size: i32 = (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ array })) orelse return);
        const result: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "newInstance", .{ (Inheritance.jx(@import("java/lang/Class.zig").Class.getComponentType((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(target).?.class)))) orelse return))) orelse return), (start +% size) })) orelse return));
        _ = (Inheritance.jx(Inheritance.arraycopy(target, 0, result, 0, start)) orelse return);
        {
            var i: i32 = 0;
            while ((i < size)) : (i +%= 1) {
            const jrcl_N74129 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74129);
            const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, i })) orelse return));
            if (Object.instanceOfArray(Object.of(value), []?*String)) {
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ result, (start +% i), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ (Inheritance.jx(Inheritance.cast([]?*String, value)) orelse return), (Inheritance.arrayLength(((Inheritance.jx(Inheritance.cast([]?*String, value)) orelse return))) orelse return) })) orelse return) })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ result, (start +% i), value })) orelse return);
            }
            }
        }
        _ = self.set(owner, name, result);
    }
    

    // throws Exception
    pub fn reorder(self: *Self, owner: ?Object, name: ?*String, shuffle: bool) void {
        const array: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, name)) orelse return));
        {
            var i: i32 = ((Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ array })) orelse return) -% @as(i32, 1));
            while ((i > @as(i32, 0))) : (i -%= 1) {
            const jrcl_N74828 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74828);
            if (shuffle) {
                const pick: i32 = Inheritance.toInteger(i32, ((std.crypto.random.float(f64) * @as(f64, @floatFromInt(((i +% @as(i32, 1))))))));
                const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, i })) orelse return));
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ array, i, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, pick })) orelse return) })) orelse return);
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ array, pick, value })) orelse return);
            } else {
                var minimum: i32 = i;
                {
                    var j: i32 = 0;
                    while ((j < i)) : (j +%= 1) {
                    const jrcl_N74890 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74890);
                    if (((Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, j })) orelse return)))) orelse return), 10)) orelse return) < (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, minimum })) orelse return)))) orelse return), 10)) orelse return))) {
                        minimum = j;
                    }
                    }
                }
                const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, i })) orelse return));
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ array, i, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, minimum })) orelse return) })) orelse return);
                _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ array, minimum, value })) orelse return);
            }
            }
        }
    }
    

    // throws Exception
    pub fn pushString(self: *Self, owner: ?Object, path: ?*String, value: ?*String) void {
        const current: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, path)) orelse return));
        const size: i32 = (if ((!Object.isNull(current) and (Inheritance.jx(Object.isArrayObject(Object.of(current))) orelse return))) (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ current })) orelse return) else @as(i32, 0));
        const result: []?*String = array_N76211: { const array_N76211_array = Inheritance.allocateArray(?*String, (Inheritance.arraySize((size +% @as(i32, 1))) orelse return)) catch unreachable; @memset(array_N76211_array, null); break :array_N76211 array_N76211_array; };
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N76277 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76277);
            _ = value_N76289: { const value_N76289_ja = result; const value_N76289_ji = index; const value_N76289_jv = Inheritance.upcast(@TypeOf(value_N76289_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(result, index) orelse return).*), (Inheritance.jx(String.valueOf((Inheritance.jx(Inheritance.callStatic(Array, "get", .{ current, index })) orelse return))) orelse return))); JavaRc.store(&(Inheritance.at(value_N76289_ja, value_N76289_ji) orelse return).*, value_N76289_jv); break :value_N76289 {}; };
            }
        }
        JavaRc.store(&(Inheritance.at(result, size) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(result, size) orelse return).*), value));
        _ = Inheritance.call(self, "set", .{ owner, path, result });
    }
    

    // throws Exception
    pub fn removeChild(self: *Self, owner: ?Object, path: ?*String, child: ?*String) void {
        if ((Inheritance.jx(self.has(owner, path)) orelse return)) {
            _ = (Inheritance.jx(self.set((Inheritance.jx(self.get(owner, path)) orelse return), child, JavaRc.rd(self.removed))) orelse return);
        }
    }
    

    // throws Exception
    pub fn childKeys(self: *Self, owner: ?Object, path: ?*String) []?*String {
        const JReturn_18 = []?*String;
        if (!(Inheritance.jx(self.has(owner, path)) orelse return Inheritance.none(JReturn_18))) {
            return array_N77002: { const array_N77002_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N77002_array, null); break :array_N77002 array_N77002_array; };
        }
        const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, path)) orelse return Inheritance.none(JReturn_18)));
        if (Object.instanceOf(Object.of(value), Map)) {
            const names: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_18));
            for ((Inheritance.jx(Inheritance.forEachItems(?Object, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Map, value)) orelse return Inheritance.none(JReturn_18))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_18)))) orelse return Inheritance.none(JReturn_18))) |key| {
                const jrcl_N77210 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77210);
                _ = JavaRc.rd(key);
                _ = (Inheritance.jx(jcall_N77223: { const jcall_N77223_jo = names; const jcall_N77223_ja = .{ (Inheritance.jx(String.valueOf(key)) orelse return Inheritance.none(JReturn_18)) }; break :jcall_N77223 Inheritance.call((jcall_N77223_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "add", jcall_N77223_ja); }) orelse return Inheritance.none(JReturn_18));
            }
            return Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "toArray", .{ array_N77396: { const array_N77396_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N77396_array, null); break :array_N77396 array_N77396_array; } });
        }
        if ((((Inheritance.jx(Object.isArrayObject(Object.of(value))) orelse return Inheritance.none(JReturn_18)) or Object.instanceOf(Object.of(value), ArrayList)) or Object.instanceOf(Object.of(value), BasicArrayList))) {
            const indices: []?*String = array_N77553: { const array_N77553_array = Inheritance.allocateArray(?*String, (Inheritance.arraySize((Inheritance.jx(self.count(owner, path)) orelse return Inheritance.none(JReturn_18))) orelse return Inheritance.none(JReturn_18))) catch unreachable; @memset(array_N77553_array, null); break :array_N77553 array_N77553_array; };
            {
                var index: i32 = 0;
                while ((index < (Inheritance.arrayLength(indices) orelse return Inheritance.none(JReturn_18)))) : (index +%= 1) {
                const jrcl_N77640 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77640);
                _ = value_N77652: { const value_N77652_ja = indices; const value_N77652_ji = index; const value_N77652_jv = Inheritance.upcast(@TypeOf(value_N77652_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(indices, index) orelse return Inheritance.none(JReturn_18)).*), (Inheritance.jx(String.valueOf(index)) orelse return Inheritance.none(JReturn_18)))); JavaRc.store(&(Inheritance.at(value_N77652_ja, value_N77652_ji) orelse return Inheritance.none(JReturn_18)).*, value_N77652_jv); break :value_N77652 {}; };
                }
            }
            return indices;
        }
        if (((Object.instanceOf(Object.of(value), String) or Object.instanceOf(Object.of(value), Boolean)) or Object.instanceOf(Object.of(value), Number))) {
            return array_N77925: { const array_N77925_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N77925_array, null); break :array_N77925 array_N77925_array; };
        }
        const names: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_18));
        for ((Inheritance.notNull((Inheritance.jx(@import("java/lang/Class.zig").Class.getFields((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(value).?.class)))) orelse return Inheritance.none(JReturn_18)))) orelse return Inheritance.none(JReturn_18))) orelse return Inheritance.none(JReturn_18))) |field_| {
            const jrcl_N78021 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78021);
            _ = JavaRc.rd(field_);
            if (!(Inheritance.jx(Inheritance.callStatic(Modifier, "isStatic", .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "getModifiers", .{  })) orelse return Inheritance.none(JReturn_18)) })) orelse return Inheritance.none(JReturn_18))) {
                _ = (Inheritance.jx(jcall_N78094: { const jcall_N78094_jo = names; const jcall_N78094_ja = .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "getName", .{  })) orelse return Inheritance.none(JReturn_18)) }; break :jcall_N78094 Inheritance.call((jcall_N78094_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "add", jcall_N78094_ja); }) orelse return Inheritance.none(JReturn_18));
            }
        }
        return Inheritance.call(self, "structureKeys", .{ value, (Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "toArray", .{ array_N78270: { const array_N78270_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N78270_array, null); break :array_N78270 array_N78270_array; } })) orelse return Inheritance.none(JReturn_18)) });
    }
    

    // throws Exception
    pub fn structureKeys(self: *Self, structure: ?Object, declared: []?*String) []?*String {
        const JReturn_22 = []?*String;
        const names: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_22));
        for ((Inheritance.notNull(declared) orelse return Inheritance.none(JReturn_22))) |name| {
            const jrcl_N78460 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78460);
            _ = JavaRc.rd(name);
            if ((Inheritance.jx(self.has(structure, name)) orelse return Inheritance.none(JReturn_22))) {
                _ = (Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "add", .{ name })) orelse return Inheritance.none(JReturn_22));
            }
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "containsKey", .{ structure })) orelse return Inheritance.none(JReturn_22))) {
            for ((Inheritance.jx(Inheritance.forEachItems(?*String, (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dynamic) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "get", .{ structure })) orelse return Inheritance.none(JReturn_22))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_22)))) orelse return Inheritance.none(JReturn_22))) |name| {
                const jrcl_N78657 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78657);
                _ = JavaRc.rd(name);
                if ((!(Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "contains", .{ name })) orelse return Inheritance.none(JReturn_22)) and (Inheritance.jx(self.has(structure, name)) orelse return Inheritance.none(JReturn_22)))) {
                    _ = (Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "add", .{ name })) orelse return Inheritance.none(JReturn_22));
                }
            }
        }
        return Inheritance.call((names orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "toArray", .{ array_N78928: { const array_N78928_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N78928_array, null); break :array_N78928 array_N78928_array; } });
    }
    

    // throws Exception
    pub fn count(self: *Self, owner: ?Object, name: ?*String) i32 {
        const JReturn_25 = i32;
        if (!(Inheritance.jx(self.has(owner, name)) orelse return Inheritance.none(JReturn_25))) {
            return 0;
        }
        const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, name)) orelse return Inheritance.none(JReturn_25)));
        if ((Inheritance.jx(Object.isArrayObject(Object.of(value))) orelse return Inheritance.none(JReturn_25))) {
            return Inheritance.callStatic(Array, "getLength", .{ value });
        }
        if (Object.instanceOf(Object.of(value), Map)) {
            return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Map, value)) orelse return Inheritance.none(JReturn_25))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "size", .{  });
        }
        if (Object.instanceOf(Object.of(value), ArrayList)) {
            return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*ArrayList, value)) orelse return Inheritance.none(JReturn_25))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "size", .{  });
        }
        if (Object.instanceOf(Object.of(value), BasicArrayList)) {
            return (((Inheritance.jx(Inheritance.cast(?*BasicArrayList, value)) orelse return Inheritance.none(JReturn_25))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }).size();
        }
        if (((Object.instanceOf(Object.of(value), Number) or Object.instanceOf(Object.of(value), String)) or Object.instanceOf(Object.of(value), Boolean))) {
            return 0;
        }
        var count_: i32 = 0;
        for ((Inheritance.notNull((Inheritance.jx(@import("java/lang/Class.zig").Class.getDeclaredFields((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(value).?.class)))) orelse return Inheritance.none(JReturn_25)))) orelse return Inheritance.none(JReturn_25))) orelse return Inheritance.none(JReturn_25))) |field_| {
            const jrcl_N79697 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79697);
            _ = JavaRc.rd(field_);
            if ((((Inheritance.jx(Inheritance.callStatic(Modifier, "isPublic", .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "getModifiers", .{  })) orelse return Inheritance.none(JReturn_25)) })) orelse return Inheritance.none(JReturn_25)) and !(Inheritance.jx(Inheritance.callStatic(Modifier, "isStatic", .{ (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "getModifiers", .{  })) orelse return Inheritance.none(JReturn_25)) })) orelse return Inheritance.none(JReturn_25))) and (Inheritance.jx(self.has(value, (Inheritance.jx(Inheritance.call((field_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "getName", .{  })) orelse return Inheritance.none(JReturn_25)))) orelse return Inheritance.none(JReturn_25)))) {
                count_ +%= 1;
            }
        }
        return count_;
    }
    

    // throws Exception
    pub fn removeAt(self: *Self, owner: ?Object, path: ?*String, index: i32) void {
        if (!(Inheritance.jx(self.has(owner, path)) orelse return)) {
            return;
        }
        const current: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, path)) orelse return));
        if (((!(Inheritance.jx(Object.isArrayObject(Object.of(current))) orelse return) and !(Object.instanceOf(Object.of(current), BasicArrayList))) and !(Object.instanceOf(Object.of(current), ArrayList)))) {
            return;
        }
        const size: i32 = (Inheritance.jx(self.count(owner, path)) orelse return);
        const position: i32 = (if ((index < @as(i32, 0))) Inheritance.larger(i32, @as(i32, 0), (size +% index)) else index);
        if ((position >= size)) {
            return;
        }
        if (Object.instanceOf(Object.of(current), ArrayList)) {
            _ = (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*ArrayList, current)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ position })) orelse return);
            return;
        }
        _ = self.resize(owner, path, position, @as(f64, @floatFromInt(@as(i32, 0))), false);
    }
    

    // throws Exception
    pub fn resize(self: *Self, owner: ?Object, name: ?*String, index: i32, number: f64, push: bool) void {
        if (!(Inheritance.jx(self.has(owner, name)) orelse return)) {
            if (push) {
                _ = (Inheritance.jx(Inheritance.call(self, "set", .{ owner, name, Inheritance.arrayDupe(f64, &[_]f64{ number }) })) orelse return);
            }
            return;
        }
        const array: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.get(owner, name)) orelse return));
        const size: i32 = (Inheritance.jx(self.count(owner, name)) orelse return);
        if ((!push and (((index < @as(i32, 0)) or (index >= size))))) {
            return;
        }
        if (Object.instanceOf(Object.of(array), BasicArrayList)) {
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.cast(?*BasicArrayList, array)) orelse return));
            if (push) {
                _ = (Inheritance.jx(jcall_N81471: { const jcall_N81471_jo = list; const jcall_N81471_ja = .{ (Inheritance.jx(Inheritance.callStatic(Double, "valueOf", .{ number })) orelse return) }; break :jcall_N81471 Inheritance.call((jcall_N81471_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N81471_ja); }) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, index)) })) orelse return);
            }
            return;
        }
        const @"type": ?*anyopaque = Inheritance.upcast(?*anyopaque, (Inheritance.jx(@import("java/lang/Class.zig").Class.getComponentType((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(array).?.class)))) orelse return))) orelse return));
        if (Object.isNull(@"type")) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Expected array "), name) })) orelse return)); return; }
        }
        const result: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "newInstance", .{ @"type", (if (push) (size +% @as(i32, 1)) else (size -% @as(i32, 1))) })) orelse return));
        if (push) {
            _ = (Inheritance.jx(Inheritance.arraycopy(array, 0, result, 0, size)) orelse return);
            _ = (Inheritance.jx(Inheritance.callStatic(Array, "set", .{ result, size, (Inheritance.jx(Inheritance.callStatic(GDInstructionVariables, "convert", .{ @"type", Inheritance.box(@as(f64, number)) })) orelse return) })) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.arraycopy(array, 0, result, 0, index)) orelse return);
            _ = (Inheritance.jx(Inheritance.arraycopy(array, (index +% @as(i32, 1)), result, index, ((size -% index) -% @as(i32, 1)))) orelse return);
        }
        _ = self.set(owner, name, result);
    }
    

    // throws Exception
    pub fn collect(self: *Self, owner: ?Object, anyType: ?*String, layers: ?*ArrayList) void {
        const list: ?*String = Inheritance.upcast(?*String, String.plus(anyType, String.literal("GDGameLayerList")));
        if ((Inheritance.jx(self.has(owner, list)) orelse return)) {
            _ = (Inheritance.jx(self.collectList((Inheritance.jx(Inheritance.cast(?*BasicArrayList, (Inheritance.jx(self.get(owner, list)) orelse return))) orelse return), layers)) orelse return);
        } else if ((Inheritance.jx(self.has(owner, String.plus(list, String.literal("OfList")))) orelse return)) {
            _ = (Inheritance.jx(self.collectList((Inheritance.jx(Inheritance.cast(?*BasicArrayList, (Inheritance.jx(self.get(owner, String.plus(list, String.literal("OfList")))) orelse return))) orelse return), layers)) orelse return);
        } else if (Object.instanceOf(Object.of(owner), GDSceneGlobals)) {
            const state: ?*GDInstructionState = Inheritance.upcast(?*GDInstructionState, JavaRc.rd(Inheritance.fieldPointer((((Inheritance.jx(Inheritance.cast(?*GDSceneGlobals, owner)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "instructions").*));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "layerListMap").*) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ anyType })) orelse return)) {
                _ = (Inheritance.jx(self.collectList(Inheritance.cast(?*BasicArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "layerListMap").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ anyType })) orelse return)), layers)) orelse return);
            }
        }
    }
    

    pub fn collectList(self: *Self, list: ?*BasicArrayList, layers: ?*ArrayList) void {
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (index +%= 1) {
            const jrcl_N83174 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83174);
            const element: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return));
            if (Object.instanceOf(Object.of(element), GDGameLayer)) {
                _ = (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "add", .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, element)) orelse return) })) orelse return);
            } else if (Object.instanceOf(Object.of(element), BasicArrayList)) {
                _ = (Inheritance.jx(self.collectList((Inheritance.jx(Inheritance.cast(?*BasicArrayList, element)) orelse return), layers)) orelse return);
            }
            }
        }
    }
};

