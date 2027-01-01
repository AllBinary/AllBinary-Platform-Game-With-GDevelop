// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDParameterFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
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
    pub var instance: ?*GDParameterFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDParameterFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory");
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
        JavaRc.store(&this.OBJECT, String.literal("anyType"));
        JavaRc.store(&this.OBJECT_PTR, String.literal("objectPtr"));
        JavaRc.store(&this.OBJECT_LIST, String.literal("objectList"));
        JavaRc.store(&this.OBJECT_LIST_WITHOUT_PICKING, String.literal("objectListWithoutPicking"));
        JavaRc.store(&this.BEHAVIOR, String.literal("behavior"));
        JavaRc.store(&this.NUMBER, String.literal("number"));
        JavaRc.store(&this.EXPRESSION, String.literal("expression"));
        JavaRc.store(&this.CAMERA, String.literal("camera"));
        JavaRc.store(&this.FORCE_MULTIPLIER, String.literal("forceMultiplier"));
        JavaRc.store(&this.STRING, String.literal("string"));
        JavaRc.store(&this.LAYER, String.literal("layer"));
        JavaRc.store(&this.COLOR, String.literal("color"));
        JavaRc.store(&this.FILE, String.literal("file"));
        JavaRc.store(&this.JOY_AXIS, String.literal("joyaxis"));
        JavaRc.store(&this.STRING_WITH_SELECTOR, String.literal("stringWithSelector"));
        JavaRc.store(&this.SCENE_NAME, String.literal("sceneName"));
        JavaRc.store(&this.OBJECT_POINT_NAME, String.literal("objectPointName"));
        JavaRc.store(&this.OBJECT_ANIMATION_NAME, String.literal("objectAnimationName"));
        JavaRc.store(&this.VARIABLE, String.literal("variable"));
        JavaRc.store(&this.OBJECT_VAR, String.literal("objectvar"));
        JavaRc.store(&this.GLOBAL_VAR, String.literal("globalvar"));
        JavaRc.store(&this.SCENE_VAR, String.literal("scenevar"));
        JavaRc.store(&this.RELATIONAL_OPERATOR, String.literal("relationalOperator"));
        JavaRc.store(&this.OPERATOR, String.literal("operator"));
        JavaRc.store(&this.TRUE_OR_FALSE, String.literal("trueorfale"));
        JavaRc.store(&this.YES_OR_NO, String.literal("yesorno"));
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
    

    pub fn getInstance() ?*GDParameterFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDParameterFactory);
        return Inheritance.upcast(?*GDParameterFactory, Inheritance.upcast(?*GDParameterFactory, JavaRc.rd(GDParameterFactory.instance)));
    }
    

    pub fn get(self: *Self, parameterType: ?*String) ?*String {
        const JReturn_2 = ?*String;
        if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_PTR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_PTR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_LIST) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_LIST));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_LIST_WITHOUT_PICKING) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_LIST_WITHOUT_PICKING));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.BEHAVIOR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.BEHAVIOR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.NUMBER) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.NUMBER));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.EXPRESSION) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.EXPRESSION));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.CAMERA) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.CAMERA));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.FORCE_MULTIPLIER) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.FORCE_MULTIPLIER));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.STRING) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.STRING));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.LAYER) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.LAYER));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.COLOR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.COLOR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.FILE) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.FILE));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.JOY_AXIS) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.JOY_AXIS));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.STRING_WITH_SELECTOR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.STRING_WITH_SELECTOR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.SCENE_NAME) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.SCENE_NAME));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_POINT_NAME) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_POINT_NAME));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_ANIMATION_NAME) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_ANIMATION_NAME));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.VARIABLE) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.VARIABLE));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.OBJECT_VAR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.OBJECT_VAR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.GLOBAL_VAR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.GLOBAL_VAR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.SCENE_VAR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.SCENE_VAR));
        } else if (((Inheritance.jx(Inheritance.call((parameterType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.RELATIONAL_OPERATOR) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.RELATIONAL_OPERATOR));
        } else {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
        }
    }
    

    pub fn isObject(self: *Self, parameterType: ?*String) bool {
        return (((Object.same(parameterType, JavaRc.rd(self.OBJECT)) or Object.same(parameterType, JavaRc.rd(self.OBJECT_PTR))) or Object.same(parameterType, JavaRc.rd(self.OBJECT_LIST))) or Object.same(parameterType, JavaRc.rd(self.OBJECT_LIST_WITHOUT_PICKING)));
    }
    

    pub fn isBehavior(self: *Self, parameterType: ?*String) bool {
        return Object.same(parameterType, JavaRc.rd(self.BEHAVIOR));
    }
    

    pub fn isExpression(self: *Self, @"type": ?*String, parameterType: ?*String) bool {
        if (Object.same(@"type", JavaRc.rd(self.NUMBER))) {
            return ((Object.same(parameterType, JavaRc.rd(self.EXPRESSION)) or Object.same(parameterType, JavaRc.rd(self.CAMERA))) or Object.same(parameterType, JavaRc.rd(self.FORCE_MULTIPLIER)));
        } else if (Object.same(@"type", String.literal("string"))) {
            return ((((((((Object.same(parameterType, JavaRc.rd(self.STRING)) or Object.same(parameterType, JavaRc.rd(self.LAYER))) or Object.same(parameterType, JavaRc.rd(self.COLOR))) or Object.same(parameterType, JavaRc.rd(self.FILE))) or Object.same(parameterType, JavaRc.rd(self.JOY_AXIS))) or Object.same(parameterType, JavaRc.rd(self.STRING_WITH_SELECTOR))) or Object.same(parameterType, JavaRc.rd(self.SCENE_NAME))) or Object.same(parameterType, JavaRc.rd(self.OBJECT_POINT_NAME))) or Object.same(parameterType, JavaRc.rd(self.OBJECT_ANIMATION_NAME)));
        } else if (Object.same(@"type", JavaRc.rd(self.VARIABLE))) {
            return ((Object.same(parameterType, JavaRc.rd(self.OBJECT_VAR)) or Object.same(parameterType, JavaRc.rd(self.GLOBAL_VAR))) or Object.same(parameterType, JavaRc.rd(self.SCENE_VAR)));
        }
        return false;
    }
};

