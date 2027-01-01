// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Exception = @import("java/lang/Exception.zig").Exception;

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
pub const GDObjectSpawner = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDObjectSpawner";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    children: ?*ArrayList = null,
    maximum: i32 = 0,
    offsetX: i32 = 0,
    offsetY: i32 = 0,
    last: i64 = 0,
    full: bool = false,
    unlimited: bool = false,
    capacity_Field: i32 = 0,
    period_Field: f64 = 0.0,
    spawned: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.children, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
        
        
        
        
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
    

    pub fn configure(self: *Self, period_: f64, capacity_: i32, maximum: i32, offsetX: i32, offsetY: i32, unlimited: bool) void {
        self.period_Field = period_;
        self.capacity_Field = capacity_;
        self.maximum = maximum;
        self.offsetX = offsetX;
        self.offsetY = offsetY;
        self.unlimited = unlimited;
    }
    

    pub fn capacity(self: *Self) i32 {
        return self.capacity_Field;
    }
    

    pub fn period(self: *Self) f64 {
        return self.period_Field;
    }
    

    pub fn active(self: *Self) i32 {
        const JReturn_4 = i32;
        return Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "size", .{  });
    }
    

    // throws Exception
    pub fn spawn(self: *Self, state: ?*GDInstructionState, owner: ?*GDGameLayer, target: ?*GDExtensionObjectList) void {
        self.spawned = false;
        const now: i64 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).sceneTime()) orelse return);
        {
            var i: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N66534 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66534);
            const child: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)));
            if (((Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }), "contains", .{ child })) orelse return))) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return; }), "remove", .{ i })) orelse return));
            }
            }
        }
        if (((self.maximum > @as(i32, 0)) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) >= self.maximum))) {
            self.full = true;
            return;
        }
        if ((self.full or (now < self.last))) {
            self.last = now;
            self.full = false;
        }
        if ((((!self.unlimited and (self.capacity_Field <= @as(i32, 0)))) or (@as(f64, @floatFromInt((now -% self.last))) <= (@as(f64, @floatFromInt(@as(i32, 1000))) * self.period_Field)))) {
            return;
        }
        const child: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N67309: { const jcall_N67309_jo = target; const jcall_N67309_ja = .{ state, ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).BoundingBoxCenterX()) orelse return) +% self.offsetX), ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).BoundingBoxCenterY()) orelse return) +% self.offsetY), JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*) }; break :jcall_N67309 Inheritance.call((jcall_N67309_jo orelse { Inheritance.raiseNull(); return; }), "create_Method", jcall_N67309_ja); }) orelse return));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ owner })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((owner orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ child })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.children) orelse { Inheritance.raiseNull(); return; }), "add", .{ child })) orelse return);
        if (!self.unlimited) {
            self.capacity_Field -%= 1;
        }
        self.last = now;
        self.spawned = true;
    }
};

