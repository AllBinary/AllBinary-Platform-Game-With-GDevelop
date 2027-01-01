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
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// State for the RoomBasedCameraMovement extension in one scene. 
pub const GDRoomCamera = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDRoomCamera";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    active: ?*ArrayList = null,
    centerX: f64 = 0.0,
    centerY: f64 = 0.0,
    changed: bool = false,
    moving: bool = false,
    zooming: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.active, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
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
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.changed = false;
        self.moving = false;
        self.zooming = false;
    }
    

    pub fn target(position: f64, start: i32, size: i32, view: i32, margin: f64) f64 {
        if (((@as(f64, @floatFromInt(size)) + (@as(f64, @floatFromInt(@as(i32, 2))) * margin)) <= @as(f64, @floatFromInt(view)))) {
            return (@as(f64, @floatFromInt(start)) + (@as(f64, @floatFromInt(size)) * @as(f64, 0.5)));
        }
        return Inheritance.larger(f64, ((@as(f64, @floatFromInt(start)) - margin) + (@as(f64, @floatFromInt(view)) * @as(f64, 0.5))), Inheritance.smaller(f64, position, ((@as(f64, @floatFromInt((start +% size))) + margin) - (@as(f64, @floatFromInt(view)) * @as(f64, 0.5)))));
    }
    

    // throws Exception
    pub fn follow(self: *Self, state: ?*GDInstructionState, rooms: ?*ArrayList, trigger: ?*GDObject, camera: ?*String, speed: f64, maxZoom: f64, minZoom: f64, margin: f64, width: i32, height: i32) void {
        self.changed = false;
        self.moving = false;
        self.zooming = false;
        const x: i32 = (Inheritance.jx((trigger orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return);
        const y: i32 = (Inheritance.jx((trigger orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, rooms)) orelse return)) |layer| {
            const jrcl_N66658 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66658);
            _ = JavaRc.rd(layer);
            const room: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            if ((((((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) or (x < (Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).X()) orelse return))) or (x >= ((Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "width").*))) or (y < (Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))) or (y >= ((Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "height").*)))) {
                continue;
            }
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                self.centerX = (@as(f64, @floatFromInt((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).cameraLeft(camera)) orelse return))) + (@as(f64, @floatFromInt(width)) * @as(f64, 0.5)));
                self.centerY = (@as(f64, @floatFromInt((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).cameraTop(camera)) orelse return))) + (@as(f64, @floatFromInt(height)) * @as(f64, 0.5)));
            } else if (!Object.same(Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "get", .{ 0 })) orelse return)), layer)) {
                self.changed = true;
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.active) orelse { Inheritance.raiseNull(); return; }), "add", .{ layer })) orelse return);
            const goalX: f64 = (Inheritance.jx(GDRoomCamera.target(@as(f64, @floatFromInt(x)), (Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).X()) orelse return), Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "width").*, width, margin)) orelse return);
            const goalY: f64 = (Inheritance.jx(GDRoomCamera.target(@as(f64, @floatFromInt(y)), (Inheritance.jx((room orelse { Inheritance.raiseNull(); return; }).Y()) orelse return), Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "height").*, height, margin)) orelse return);
            const fit: f64 = Inheritance.smaller(f64, (@as(f64, @floatFromInt(width)) / ((@as(f64, @floatFromInt(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "width").*)) + (@as(f64, @floatFromInt(@as(i32, 2))) * margin)))), (@as(f64, @floatFromInt(height)) / ((@as(f64, @floatFromInt(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return; }), "height").*)) + (@as(f64, @floatFromInt(@as(i32, 2))) * margin)))));
            const goalZoom: f64 = Inheritance.larger(f64, minZoom, Inheritance.smaller(f64, (if ((maxZoom > @as(f64, @floatFromInt(@as(i32, 0))))) maxZoom else @as(f64, @floatFromInt(@as(i32, 1)))), fit));
            const ratio: f64 = (if ((speed > @as(f64, @floatFromInt(@as(i32, 0))))) speed else @as(f64, 0.1));
            const zoom: f64 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).cameraZoom(camera)) orelse return);
            const nextZoom: f64 = (@ceil((((zoom + (((goalZoom - zoom)) * ratio))) * @as(f64, @floatFromInt(@as(i32, 1000))))) / @as(f64, @floatFromInt(@as(i32, 1000))));
            const nextX: f64 = (@ceil((((self.centerX + (((goalX - self.centerX)) * ratio))) * @as(f64, @floatFromInt(@as(i32, 100))))) / @as(f64, @floatFromInt(@as(i32, 100))));
            const nextY: f64 = (@ceil((((self.centerY + (((goalY - self.centerY)) * ratio))) * @as(f64, @floatFromInt(@as(i32, 100))))) / @as(f64, @floatFromInt(@as(i32, 100))));
            self.moving = ((nextX != self.centerX) or (nextY != self.centerY));
            self.zooming = (nextZoom != zoom);
            self.centerX = nextX;
            self.centerY = nextY;
            _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).easeView(camera, (nextX - (@as(f64, @floatFromInt(width)) * @as(f64, 0.5))), (nextY - (@as(f64, @floatFromInt(height)) * @as(f64, 0.5))), nextZoom, @as(f64, @floatFromInt(@as(i32, 1))))) orelse return);
            return;
        }
    }
};

