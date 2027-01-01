// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashSet = @import("java/util/HashSet.zig").HashSet;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDInstructionVariables = @import("org/allbinary/game/canvas/GDInstructionVariables.zig").GDInstructionVariables;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;
const Math = @import("java/lang/Math.zig").Math;

// Updates position relative to the layer's current position, including camera scrolling. 
pub const GDPositionTweens = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPositionTweens";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    lockObject: ?Object = null,
    active: ?*ArrayList = null,
    sceneTransitions: ?*ArrayList = null,
    cameraTransitions: ?*ArrayList = null,
    completed: ?*WeakHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.lockObject, (Inheritance.jx(Object.create()) orelse return));
        JavaRc.store(&this.active, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.sceneTransitions, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.cameraTransitions, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.completed, (Inheritance.jx(WeakHashMap.create()) orelse return));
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
    

    pub fn eased(t: f64, easing: ?*String) f64 {
        const JReturn_1 = f64;
        var progress_: f64 = 0.0;
        if (((Inheritance.jx(Inheritance.call(String.literal("swingFrom").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1)) or (Inheritance.jx(Inheritance.call(String.literal("easeInBack").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1)))) {
            progress_ = ((t * t) * (((@as(f64, 2.70158) * t) - @as(f64, 1.70158))));
        } else if (((Inheritance.jx(Inheritance.call(String.literal("swingTo").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1)) or (Inheritance.jx(Inheritance.call(String.literal("easeOutBack").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1)))) {
            const u: f64 = (t - @as(f64, @floatFromInt(@as(i32, 1))));
            progress_ = (((u * u) * (((@as(f64, 2.70158) * u) + @as(f64, 1.70158)))) + @as(f64, @floatFromInt(@as(i32, 1))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("bouncePast").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            const center: f64 = (if ((t < (@as(f64, @floatFromInt(@as(i32, 1))) / @as(f64, 2.75)))) @as(f64, @floatFromInt(@as(i32, 0))) else (if ((t < (@as(f64, @floatFromInt(@as(i32, 2))) / @as(f64, 2.75)))) @as(f64, 1.5) else (if ((t < (@as(f64, 2.5) / @as(f64, 2.75)))) @as(f64, 2.25) else @as(f64, 2.625))));
            const distance: f64 = ((@as(f64, 2.75) * t) - center);
            progress_ = (if ((center == @as(f64, @floatFromInt(@as(i32, 0))))) (distance * distance) else (((if ((center == @as(f64, 1.5))) @as(f64, 1.25) else (if ((center == @as(f64, 2.25))) @as(f64, 1.0625) else @as(f64, 1.015625)))) - (distance * distance)));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeOutQuad").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (t * ((@as(f64, @floatFromInt(@as(i32, 2))) - t)));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutQuad").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (if ((t < @as(f64, 0.5))) ((@as(f64, @floatFromInt(@as(i32, 2))) * t) * t) else (@as(f64, @floatFromInt(@as(i32, 1))) - ((@as(f64, @floatFromInt(@as(i32, 2))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t)))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutCubic").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (if ((t < @as(f64, 0.5))) (((@as(f64, @floatFromInt(@as(i32, 4))) * t) * t) * t) else (@as(f64, @floatFromInt(@as(i32, 1))) - (((@as(f64, @floatFromInt(@as(i32, 4))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t)))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutSine").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (((@as(f64, @floatFromInt(@as(i32, 1))) - @cos((t * @as(f64, std.math.pi))))) / @as(f64, @floatFromInt(@as(i32, 2))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeOutSine").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = @sin(((t * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 2)))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeOutExpo").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (if ((t >= @as(f64, @floatFromInt(@as(i32, 1))))) @as(f64, @floatFromInt(@as(i32, 1))) else (@as(f64, @floatFromInt(@as(i32, 1))) - std.math.pow(f64, @as(f64, @floatFromInt(@as(i32, 2))), (@as(f64, @floatFromInt(-10)) * t))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeOutCubic").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            const inverse: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) - t);
            progress_ = (@as(f64, @floatFromInt(@as(i32, 1))) - ((inverse * inverse) * inverse));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeInCirc").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = (@as(f64, @floatFromInt(@as(i32, 1))) - @sqrt(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (@as(f64, @floatFromInt(@as(i32, 1))) - (t * t)))));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("easeInCubic").?, "equals", .{ easing })) orelse return Inheritance.none(JReturn_1))) {
            progress_ = ((t * t) * t);
        } else {
            progress_ = t;
        }
        return progress_;
    }
    

    pub fn startCamera(self: *Self, state: ?*GDInstructionState, name: ?*String, layer: ?*String, x: f64, y: f64, easing: ?*String, duration: i64) void {
        {
            const monitor_N70186 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N70186.enter();
            defer monitor_N70186.exit();
            {
                var i: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((i >= @as(i32, 0))) : (i -%= 1) {
                const jrcl_N70195 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70195);
                const prior: ?*CameraTransition = Inheritance.upcast(?*CameraTransition, Inheritance.cast(?*CameraTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)));
                if (((Inheritance.jx(Inheritance.call((JavaRc.rd((prior orelse { Inheritance.raiseNull(); return; }).name) orelse { Inheritance.raiseNull(); return; }), "equals", .{ name })) orelse return) or (Inheritance.jx(Inheritance.call((JavaRc.rd((prior orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "equals", .{ layer })) orelse return))) {
                    _ = Inheritance.cast(?*CameraTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ i })) orelse return));
                }
                }
            }
            const camera: ?*CameraTransition = (Inheritance.jx(CameraTransition.create7(state, name, layer, x, y, easing, duration)) orelse return);
            if (!(Inheritance.jx((camera orelse { Inheritance.raiseNull(); return; }).update((camera orelse { Inheritance.raiseNull(); return; }).start_Field)) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "add", .{ camera })) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn startSceneVariable(self: *Self, scene: ?*GDSceneGlobals, variables: ?*GDInstructionVariables, name: ?*String, path: ?*String, target: f64, easing: ?*String, start_: i64, duration: i64) void {
        {
            const monitor_N72554 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N72554.enter();
            defer monitor_N72554.exit();
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N72563 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72563);
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.cast(?*SceneTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)) orelse { Inheritance.raiseNull(); return; }).name) orelse { Inheritance.raiseNull(); return; }), "equals", .{ name })) orelse return)) {
                    _ = Inheritance.cast(?*SceneTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                }
                }
            }
            const transition: ?*SceneTransition = (Inheritance.jx(SceneTransition.create8(scene, variables, name, path, target, easing, start_, duration)) orelse return);
            if (!(Inheritance.jx((transition orelse { Inheritance.raiseNull(); return; }).update(start_)) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "add", .{ transition })) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn startVariable(self: *Self, layer: ?*GDGameLayer, name: ?*String, path: ?*String, variables: ?*GDInstructionVariables, target: f64, easing: ?*String, start_: i64, duration: i64, destroy: bool) void {
        _ = Inheritance.call(self, "schedule", .{ (Inheritance.jx(VariableTransition.create9(layer, name, path, variables, target, easing, start_, duration, destroy)) orelse return) });
    }
    

    // throws Exception
    pub fn stop(self: *Self, layer: ?*GDGameLayer, name: ?*String, finish: bool) void {
        {
            const monitor_N78241 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N78241.enter();
            defer monitor_N78241.exit();
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N78250 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78250);
                const item: ?*Transition = Inheritance.upcast(?*Transition, Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
                if ((Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).layer), layer) and (Inheritance.jx(Inheritance.call((JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).name) orelse { Inheritance.raiseNull(); return; }), "equals", .{ name })) orelse return))) {
                    _ = Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                    if ((finish and (Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).update(((item orelse { Inheritance.raiseNull(); return; }).start_Field +% (item orelse { Inheritance.raiseNull(); return; }).duration))) orelse return))) {
                        _ = (Inheritance.jx(self.complete(item)) orelse return);
                    }
                }
                }
            }
        }
    }
    

    pub fn clear(self: *Self) void {
        {
            const monitor_N78941 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N78941.enter();
            defer monitor_N78941.exit();
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        }
    }
    

    pub fn finished(self: *Self, layer: ?*GDGameLayer, name: ?*String) bool {
        const JReturn_20 = bool;
        {
            const monitor_N79113 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return Inheritance.none(JReturn_20);
            _ = monitor_N79113.enter();
            defer monitor_N79113.exit();
            return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_20)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_20))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "contains", .{ name })) orelse return Inheritance.none(JReturn_20)));
        }
    }
    

    // throws Exception
    pub fn complete(self: *Self, transition: ?*Transition) void {
        if ((!Object.same(JavaRc.rd(Inheritance.fieldPointer(((transition orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd((transition orelse { Inheritance.raiseNull(); return; }).owner)) or (Inheritance.jx((JavaRc.rd((transition orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            _ = Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "remove", .{ JavaRc.rd((transition orelse { Inheritance.raiseNull(); return; }).owner) })) orelse return));
            return;
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer(((transition orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N79606: { const jcall_N79606_jo = JavaRc.rd(self.completed); const jcall_N79606_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((transition orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N79606 Inheritance.call((jcall_N79606_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N79606_ja); }) orelse return));
        }
        _ = Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(((transition orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd((transition orelse { Inheritance.raiseNull(); return; }).name) });
    }
    

    pub fn progress(self: *Self, layer: ?*GDGameLayer, name: ?*String, now: i64) f64 {
        const JReturn_22 = f64;
        {
            const monitor_N79861 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return Inheritance.none(JReturn_22);
            _ = monitor_N79861.enter();
            defer monitor_N79861.exit();
            for ((Inheritance.jx(Inheritance.forEachItems(?*Transition, JavaRc.rd(self.active))) orelse return Inheritance.none(JReturn_22))) |item| {
                const jrcl_N79870 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79870);
                _ = JavaRc.rd(item);
                if (((Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).layer), layer) and Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).owner), JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "gdObject").*))) and (Inheritance.jx(Inheritance.call((JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).name) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "equals", .{ name })) orelse return Inheritance.none(JReturn_22)))) {
                    return (item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).progress(now);
                }
            }
            return (if ((Inheritance.jx(self.finished(layer, name)) orelse return Inheritance.none(JReturn_22))) @as(f64, 1.0) else @as(f64, 0.0));
        }
    }
    

    pub fn playing(self: *Self, layer: ?*GDGameLayer, name: ?*String) bool {
        const JReturn_24 = bool;
        {
            const monitor_N80309 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return Inheritance.none(JReturn_24);
            _ = monitor_N80309.enter();
            defer monitor_N80309.exit();
            for ((Inheritance.jx(Inheritance.forEachItems(?*Transition, JavaRc.rd(self.active))) orelse return Inheritance.none(JReturn_24))) |item| {
                const jrcl_N80318 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80318);
                _ = JavaRc.rd(item);
                if (((Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).layer), layer) and Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).owner), JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "gdObject").*))) and (Inheritance.jx(Inheritance.call((JavaRc.rd((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).name) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "equals", .{ name })) orelse return Inheritance.none(JReturn_24)))) {
                    return true;
                }
            }
            return false;
        }
    }
    

    // throws Exception
    pub fn start(self: *Self, layer: ?*GDGameLayer, name: ?*String, horizontal: bool, target: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        _ = self.schedule((Inheritance.jx(Transition.create8(layer, name, horizontal, target, easing, now, duration, destroy)) orelse return));
    }
    

    // throws Exception
    pub fn startSize(self: *Self, layer: ?*GDGameLayer, name: ?*String, width: bool, target: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        const item: ?*Transition = (Inheritance.jx(Transition.create8(layer, name, width, target, easing, now, duration, destroy)) orelse return);
        (item orelse { Inheritance.raiseNull(); return; }).resizing = true;
        (item orelse { Inheritance.raiseNull(); return; }).initialSize = (if (width) Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").* else Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*);
        (item orelse { Inheritance.raiseNull(); return; }).distance = (target - @as(f64, @floatFromInt((item orelse { Inheritance.raiseNull(); return; }).initialSize)));
        _ = self.schedule(item);
    }
    

    // throws Exception
    pub fn startOpacity(self: *Self, layer: ?*GDGameLayer, name: ?*String, target: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        const transition: ?*Transition = (Inheritance.jx(Transition.create8(layer, name, true, @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))), easing, now, duration, destroy)) orelse return);
        (transition orelse { Inheritance.raiseNull(); return; }).alpha = true;
        (transition orelse { Inheritance.raiseNull(); return; }).initialOpacity = Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "opacity").*;
        _ = value_N81840: { const value_N81840_jo = transition; const value_N81840_jv = (Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 255))), target)) - @as(f64, @floatCast((transition orelse { Inheritance.raiseNull(); return; }).initialOpacity))); Inheritance.fieldPointer((value_N81840_jo orelse { Inheritance.raiseNull(); return; }), "distance").* = value_N81840_jv; break :value_N81840 {}; };
        _ = self.schedule(transition);
    }
    

    // throws Exception
    pub fn startScale(self: *Self, layer: ?*GDGameLayer, name: ?*String, x: f64, y: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        const transition: ?*Transition = (Inheritance.jx(Transition.create8(layer, name, true, @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))), easing, now, duration, destroy)) orelse return);
        (transition orelse { Inheritance.raiseNull(); return; }).scaling = true;
        (transition orelse { Inheritance.raiseNull(); return; }).initialScaleX = Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleX").*;
        (transition orelse { Inheritance.raiseNull(); return; }).initialScaleY = Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleY").*;
        (transition orelse { Inheritance.raiseNull(); return; }).distance = (x - @as(f64, @floatCast((transition orelse { Inheritance.raiseNull(); return; }).initialScaleX)));
        (transition orelse { Inheritance.raiseNull(); return; }).otherDistance = (y - @as(f64, @floatCast((transition orelse { Inheritance.raiseNull(); return; }).initialScaleY)));
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).setScalable()) orelse return);
        _ = self.schedule(transition);
    }
    

    // throws Exception
    pub fn startAngle(self: *Self, layer: ?*GDGameLayer, name: ?*String, target: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        const transition: ?*Transition = (Inheritance.jx(Transition.create8(layer, name, true, @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))), easing, now, duration, destroy)) orelse return);
        (transition orelse { Inheritance.raiseNull(); return; }).angular = true;
        _ = value_N83115: { const value_N83115_jo = transition; const value_N83115_jv = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return); Inheritance.fieldPointer((value_N83115_jo orelse { Inheritance.raiseNull(); return; }), "initialAngle").* = value_N83115_jv; break :value_N83115 {}; };
        (transition orelse { Inheritance.raiseNull(); return; }).distance = (target - @as(f64, @floatFromInt((transition orelse { Inheritance.raiseNull(); return; }).initialAngle)));
        _ = self.schedule(transition);
    }
    

    // throws Exception
    pub fn startPosition(self: *Self, layer: ?*GDGameLayer, name: ?*String, x: f64, y: f64, easing: ?*String, now: i64, duration: i64, destroy: bool) void {
        const transition: ?*Transition = (Inheritance.jx(Transition.create8(layer, name, true, x, easing, now, duration, destroy)) orelse return);
        _ = value_N83614: { const value_N83614_jo = transition; const value_N83614_jv = (y - @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)))); Inheritance.fieldPointer((value_N83614_jo orelse { Inheritance.raiseNull(); return; }), "otherDistance").* = value_N83614_jv; break :value_N83614 {}; };
        _ = self.schedule(transition);
    }
    

    // throws Exception
    pub fn schedule(self: *Self, next: ?*Transition) void {
        {
            const monitor_N83930 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N83930.enter();
            defer monitor_N83930.exit();
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N83939 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83939);
                const item: ?*Transition = Inheritance.upcast(?*Transition, Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
                if ((Object.same(JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).layer), JavaRc.rd((next orelse { Inheritance.raiseNull(); return; }).layer)) and (Inheritance.jx(Inheritance.call((JavaRc.rd((item orelse { Inheritance.raiseNull(); return; }).name) orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd((next orelse { Inheritance.raiseNull(); return; }).name) })) orelse return))) {
                    _ = Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                }
                }
            }
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer(((next orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.completed) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(((next orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ JavaRc.rd((next orelse { Inheritance.raiseNull(); return; }).name) })) orelse return);
            }
            if ((Inheritance.jx((next orelse { Inheritance.raiseNull(); return; }).update((next orelse { Inheritance.raiseNull(); return; }).start_Field)) orelse return)) {
                _ = (Inheritance.jx(self.complete(next)) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "add", .{ next })) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn update(self: *Self, now: i64) void {
        {
            const monitor_N84714 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N84714.enter();
            defer monitor_N84714.exit();
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N84723 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84723);
                if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*CameraTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "update", .{ now })) orelse return)) {
                    _ = Inheritance.cast(?*CameraTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTransitions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                }
                }
            }
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N84965 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84965);
                if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*SceneTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "update", .{ now })) orelse return)) {
                    _ = Inheritance.cast(?*SceneTransition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneTransitions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                }
                }
            }
            {
                var index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((index >= @as(i32, 0))) : (index -%= 1) {
                const jrcl_N85207 = JavaRc.enter(); defer JavaRc.leave(jrcl_N85207);
                const transition: ?*Transition = Inheritance.upcast(?*Transition, Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
                if ((Inheritance.jx((transition orelse { Inheritance.raiseNull(); return; }).update(now)) orelse return)) {
                    _ = Inheritance.cast(?*Transition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
                    _ = (Inheritance.jx(self.complete(transition)) orelse return);
                }
                }
            }
        }
    }
    pub const CameraTransition = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.CameraTransition";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        state: ?*GDInstructionState = null,
        name: ?*String = null,
        layer: ?*String = null,
        easing: ?*String = null,
        fromX: i32 = 0,
        fromY: i32 = 0,
        toX: f64 = 0.0,
        toY: f64 = 0.0,
        start_Field: i64 = 0,
        duration: i64 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create7(state: ?*GDInstructionState, name: ?*String, layer: ?*String, x: f64, y: f64, easing: ?*String, duration: i64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit7(state, name, layer, x, y, easing, duration);
            return this;
        }

        pub fn jinit7(this: *Self1, state: ?*GDInstructionState, name: ?*String, layer: ?*String, x: f64, y: f64, easing: ?*String, duration: i64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.state, state);
            JavaRc.store(&this.name, name);
            JavaRc.store(&this.layer, layer);
            JavaRc.store(&this.easing, easing);
            this.fromX = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).cameraLeft(layer)) orelse return);
            this.fromY = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).cameraTop(layer)) orelse return);
            this.toX = x;
            this.toY = y;
            this.start_Field = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).sceneTime()) orelse return);
            this.duration = duration;
        }
        

        pub fn update(self: *Self1, now: i64) bool {
            const JReturn_3 = bool;
            const t: f64 = (if ((self.duration <= @as(i64, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (@as(f64, @floatFromInt(((now -% self.start_Field)))) / @as(f64, @floatFromInt(self.duration))))));
            const progress_: f64 = (if ((t >= @as(f64, @floatFromInt(@as(i32, 1))))) @as(f64, @floatFromInt(@as(i32, 1))) else (Inheritance.jx(GDPositionTweens.eased(t, JavaRc.rd(self.easing))) orelse return Inheritance.none(JReturn_3)));
            _ = (Inheritance.jx(jcall_N69810: { const jcall_N69810_jo = JavaRc.rd(self.state); const jcall_N69810_ja = .{ JavaRc.rd(self.layer), Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.fromX)) + (((self.toX - @as(f64, @floatFromInt(self.fromX)))) * progress_)))), Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.fromY)) + (((self.toY - @as(f64, @floatFromInt(self.fromY)))) * progress_)))) }; break :jcall_N69810 (jcall_N69810_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).centerWorldView(jcall_N69810_ja[0], jcall_N69810_ja[1], jcall_N69810_ja[2]); }) orelse return Inheritance.none(JReturn_3));
            return (t >= @as(f64, @floatFromInt(@as(i32, 1))));
        }
    };
    pub const SceneTransition = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.SceneTransition";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        scene: ?*GDSceneGlobals = null,
        variables: ?*GDInstructionVariables = null,
        name: ?*String = null,
        path: ?*String = null,
        easing: ?*String = null,
        initial: f64 = 0.0,
        target: f64 = 0.0,
        start_Field: i64 = 0,
        duration: i64 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create8(scene: ?*GDSceneGlobals, variables: ?*GDInstructionVariables, name: ?*String, path: ?*String, target: f64, easing: ?*String, start_: i64, duration: i64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit8(scene, variables, name, path, target, easing, start_, duration);
            return this;
        }

        pub fn jinit8(this: *Self1, scene: ?*GDSceneGlobals, variables: ?*GDInstructionVariables, name: ?*String, path: ?*String, target: f64, easing: ?*String, start_: i64, duration: i64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.scene, scene);
            JavaRc.store(&this.variables, variables);
            JavaRc.store(&this.name, name);
            JavaRc.store(&this.path, path);
            this.target = target;
            JavaRc.store(&this.easing, easing);
            this.start_Field = start_;
            this.duration = duration;
            const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((variables orelse { Inheritance.raiseNull(); return; }), "get", .{ scene, path })) orelse return));
            this.initial = (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "doubleValue", .{  })) orelse return) else @as(f64, @floatFromInt(@as(i32, 0))));
        }
        

        // throws Exception
        pub fn update(self: *Self1, now: i64) bool {
            const JReturn_7 = bool;
            const t: f64 = (if ((self.duration <= @as(i64, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (@as(f64, @floatFromInt(((now -% self.start_Field)))) / @as(f64, @floatFromInt(self.duration))))));
            const value: f64 = (if ((t >= @as(f64, @floatFromInt(@as(i32, 1))))) self.target else (self.initial + (((self.target - self.initial)) * (Inheritance.jx(GDPositionTweens.eased(t, JavaRc.rd(self.easing))) orelse return Inheritance.none(JReturn_7)))));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "set", .{ JavaRc.rd(self.scene), JavaRc.rd(self.path), Inheritance.box(@as(f64, value)) })) orelse return Inheritance.none(JReturn_7));
            return (t >= @as(f64, @floatFromInt(@as(i32, 1))));
        }
    };
    pub const Transition = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Transition";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layer: ?*GDGameLayer = null,
        owner: ?*GDObject = null,
        name: ?*String = null,
        horizontal: bool = false,
        distance: f64 = 0.0,
        angular: bool = false,
        resizing: bool = false,
        scaling: bool = false,
        initialScaleX: f32 = 0.0,
        initialScaleY: f32 = 0.0,
        initialSize: i32 = 0,
        alpha: bool = false,
        initialOpacity: f32 = 0.0,
        initialAngle: i32 = 0,
        easing: ?*String = null,
        start_Field: i64 = 0,
        duration: i64 = 0,
        destroy: bool = false,
        advanced: i32 = 0,
        otherDistance: f64 = 0.0,
        otherAdvanced: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create8(layer: ?*GDGameLayer, name: ?*String, horizontal: bool, target: f64, easing: ?*String, start_: i64, duration: i64, destroy: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit8(layer, name, horizontal, target, easing, start_, duration, destroy);
            return this;
        }

        pub fn jinit8(this: *Self1, layer: ?*GDGameLayer, name: ?*String, horizontal: bool, target: f64, easing: ?*String, start_: i64, duration: i64, destroy: bool) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.layer, Inheritance.upcast(@TypeOf(this.layer), layer));
            JavaRc.store(&this.owner, Inheritance.upcast(@TypeOf(this.owner), Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            JavaRc.store(&this.name, name);
            this.horizontal = horizontal;
            this.distance = (target - @as(f64, @floatFromInt(((if (horizontal) (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) else (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))))));
            JavaRc.store(&this.easing, easing);
            this.start_Field = start_;
            this.duration = duration;
            this.destroy = destroy;
        }
        

        pub fn progress(self: *Self1, now: i64) f64 {
            return (if ((self.duration <= @as(i64, 0))) @as(f64, 1.0) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (@as(f64, @floatFromInt(((now -% self.start_Field)))) / @as(f64, @floatFromInt(self.duration))))));
        }
        

        // throws Exception
        pub fn update(self: *Self1, now: i64) bool {
            const JReturn_12 = bool;
            if ((!Object.same(JavaRc.rd(Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "gdObject").*), JavaRc.rd(self.owner)) or (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).isDestroyed()) orelse return Inheritance.none(JReturn_12)))) {
                return true;
            }
            const t: f64 = (Inheritance.jx(Inheritance.call(self, "progress", .{ now })) orelse return Inheritance.none(JReturn_12));
            _ = (Inheritance.jx(Inheritance.call(self, "apply", .{ (Inheritance.jx(GDPositionTweens.eased(t, JavaRc.rd(self.easing))) orelse return Inheritance.none(JReturn_12)) })) orelse return Inheritance.none(JReturn_12));
            if (((t >= @as(f64, @floatFromInt(@as(i32, 1)))) and self.destroy)) {
                _ = (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).setDestroyed(true)) orelse return Inheritance.none(JReturn_12));
            }
            return (t >= @as(f64, @floatFromInt(@as(i32, 1))));
        }
        

        // throws Exception
        pub fn apply(self: *Self1, progress_: f64) void {
            const amount: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (self.distance * progress_)));
            const delta: i32 = (amount -% self.advanced);
            self.advanced = amount;
            const otherAmount: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (self.otherDistance * progress_)));
            const otherDelta: i32 = (otherAmount -% self.otherAdvanced);
            self.otherAdvanced = otherAmount;
            if (self.scaling) {
                Inheritance.fieldPointer((JavaRc.rd(self.owner) orelse { Inheritance.raiseNull(); return; }), "scaleX").* = @as(f32, @floatCast(((@as(f64, @floatCast(self.initialScaleX)) + (self.distance * progress_)))));
                Inheritance.fieldPointer((JavaRc.rd(self.owner) orelse { Inheritance.raiseNull(); return; }), "scaleY").* = @as(f32, @floatCast(((@as(f64, @floatCast(self.initialScaleY)) + (self.otherDistance * progress_)))));
                _ = (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            } else if (self.resizing) {
                const dimension: i32 = Inheritance.larger(i32, @as(i32, 0), (self.initialSize +% amount));
                _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).updateSize((if (self.horizontal) dimension else Inheritance.fieldPointer((Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), (if (self.horizontal) Inheritance.fieldPointer((Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").* else dimension))) orelse return);
                _ = (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }).updateSize()) orelse return);
            } else if (self.alpha) {
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "opacity").* = @as(f32, @floatCast(((@as(f64, @floatCast(self.initialOpacity)) + (self.distance * progress_)))));
                _ = (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            } else if (self.angular) {
                if ((delta != @as(i32, 0))) {
                    _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).setAngle2(Inheritance.number(i16, ((self.initialAngle +% amount))), JavaRc.rd(self.layer))) orelse return);
                }
            } else if (((delta != @as(i32, 0)) or (otherDelta != @as(i32, 0)))) {
                _ = (Inheritance.jx(jcall_N75554: { const jcall_N75554_jo = JavaRc.rd(self.layer); const jcall_N75554_ja = .{ ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% ((if (self.horizontal) delta else otherDelta))), ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% ((if (self.horizontal) otherDelta else delta))), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N75554 (jcall_N75554_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N75554_ja[0], jcall_N75554_ja[1], jcall_N75554_ja[2]); }) orelse return);
                _ = (Inheritance.jx((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            }
        }
    };
    pub const VariableTransition = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.VariableTransition";
        base: Transition = undefined,
        variables: ?*GDInstructionVariables = null,
        path: ?*String = null,
        initial: f64 = 0.0,
        target: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
    }
        

        pub fn create9(layer: ?*GDGameLayer, name: ?*String, path: ?*String, variables: ?*GDInstructionVariables, target: f64, easing: ?*String, start_: i64, duration: i64, destroy: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit9(layer, name, path, variables, target, easing, start_, duration, destroy);
            return this;
        }

        pub fn jinit9(this: *Self1, layer: ?*GDGameLayer, name: ?*String, path: ?*String, variables: ?*GDInstructionVariables, target: f64, easing: ?*String, start_: i64, duration: i64, destroy: bool) void {
            _ = &this;
            Inheritance.construct(&this.base, "create8", .{ layer, name, true, @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))), easing, start_, duration, destroy }); if (Inheritance.thrown()) return;
            this.initFields();
            JavaRc.store(&this.variables, variables);
            JavaRc.store(&this.path, path);
            this.target = target;
            const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((variables orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer(this, "owner").*), path })) orelse return));
            this.initial = (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "doubleValue", .{  })) orelse return) else @as(f64, 0.0));
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn apply(self: *Self1, progress_: f64) void {
            _ = Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer(self, "owner").*), JavaRc.rd(self.path), Inheritance.box(@as(f64, (if ((progress_ == @as(f64, 1.0))) self.target else (self.initial + (((self.target - self.initial)) * progress_))))) });
        }
    };
};

