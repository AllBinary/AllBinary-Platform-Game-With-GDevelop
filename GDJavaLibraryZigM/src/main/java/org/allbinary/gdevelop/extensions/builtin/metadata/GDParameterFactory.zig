// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDParameterFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    OBJECT: ?*String = null,
    OBJECT_PTR: ?*String = null,
    OBJECT_LIST: ?*String = null,
    OBJECT_LIST_WITHOUT_PICKING: ?*String = null,
    BEHAVIOR: ?*String = null,
    NUMBER: ?*String = null,
    EXPRESSION: ?*String = null,
    CAMERA: ?*String = null,
    FORCE_MULTIPLIER: ?*String = null,
    STRING: ?*String = null,
    LAYER: ?*String = null,
    COLOR: ?*String = null,
    FILE: ?*String = null,
    JOY_AXIS: ?*String = null,
    STRING_WITH_SELECTOR: ?*String = null,
    SCENE_NAME: ?*String = null,
    OBJECT_POINT_NAME: ?*String = null,
    OBJECT_ANIMATION_NAME: ?*String = null,
    VARIABLE: ?*String = null,
    OBJECT_VAR: ?*String = null,
    GLOBAL_VAR: ?*String = null,
    SCENE_VAR: ?*String = null,
    RELATIONAL_OPERATOR: ?*String = null,
    OPERATOR: ?*String = null,
    TRUE_OR_FALSE: ?*String = null,
    YES_OR_NO: ?*String = null,
    var instance: ?*GDParameterFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDParameterFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.OBJECT = String.literal("anyType");
        this.OBJECT_PTR = String.literal("objectPtr");
        this.OBJECT_LIST = String.literal("objectList");
        this.OBJECT_LIST_WITHOUT_PICKING = String.literal("objectListWithoutPicking");
        this.BEHAVIOR = String.literal("behavior");
        this.NUMBER = String.literal("number");
        this.EXPRESSION = String.literal("expression");
        this.CAMERA = String.literal("camera");
        this.FORCE_MULTIPLIER = String.literal("forceMultiplier");
        this.STRING = String.literal("string");
        this.LAYER = String.literal("layer");
        this.COLOR = String.literal("color");
        this.FILE = String.literal("file");
        this.JOY_AXIS = String.literal("joyaxis");
        this.STRING_WITH_SELECTOR = String.literal("stringWithSelector");
        this.SCENE_NAME = String.literal("sceneName");
        this.OBJECT_POINT_NAME = String.literal("objectPointName");
        this.OBJECT_ANIMATION_NAME = String.literal("objectAnimationName");
        this.VARIABLE = String.literal("variable");
        this.OBJECT_VAR = String.literal("objectvar");
        this.GLOBAL_VAR = String.literal("globalvar");
        this.SCENE_VAR = String.literal("scenevar");
        this.RELATIONAL_OPERATOR = String.literal("relationalOperator");
        this.OPERATOR = String.literal("operator");
        this.TRUE_OR_FALSE = String.literal("trueorfale");
        this.YES_OR_NO = String.literal("yesorno");
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDParameterFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDParameterFactory, Inheritance.upcast(?*GDParameterFactory, GDParameterFactory.instance));
    }
    

    pub fn get(self: *Self, parameterType: ?*String) ?*String {
        if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_PTR }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_PTR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_LIST }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_LIST);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_LIST_WITHOUT_PICKING }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_LIST_WITHOUT_PICKING);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.BEHAVIOR }) == 0) {
            return Inheritance.upcast(?*String, self.BEHAVIOR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.NUMBER }) == 0) {
            return Inheritance.upcast(?*String, self.NUMBER);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.EXPRESSION }) == 0) {
            return Inheritance.upcast(?*String, self.EXPRESSION);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.CAMERA }) == 0) {
            return Inheritance.upcast(?*String, self.CAMERA);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.FORCE_MULTIPLIER }) == 0) {
            return Inheritance.upcast(?*String, self.FORCE_MULTIPLIER);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.STRING }) == 0) {
            return Inheritance.upcast(?*String, self.STRING);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.LAYER }) == 0) {
            return Inheritance.upcast(?*String, self.LAYER);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.COLOR }) == 0) {
            return Inheritance.upcast(?*String, self.COLOR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.FILE }) == 0) {
            return Inheritance.upcast(?*String, self.FILE);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.JOY_AXIS }) == 0) {
            return Inheritance.upcast(?*String, self.JOY_AXIS);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.STRING_WITH_SELECTOR }) == 0) {
            return Inheritance.upcast(?*String, self.STRING_WITH_SELECTOR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.SCENE_NAME }) == 0) {
            return Inheritance.upcast(?*String, self.SCENE_NAME);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_POINT_NAME }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_POINT_NAME);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_ANIMATION_NAME }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_ANIMATION_NAME);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.VARIABLE }) == 0) {
            return Inheritance.upcast(?*String, self.VARIABLE);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.OBJECT_VAR }) == 0) {
            return Inheritance.upcast(?*String, self.OBJECT_VAR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.GLOBAL_VAR }) == 0) {
            return Inheritance.upcast(?*String, self.GLOBAL_VAR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.SCENE_VAR }) == 0) {
            return Inheritance.upcast(?*String, self.SCENE_VAR);
        } else if (Inheritance.call(parameterType.?, "compareTo", .{ self.RELATIONAL_OPERATOR }) == 0) {
            return Inheritance.upcast(?*String, self.RELATIONAL_OPERATOR);
        } else {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
    }
    

    pub fn isObject(self: *Self, parameterType: ?*String) bool {
        return Object.same(parameterType, self.OBJECT) or Object.same(parameterType, self.OBJECT_PTR) or Object.same(parameterType, self.OBJECT_LIST) or Object.same(parameterType, self.OBJECT_LIST_WITHOUT_PICKING);
    }
    

    pub fn isBehavior(self: *Self, parameterType: ?*String) bool {
        return Object.same(parameterType, self.BEHAVIOR);
    }
    

    pub fn isExpression(self: *Self, @"type": ?*String, parameterType: ?*String) bool {
        if (Object.same(@"type", self.NUMBER)) {
            return Object.same(parameterType, self.EXPRESSION) or Object.same(parameterType, self.CAMERA) or Object.same(parameterType, self.FORCE_MULTIPLIER);
        } else if (Object.same(@"type", String.literal("string"))) {
            return Object.same(parameterType, self.STRING) or Object.same(parameterType, self.LAYER) or Object.same(parameterType, self.COLOR) or Object.same(parameterType, self.FILE) or Object.same(parameterType, self.JOY_AXIS) or Object.same(parameterType, self.STRING_WITH_SELECTOR) or Object.same(parameterType, self.SCENE_NAME) or Object.same(parameterType, self.OBJECT_POINT_NAME) or Object.same(parameterType, self.OBJECT_ANIMATION_NAME);
        } else if (Object.same(@"type", self.VARIABLE)) {
            return Object.same(parameterType, self.OBJECT_VAR) or Object.same(parameterType, self.GLOBAL_VAR) or Object.same(parameterType, self.SCENE_VAR);
        }
        return false;
    }
};

