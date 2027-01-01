// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IOException = @import("java/io/IOException.zig").IOException;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const HashSet = @import("java/util/HashSet.zig").HashSet;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
pub const GDDialogueTree = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDDialogueTree";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    branches: ?*HashMap = null,
    visited: ?*HashSet = null,
    flags: ?*HashMap = null,
    lines: ?*ArrayList = null,
    choices: ?*ArrayList = null,
    destinations: ?*ArrayList = null,
    enabled: ?*ArrayList = null,
    offsets: ?*ArrayList = null,
    directives: ?*ArrayList = null,
    commands: ?*HashMap = null,
    nextDirective: i32 = 0,
    kind: ?*String = null,
    line: ?*String = null,
    command_Field: ?*String = null,
    parameters: ?*String = null,
    cursor: i32 = 0,
    visible: i32 = 0,
    selected: i32 = 0,
    changed: i64 = 0,
    called: i64 = 0,
    waitUntil: i64 = 0,
    pub var RESOURCES: ?*HashMap = null;
    pub const HEX: ?*String = String.literal("0123456789abcdef");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&RESOURCES, (Inheritance.jx(HashMap.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDDialogueTree");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDDialogueTree");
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
        JavaRc.store(&this.branches, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.visited, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.flags, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.lines, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.choices, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.destinations, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.enabled, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.offsets, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.directives, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.commands, (Inheritance.jx(HashMap.create()) orelse return));
        
        JavaRc.store(&this.kind, String.literal(""));
        JavaRc.store(&this.line, String.literal(""));
        JavaRc.store(&this.command_Field, String.literal(""));
        JavaRc.store(&this.parameters, String.literal(""));
        
        
        
        this.changed = @as(i64, -1);
        this.called = @as(i64, -1);
        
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
    

    // throws IOException
    pub fn register(name: ?*String, chunks: []?*String) void {
        if (Self.jclinit()) return Inheritance.none(void);
        var count: i32 = 0;
        for ((Inheritance.notNull(chunks) orelse return)) |chunk| {
            const jrcl_N65894 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65894);
            _ = JavaRc.rd(chunk);
            if (((((Inheritance.jx(Inheritance.call((chunk orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) & @as(i32, 1))) != @as(i32, 0))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.literal("Incomplete dialogue data") })) orelse return)); return; }
            }
            count = (count +% @divTrunc((Inheritance.jx(Inheritance.call((chunk orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return), @as(i32, 2)));
        }
        const bytes: []i8 = array_N66120: { const array_N66120_array = Inheritance.allocateArray(i8, (Inheritance.arraySize(count) orelse return)) catch unreachable; @memset(array_N66120_array, 0); break :array_N66120 array_N66120_array; };
        var index: i32 = 0;
        for ((Inheritance.notNull(chunks) orelse return)) |chunk| {
            const jrcl_N66196 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66196);
            _ = JavaRc.rd(chunk);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((chunk orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) : (i = (i +% @as(i32, 2))) {
                const jrcl_N66206 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66206);
                const high: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(GDDialogueTree.HEX) orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ (Inheritance.jx(Inheritance.call((chunk orelse { Inheritance.raiseNull(); return; }), "charAt", .{ i })) orelse return) })) orelse return);
                const low: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(GDDialogueTree.HEX) orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ (Inheritance.jx(Inheritance.call((chunk orelse { Inheritance.raiseNull(); return; }), "charAt", .{ (i +% @as(i32, 1)) })) orelse return) })) orelse return);
                if (((high < @as(i32, 0)) or (low < @as(i32, 0)))) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.literal("Invalid dialogue data") })) orelse return)); return; }
                }
                (Inheritance.at(bytes, value_N66537: { const value_N66537_value = index; index +%= 1; break :value_N66537 value_N66537_value; }) orelse return).* = Inheritance.number(i8, ((((high << 4)) | low)));
                }
            }
        }
        _ = Inheritance.cast(?*String, jcall_N66775: { const jcall_N66775_jo = JavaRc.rd(GDDialogueTree.RESOURCES); const jcall_N66775_ja = .{ name, (Inheritance.jx(Inheritance.callStatic(String, "create2", .{ bytes, String.literal("UTF-8") })) orelse return) }; break :jcall_N66775 Inheritance.call((jcall_N66775_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N66775_ja); });
    }
    

    // throws Exception
    pub fn load(self: *Self, file: ?*String) void {
        if ((((((Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) or (Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("..") })) orelse return)) or (Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal(":") })) orelse return)) or (Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("/") })) orelse return)) or (Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("\\") })) orelse return))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.literal("Expected a local dialogue resource") })) orelse return)); return; }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(GDDialogueTree.RESOURCES) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ file })) orelse return)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.plus(String.literal("Missing dialogue file "), file) })) orelse return)); return; }
        }
        _ = self.read(Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDDialogueTree.RESOURCES) orelse { Inheritance.raiseNull(); return; }), "get", .{ file })) orelse return)));
    }
    

    // throws Exception
    pub fn read(self: *Self, data: ?*String) void {
        const tree: ?*JSONArray = (Inheritance.jx(Inheritance.callStatic(JSONArray, "create1", .{ data })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.branches) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        JavaRc.store(&self.kind, String.literal(""));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((tree orelse { Inheritance.raiseNull(); return; }).length()) orelse return))) : (i +%= 1) {
            const jrcl_N68669 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68669);
            const node: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((tree orelse { Inheritance.raiseNull(); return; }).getJSONObject(i)) orelse return));
            _ = Inheritance.cast(?*String, (Inheritance.jx(jcall_N68756: { const jcall_N68756_jo = JavaRc.rd(self.branches); const jcall_N68756_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx((node orelse { Inheritance.raiseNull(); return; }).getString(String.literal("title"))) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return), (Inheritance.jx((node orelse { Inheritance.raiseNull(); return; }).getString(String.literal("body"))) orelse return) }; break :jcall_N68756 Inheritance.call((jcall_N68756_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N68756_ja); }) orelse return));
            }
        }
    }
    

    pub fn condition(self: *Self, text: ?*String) bool {
        const JReturn_8 = bool;
        const @"and": i32 = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "indexOf", .{ String.literal(" and ") })) orelse return Inheritance.none(JReturn_8));
        if ((@"and" >= @as(i32, 0))) {
            return ((Inheritance.jx(self.condition((Inheritance.jx(text.?.substring2(0, @"and")) orelse return Inheritance.none(JReturn_8)))) orelse return Inheritance.none(JReturn_8)) and (Inheritance.jx(self.condition((Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "substring", .{ (@"and" +% @as(i32, 5)) })) orelse return Inheritance.none(JReturn_8)))) orelse return Inheritance.none(JReturn_8)));
        }
        const eq: i32 = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "indexOf", .{ String.literal("==") })) orelse return Inheritance.none(JReturn_8));
        const key: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((((if ((eq < @as(i32, 0))) text else (Inheritance.jx(text.?.substring2(0, eq)) orelse return Inheritance.none(JReturn_8)))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "replace", .{ String.literal("$"), String.literal("") })) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "trim", .{  })) orelse return Inheritance.none(JReturn_8)));
        const expected: bool = ((eq < @as(i32, 0)) or (Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "substring", .{ (eq +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "trim", .{  })) orelse return Inheritance.none(JReturn_8)) })) orelse return Inheritance.none(JReturn_8)));
        return ((Inheritance.unboxed(bool, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "getOrDefault", .{ key, Inheritance.box(@as(bool, false)) })) orelse return Inheritance.none(JReturn_8))) orelse return Inheritance.none(JReturn_8)) == expected);
    }
    

    pub fn active(self: *Self) bool {
        const JReturn_9 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_9)) or (Inheritance.unboxed(bool, (Inheritance.jx(jcall_N69800: { const jcall_N69800_jo = JavaRc.rd(self.enabled); const jcall_N69800_ja = .{ ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "size", .{  })) orelse return Inheritance.none(JReturn_9)) -% @as(i32, 1)) }; break :jcall_N69800 Inheritance.call((jcall_N69800_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", jcall_N69800_ja); }) orelse return Inheritance.none(JReturn_9))) orelse return Inheritance.none(JReturn_9)));
    }
    

    pub fn start(self: *Self, title: ?*String, frame: i64) void {
        JavaRc.store(&self.kind, String.literal(""));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.branches) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ title })) orelse return)) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.visited) orelse { Inheritance.raiseNull(); return; }), "add", .{ title })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.destinations) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.cursor = 0;
        self.waitUntil = 0;
        JavaRc.store(&self.line, String.literal(""));
        self.visible = 0;
        const body: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.branches) orelse { Inheritance.raiseNull(); return; }), "get", .{ title })) orelse return)));
        {
            var at: i32 = 0;
            while ((at < (Inheritance.jx(Inheritance.call((body orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
            const jrcl_N70369 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70369);
            const end: i32 = (Inheritance.jx(body.?.indexOf2(@as(u16, '\n'), at)) orelse return);
            const line: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(body.?.substring2(at, (if ((end < @as(i32, 0))) (Inheritance.jx(Inheritance.call((body orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) else end))) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return));
            if (!(Inheritance.jx(Inheritance.call((line orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "add", .{ line })) orelse return);
            }
            at = (if ((end < @as(i32, 0))) (Inheritance.jx(Inheritance.call((body orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) else (end +% @as(i32, 1)));
            }
        }
        _ = self.next(frame);
    }
    

    pub fn command(self: *Self, token: ?*String, frame: i64) void {
        const space: i32 = (Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, ' ') })) orelse return);
        const name: ?*String = Inheritance.upcast(?*String, (if ((space < @as(i32, 0))) token else (Inheritance.jx(token.?.substring2(0, space)) orelse return)));
        const arguments: ?*String = Inheritance.upcast(?*String, (if ((space < @as(i32, 0))) String.literal("") else (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return; }), "substring", .{ (space +% @as(i32, 1)) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return)));
        if ((Inheritance.jx(Inheritance.call(String.literal("if").?, "equals", .{ name })) orelse return)) {
            _ = (Inheritance.jx(jcall_N72469: { const jcall_N72469_jo = JavaRc.rd(self.enabled); const jcall_N72469_ja = .{ Inheritance.box(@as(bool, ((Inheritance.jx(self.active()) orelse return) and (Inheritance.jx(self.condition(arguments)) orelse return)))) }; break :jcall_N72469 Inheritance.call((jcall_N72469_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N72469_ja); }) orelse return);
        } else if (((Inheritance.jx(Inheritance.call(String.literal("else").?, "equals", .{ name })) orelse return) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
            const prior: bool = (Inheritance.unboxed(bool, (Inheritance.jx(jcall_N72293: { const jcall_N72293_jo = JavaRc.rd(self.enabled); const jcall_N72293_ja = .{ ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1)) }; break :jcall_N72293 Inheritance.call((jcall_N72293_jo orelse { Inheritance.raiseNull(); return; }), "remove", jcall_N72293_ja); }) orelse return)) orelse return);
            _ = (Inheritance.jx(jcall_N72380: { const jcall_N72380_jo = JavaRc.rd(self.enabled); const jcall_N72380_ja = .{ Inheritance.box(@as(bool, ((Inheritance.jx(self.active()) orelse return) and !prior))) }; break :jcall_N72380 Inheritance.call((jcall_N72380_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N72380_ja); }) orelse return);
        } else if (((Inheritance.jx(Inheritance.call(String.literal("endif").?, "equals", .{ name })) orelse return) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
            _ = (Inheritance.jx(jcall_N72193: { const jcall_N72193_jo = JavaRc.rd(self.enabled); const jcall_N72193_ja = .{ ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.enabled) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1)) }; break :jcall_N72193 Inheritance.call((jcall_N72193_jo orelse { Inheritance.raiseNull(); return; }), "remove", jcall_N72193_ja); }) orelse return);
        } else if ((Inheritance.jx(self.active()) orelse return)) {
            const separator: i32 = (Inheritance.jx(Inheritance.call((arguments orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ String.literal(" to ") })) orelse return);
            if (((Inheritance.jx(Inheritance.call(String.literal("set").?, "equals", .{ name })) orelse return) and (separator > @as(i32, 0)))) {
                _ = (Inheritance.jx(jcall_N71984: { const jcall_N71984_jo = JavaRc.rd(self.flags); const jcall_N71984_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(((Inheritance.jx(arguments.?.substring2(0, separator)) orelse return) orelse { Inheritance.raiseNull(); return; }), "replace", .{ String.literal("$"), String.literal("") })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return), (Inheritance.jx(Inheritance.callStatic(Boolean, "valueOf", .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((arguments orelse { Inheritance.raiseNull(); return; }), "substring", .{ (separator +% @as(i32, 4)) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return) })) orelse return) }; break :jcall_N71984 Inheritance.call((jcall_N71984_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N71984_ja); }) orelse return);
            } else if ((Inheritance.jx(Inheritance.call(String.literal("wait").?, "equals", .{ name })) orelse return)) {
                self.waitUntil = (std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() +% @as(i64, (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(arguments, 10)) orelse return)));
            } else {
                if ((self.called != frame)) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.commands) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
                }
                _ = Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.commands) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, arguments })) orelse return));
                JavaRc.store(&self.command_Field, name);
                JavaRc.store(&self.parameters, arguments);
                self.called = frame;
            }
        }
    }
    

    pub fn next(self: *Self, frame: i64) void {
        JavaRc.store(&self.kind, String.literal(""));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.destinations) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        while ((self.cursor < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
            const jrcl_N72736 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72736);
            var value: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, (Inheritance.jx(jcall_N72758: { const jcall_N72758_jo = JavaRc.rd(self.lines); const jcall_N72758_ja = .{ value_N72787: { const value_N72787_value = self.cursor; self.cursor +%= 1; break :value_N72787 value_N72787_value; } }; break :jcall_N72758 Inheritance.call((jcall_N72758_jo orelse { Inheritance.raiseNull(); return; }), "get", jcall_N72758_ja); }) orelse return)));
            while (((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("<<") })) orelse return) and (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal(">>") })) orelse return))) {
                const jrcl_N72827 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72827);
                const end: i32 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ String.literal(">>") })) orelse return);
                _ = (Inheritance.jx(Inheritance.call(self, "command", .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(value.?.substring2(2, end)) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return), frame })) orelse return);
                value = JavaRc.hold(jrcl_N72736, Inheritance.upcast(@TypeOf(value), (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "substring", .{ (end +% @as(i32, 2)) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return)));
            }
            if ((!(Inheritance.jx(self.active()) orelse return) or (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
                continue;
            }
            const option_: i32 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ String.literal("[[") })) orelse return);
            if ((option_ > @as(i32, 0))) {
                _ = (Inheritance.jx(jcall_N73309: { const jcall_N73309_jo = JavaRc.rd(self.lines); const jcall_N73309_ja = .{ self.cursor, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "substring", .{ option_ })) orelse return) }; break :jcall_N73309 Inheritance.call((jcall_N73309_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N73309_ja); }) orelse return);
                value = Inheritance.upcast(@TypeOf(value), (Inheritance.jx(Inheritance.call(((Inheritance.jx(value.?.substring2(0, option_)) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return));
            }
            if (((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("[[") })) orelse return) and (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("]]") })) orelse return))) {
                while (((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("[[") })) orelse return) and (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("]]") })) orelse return))) {
                    const jrcl_N73544 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73544);
                    const close: i32 = (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ String.literal("]]") })) orelse return);
                    const item: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(value.?.substring2(2, close)) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return));
                    const bar: i32 = (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, '|') })) orelse return);
                    _ = (Inheritance.jx(jcall_N73771: { const jcall_N73771_jo = JavaRc.rd(self.choices); const jcall_N73771_ja = .{ (if ((bar < @as(i32, 0))) Inheritance.toObject(item) else Inheritance.toObject((Inheritance.jx(Inheritance.call(((Inheritance.jx(item.?.substring2(0, bar)) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return))) }; break :jcall_N73771 Inheritance.call((jcall_N73771_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N73771_ja); }) orelse return);
                    _ = (Inheritance.jx(jcall_N73897: { const jcall_N73897_jo = JavaRc.rd(self.destinations); const jcall_N73897_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return; }), "substring", .{ (bar +% @as(i32, 1)) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return) }; break :jcall_N73897 Inheritance.call((jcall_N73897_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N73897_ja); }) orelse return);
                    value = JavaRc.hold(jrcl_N72736, Inheritance.upcast(@TypeOf(value), (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "substring", .{ (close +% @as(i32, 2)) })) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return)));
                }
                if (((self.cursor < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lines) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.cursor })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("[[") })) orelse return))) {
                    continue;
                }
                JavaRc.store(&self.kind, String.literal("options"));
                self.selected = 0;
                self.changed = frame;
                return;
            }
            JavaRc.store(&self.kind, String.literal("text"));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.directives) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            self.nextDirective = 0;
            const content: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return);
            var start_: i32 = 0;
            while ((start_ < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
                const jrcl_N74598 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74598);
                const open: i32 = (Inheritance.jx(value.?.indexOf2(String.literal("<<"), start_)) orelse return);
                const close: i32 = (if ((open < @as(i32, 0))) -1 else (Inheritance.jx(value.?.indexOf2(String.literal(">>"), (open +% @as(i32, 2)))) orelse return));
                if ((close < @as(i32, 0))) {
                    _ = (Inheritance.jx(jcall_N74842: { const jcall_N74842_jo = content; const jcall_N74842_ja = .{ (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "substring", .{ start_ })) orelse return) }; break :jcall_N74842 Inheritance.call((jcall_N74842_jo orelse { Inheritance.raiseNull(); return; }), "append", jcall_N74842_ja); }) orelse return);
                    break;
                }
                _ = (Inheritance.jx(jcall_N74913: { const jcall_N74913_jo = content; const jcall_N74913_ja = .{ (Inheritance.jx(value.?.substring2(start_, open)) orelse return) }; break :jcall_N74913 Inheritance.call((jcall_N74913_jo orelse { Inheritance.raiseNull(); return; }), "append", jcall_N74913_ja); }) orelse return);
                _ = (Inheritance.jx(jcall_N74987: { const jcall_N74987_jo = JavaRc.rd(self.offsets); const jcall_N74987_ja = .{ Inheritance.box(@as(i32, (Inheritance.jx(Inheritance.call((content orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) }; break :jcall_N74987 Inheritance.call((jcall_N74987_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N74987_ja); }) orelse return);
                _ = (Inheritance.jx(jcall_N75045: { const jcall_N75045_jo = JavaRc.rd(self.directives); const jcall_N75045_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(value.?.substring2((open +% @as(i32, 2)), close)) orelse return) orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return) }; break :jcall_N75045 Inheritance.call((jcall_N75045_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N75045_ja); }) orelse return);
                start_ = (close +% @as(i32, 2));
            }
            JavaRc.store(&self.line, Inheritance.upcast(@TypeOf(self.line), (Inheritance.jx(Object.toString(Object.of(content))) orelse return)));
            self.visible = 0;
            return;
        }
    }
    

    pub fn optionCount(self: *Self) i32 {
        const JReturn_18 = i32;
        return Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "size", .{  });
    }
    

    pub fn option(self: *Self, index: i32) ?*String {
        const JReturn_19 = ?*String;
        return Inheritance.upcast(?*String, (if (((index >= @as(i32, 0)) and (index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "size", .{  })) orelse return Inheritance.none(JReturn_19))))) Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "get", .{ index })) orelse return Inheritance.none(JReturn_19))) else String.literal("")));
    }
    

    pub fn expression(self: *Self, function: ?*String, argument: ?*String) ?*String {
        const JReturn_20 = ?*String;
        {
            const jselector_21 = function;
            const jcase_21: usize = if (Object.equals(Object.of(jselector_21), String.literal("LineText"))) 0 else if (Object.equals(Object.of(jselector_21), String.literal("ClippedLineText"))) 1 else if (Object.equals(Object.of(jselector_21), String.literal("CommandParameter"))) 2 else if (Object.equals(Object.of(jselector_21), String.literal("VerticalOptionsList"))) 3 else 4;
            if (jcase_21 == 0) {
                return Inheritance.upcast(?*String, JavaRc.rd(self.line));
            }
            if (jcase_21 == 1) {
                return Inheritance.upcast(?*String, JavaRc.rd(self.line).?.substring2(0, self.visible));
            }
            if (jcase_21 == 2) {
                if ((Inheritance.jx(Inheritance.call(String.literal("-1").?, "equals", .{ argument })) orelse return Inheritance.none(JReturn_20))) {
                    return Inheritance.upcast(?*String, JavaRc.rd(self.command_Field));
                }
                const parts: []?*String = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.parameters) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "split", .{ String.literal(" ") })) orelse return Inheritance.none(JReturn_20));
                const index: i32 = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(argument, 10)) orelse return Inheritance.none(JReturn_20));
                return Inheritance.upcast(?*String, (if (((index >= @as(i32, 0)) and (index < (Inheritance.arrayLength(parts) orelse return Inheritance.none(JReturn_20))))) JavaRc.rd((Inheritance.at(parts, index) orelse return Inheritance.none(JReturn_20)).*) else String.literal("")));
            }
            if (jcase_21 == 3) {
                const text: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return Inheritance.none(JReturn_20));
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "size", .{  })) orelse return Inheritance.none(JReturn_20)))) : (i +%= 1) {
                    const jrcl_N76173 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76173);
                    if ((i > @as(i32, 0))) {
                        _ = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "append", .{ @as(u16, '\n') })) orelse return Inheritance.none(JReturn_20));
                    }
                    _ = (Inheritance.jx(jcall_N76254: { const jcall_N76254_jo = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "append", .{ (if ((i == self.selected)) argument else String.literal(" ")) })) orelse return Inheritance.none(JReturn_20)); const jcall_N76254_ja = .{ Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "get", .{ i })) orelse return Inheritance.none(JReturn_20))) }; break :jcall_N76254 Inheritance.call((jcall_N76254_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "append", jcall_N76254_ja); }) orelse return Inheritance.none(JReturn_20));
                    }
                }
                return Inheritance.upcast(?*String, Object.toString(Object.of(text)));
            }
            if (jcase_21 == 4) {
                return String.literal("");
            }
            unreachable;
        }
    }
    

    pub fn select(self: *Self, index: i32, frame: i64) void {
        const count: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.choices) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return);
        if ((count == @as(i32, 0))) {
            return;
        }
        const next_: i32 = (Inheritance.remainder(i32, ((((Inheritance.remainder(i32, index, count) orelse return)) +% count)), count) orelse return);
        if ((self.selected != next_)) {
            self.selected = next_;
            self.changed = frame;
        }
    }
    

    pub fn runDirectives(self: *Self, frame: i64) void {
        while (((self.nextDirective < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) and ((Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.nextDirective })) orelse return)) orelse return) <= self.visible))) {
            const jrcl_N77003 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77003);
            _ = (Inheritance.jx(Inheritance.call(self, "command", .{ Inheritance.cast(?*String, (Inheritance.jx(jcall_N77034: { const jcall_N77034_jo = JavaRc.rd(self.directives); const jcall_N77034_ja = .{ value_N77063: { const value_N77063_value = self.nextDirective; self.nextDirective +%= 1; break :value_N77063 value_N77063_value; } }; break :jcall_N77034 Inheritance.call((jcall_N77034_jo orelse { Inheritance.raiseNull(); return; }), "get", jcall_N77034_ja); }) orelse return)), frame })) orelse return);
        }
    }
    

    // throws Exception
    pub fn saveState(self: *Self) ?*String {
        const JReturn_26 = ?*String;
        const data: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_26));
        const variables: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_26));
        const seen: ?*JSONObject = (Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_26));
        for ((Inheritance.jx(Inheritance.forEachItems(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_26)))) orelse return Inheritance.none(JReturn_26))) |name| {
            const jrcl_N77438 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77438);
            _ = JavaRc.rd(name);
            _ = (Inheritance.jx(jcall_N77451: { const jcall_N77451_jo = variables; const jcall_N77451_ja = .{ name, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ name })) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N77451 Inheritance.call((jcall_N77451_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "put", jcall_N77451_ja); }) orelse return Inheritance.none(JReturn_26));
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*String, JavaRc.rd(self.visited))) orelse return Inheritance.none(JReturn_26))) |name| {
            const jrcl_N77591 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77591);
            _ = JavaRc.rd(name);
            _ = (Inheritance.jx(Inheritance.call((seen orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "put", .{ name, true })) orelse return Inheritance.none(JReturn_26));
        }
        _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "put", .{ String.literal("variables"), variables })) orelse return Inheritance.none(JReturn_26));
        _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "put", .{ String.literal("visited"), seen })) orelse return Inheritance.none(JReturn_26));
        return Inheritance.upcast(?*String, Object.toString(Object.of(data)));
    }
    

    // throws Exception
    pub fn loadState(self: *Self, value: ?*String) void {
        if ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        const data: ?*JSONObject = (Inheritance.jx(Inheritance.callStatic(JSONObject, "create1", .{ value })) orelse return);
        const variables: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).getJSONObject(String.literal("variables"))) orelse return));
        const seen: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).getJSONObject(String.literal("visited"))) orelse return));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flags) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.visited) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        for ((Inheritance.notNull((Inheritance.jx((variables orelse { Inheritance.raiseNull(); return; }).keysAsArray()) orelse return)) orelse return)) |key| {
            const jrcl_N78167 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78167);
            _ = JavaRc.rd(key);
            _ = (Inheritance.jx(jcall_N78180: { const jcall_N78180_jo = JavaRc.rd(self.flags); const jcall_N78180_ja = .{ (Inheritance.jx(Object.toString(Object.of(key))) orelse return), (Inheritance.jx(Inheritance.callStatic(Boolean, "valueOf", .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(jcall_N78263: { const jcall_N78263_jo = variables; const jcall_N78263_ja = .{ (Inheritance.jx(Object.toString(Object.of(key))) orelse return) }; break :jcall_N78263 (jcall_N78263_jo orelse { Inheritance.raiseNull(); return; }).get(jcall_N78263_ja[0]); }) orelse return)))) orelse return) })) orelse return) }; break :jcall_N78180 Inheritance.call((jcall_N78180_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N78180_ja); }) orelse return);
        }
        for ((Inheritance.notNull((Inheritance.jx((seen orelse { Inheritance.raiseNull(); return; }).keysAsArray()) orelse return)) orelse return)) |key| {
            const jrcl_N78381 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78381);
            _ = JavaRc.rd(key);
            if ((Inheritance.jx((if ((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(jcall_N78426: { const jcall_N78426_jo = seen; const jcall_N78426_ja = .{ (Inheritance.jx(Object.toString(Object.of(key))) orelse return) }; break :jcall_N78426 (jcall_N78426_jo orelse { Inheritance.raiseNull(); return; }).get(jcall_N78426_ja[0]); }) orelse return)))) orelse return)) |value_N78394| std.ascii.eqlIgnoreCase(value_N78394.bytes, "true") else false)) orelse return)) {
                _ = (Inheritance.jx(jcall_N78488: { const jcall_N78488_jo = JavaRc.rd(self.visited); const jcall_N78488_ja = .{ (Inheritance.jx(Object.toString(Object.of(key))) orelse return) }; break :jcall_N78488 Inheritance.call((jcall_N78488_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N78488_ja); }) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn execute(self: *Self, instruction: ?*GDInstruction, @"type": ?*String, frame: i64) bool {
        const JReturn_32 = bool;
        {
            const jselector_33 = @"type";
            const jcase_33: usize = if (Object.equals(Object.of(jselector_33), String.literal("KeyPressed"))) 0 else if (Object.equals(Object.of(jselector_33), String.literal("KeyReleased"))) 1 else if (Object.equals(Object.of(jselector_33), String.literal("LoadDialogueFromJsonFile"))) 2 else if (Object.equals(Object.of(jselector_33), String.literal("StartDialogueFromBranch"))) 3 else if (Object.equals(Object.of(jselector_33), String.literal("IsDialogueRunning"))) 4 else if (Object.equals(Object.of(jselector_33), String.literal("IsDialogueLineType"))) 5 else if (Object.equals(Object.of(jselector_33), String.literal("IsCommandCalled"))) 6 else if (Object.equals(Object.of(jselector_33), String.literal("GoToNextLine"))) 7 else if (Object.equals(Object.of(jselector_33), String.literal("HasClippedTextScrollingCompleted"))) 8 else if (Object.equals(Object.of(jselector_33), String.literal("CompleteClippedTextScrolling"))) 9 else if (Object.equals(Object.of(jselector_33), String.literal("ScrollClippedText"))) 10 else if (Object.equals(Object.of(jselector_33), String.literal("SelectPreviousOption"))) 11 else if (Object.equals(Object.of(jselector_33), String.literal("SelectNextOption"))) 12 else if (Object.equals(Object.of(jselector_33), String.literal("SelectOption"))) 13 else if (Object.equals(Object.of(jselector_33), String.literal("ConfirmSelectOption"))) 14 else if (Object.equals(Object.of(jselector_33), String.literal("HasSelectedOptionChanged"))) 15 else if (Object.equals(Object.of(jselector_33), String.literal("WasBranchVisited"))) 16 else if (Object.equals(Object.of(jselector_33), String.literal("SetBooleanVariable"))) 17 else if (Object.equals(Object.of(jselector_33), String.literal("CompareDialogueStateBooleanVariable"))) 18 else if (Object.equals(Object.of(jselector_33), String.literal("SaveState"))) 19 else if (Object.equals(Object.of(jselector_33), String.literal("LoadState"))) 20 else if (Object.equals(Object.of(jselector_33), String.literal("ClearState"))) 21 else 22;
            if (jcase_33 == 0) {
                return jcall_N78706: { const jcall_N78706_jo = JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.state); const jcall_N78706_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(1)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N78706 (jcall_N78706_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).held(jcall_N78706_ja[0]); };
            }
            if (jcase_33 == 1) {
                return jcall_N78805: { const jcall_N78805_jo = JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.state); const jcall_N78805_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(1)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N78805 (jcall_N78805_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).justReleased(jcall_N78805_ja[0]); };
            }
            if (jcase_33 == 2) {
                _ = (Inheritance.jx(self.load((Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(1)) orelse return Inheritance.none(JReturn_32)))) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 3) {
                _ = (Inheritance.jx(self.start((Inheritance.jx(jcall_N79012: { const jcall_N79012_jo = instruction; const jcall_N79012_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N79012 (jcall_N79012_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N79012_ja[0]); }) orelse return Inheritance.none(JReturn_32)), frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 4) {
                return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.kind) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_32));
            }
            if (jcase_33 == 5) {
                return Inheritance.call((JavaRc.rd(self.kind) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "equals", .{ (Inheritance.jx(jcall_N79200: { const jcall_N79200_jo = instruction; const jcall_N79200_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N79200 (jcall_N79200_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N79200_ja[0]); }) orelse return Inheritance.none(JReturn_32)) });
            }
            if (jcase_33 == 6) {
                const requested: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(jcall_N79305: { const jcall_N79305_jo = instruction; const jcall_N79305_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N79305 (jcall_N79305_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N79305_ja[0]); }) orelse return Inheritance.none(JReturn_32)));
                if (((self.called != frame) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.commands) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "containsKey", .{ requested })) orelse return Inheritance.none(JReturn_32)))) {
                    return false;
                }
                JavaRc.store(&self.command_Field, requested);
                JavaRc.store(&self.parameters, Inheritance.upcast(@TypeOf(self.parameters), Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.commands) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "get", .{ requested })) orelse return Inheritance.none(JReturn_32)))));
                return true;
            }
            if (jcase_33 == 7) {
                _ = (Inheritance.jx(self.next(frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 8) {
                return (self.visible >= (Inheritance.jx(Inheritance.call((JavaRc.rd(self.line) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "length", .{  })) orelse return Inheritance.none(JReturn_32)));
            }
            if (jcase_33 == 9) {
                self.visible = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.line) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "length", .{  })) orelse return Inheritance.none(JReturn_32));
                _ = (Inheritance.jx(self.runDirectives(frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 10) {
                if (((self.visible < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.line) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "length", .{  })) orelse return Inheritance.none(JReturn_32))) and (std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() >= self.waitUntil))) {
                    const first: u16 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.line) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "charAt", .{ value_N80024: { const value_N80024_value = self.visible; self.visible +%= 1; break :value_N80024 value_N80024_value; } })) orelse return Inheritance.none(JReturn_32));
                    if ((((@as(i32, first) >= @as(i32, 0xd800)) and (@as(i32, first) <= @as(i32, 0xdbff))) and (self.visible < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.line) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "length", .{  })) orelse return Inheritance.none(JReturn_32))))) {
                        self.visible +%= 1;
                    }
                    _ = (Inheritance.jx(self.runDirectives(frame)) orelse return Inheritance.none(JReturn_32));
                }
                
            }
            if (jcase_33 == 11) {
                _ = (Inheritance.jx(self.select((self.selected -% @as(i32, 1)), frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 12) {
                _ = (Inheritance.jx(self.select((self.selected +% @as(i32, 1)), frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 13) {
                _ = (Inheritance.jx(self.select(Inheritance.toInteger(i32, (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).n(0)) orelse return Inheritance.none(JReturn_32))), frame)) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 14) {
                if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.destinations) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_32))) {
                    _ = (Inheritance.jx(self.start(Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.destinations) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_32))), frame)) orelse return Inheritance.none(JReturn_32));
                }
                
            }
            if (jcase_33 == 15) {
                return (frame == self.changed);
            }
            if (jcase_33 == 16) {
                return jcall_N80763: { const jcall_N80763_jo = JavaRc.rd(self.visited); const jcall_N80763_ja = .{ (Inheritance.jx(jcall_N80792: { const jcall_N80792_jo = instruction; const jcall_N80792_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N80792 (jcall_N80792_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N80792_ja[0]); }) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N80763 Inheritance.call((jcall_N80763_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "contains", jcall_N80763_ja); };
            }
            if (jcase_33 == 17) {
                _ = (Inheritance.jx(jcall_N80880: { const jcall_N80880_jo = JavaRc.rd(self.flags); const jcall_N80880_ja = .{ (Inheritance.jx(jcall_N80909: { const jcall_N80909_jo = instruction; const jcall_N80909_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N80909 (jcall_N80909_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N80909_ja[0]); }) orelse return Inheritance.none(JReturn_32)), (Inheritance.jx(Inheritance.callStatic(Boolean, "valueOf", .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(1)) orelse return Inheritance.none(JReturn_32)) })) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N80880 Inheritance.call((jcall_N80880_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "put", jcall_N80880_ja); }) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 18) {
                return ((Inheritance.unboxed(bool, (Inheritance.jx(jcall_N81066: { const jcall_N81066_jo = JavaRc.rd(self.flags); const jcall_N81066_ja = .{ (Inheritance.jx(jcall_N81096: { const jcall_N81096_jo = instruction; const jcall_N81096_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N81096 (jcall_N81096_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.text(jcall_N81096_ja[0]); }) orelse return Inheritance.none(JReturn_32)), Inheritance.box(@as(bool, false)) }; break :jcall_N81066 Inheritance.call((jcall_N81066_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "getOrDefault", jcall_N81066_ja); }) orelse return Inheritance.none(JReturn_32))) orelse return Inheritance.none(JReturn_32)) == (Inheritance.jx((if ((Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(1)) orelse return Inheritance.none(JReturn_32))) |value_N81170| std.ascii.eqlIgnoreCase(value_N81170.bytes, "true") else false)) orelse return Inheritance.none(JReturn_32)));
            }
            if (jcase_33 == 19) {
                _ = (Inheritance.jx(jcall_N81251: { const jcall_N81251_jo = JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.variables); const jcall_N81251_ja = .{ (Inheritance.jx(jcall_N81287: { const jcall_N81287_jo = instruction; const jcall_N81287_ja = .{ (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N81287 (jcall_N81287_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.owner(jcall_N81287_ja[0]); }) orelse return Inheritance.none(JReturn_32)), (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)), (Inheritance.jx(self.saveState()) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N81251 Inheritance.call((jcall_N81251_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "set", jcall_N81251_ja); }) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 20) {
                const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).p(0)) orelse return Inheritance.none(JReturn_32)));
                const owner: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.owner(path)) orelse return Inheritance.none(JReturn_32)));
                if ((Inheritance.jx((JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).has(owner, path)) orelse return Inheritance.none(JReturn_32))) {
                    _ = (Inheritance.jx(self.loadState((Inheritance.jx(Object.toString(Object.of((Inheritance.jx((JavaRc.rd((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).get(owner, path)) orelse return Inheritance.none(JReturn_32))))) orelse return Inheritance.none(JReturn_32)))) orelse return Inheritance.none(JReturn_32));
                }
                
            }
            if (jcase_33 == 21) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "clear", .{  })) orelse return Inheritance.none(JReturn_32));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.visited) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "clear", .{  })) orelse return Inheritance.none(JReturn_32));
                
            }
            if (jcase_33 == 22) {
                return false;
            }
        }
        return true;
    }
};

