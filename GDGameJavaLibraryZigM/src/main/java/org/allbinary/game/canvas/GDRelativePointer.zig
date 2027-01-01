// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
pub const GDRelativePointer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDRelativePointer";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    active_Field: bool = false,
    contact: bool = false,
    releaseWithContact: bool = false,
    contactId: i32 = 0,
    x: i32 = 0,
    y: i32 = 0,
    sampled: bool = false,
    dx: f64 = 0.0,
    dy: f64 = 0.0,
    touchSpeed: f64 = 0.0,
    pub const DEFAULT_TOUCH_SPEED: f64 = @as(f64, @floatFromInt(@as(i32, 2)));

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        
        
        this.touchSpeed = Inheritance.number(f64, GDRelativePointer.DEFAULT_TOUCH_SPEED);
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
    

    pub fn active(self: *Self) bool {
        return self.active_Field;
    }
    

    pub fn request(self: *Self, mouseX: i32, mouseY: i32) void {
        if (self.active_Field) {
            return;
        }
        self.active_Field = true;
        self.releaseWithContact = self.contact;
        if (!self.contact) {
            self.x = mouseX;
            self.y = mouseY;
        }
        self.sampled = true;
        self.dx = @as(f64, @floatFromInt(@as(i32, 0)));
        self.dy = @as(f64, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn exit(self: *Self) void {
        self.active_Field = false;
        self.releaseWithContact = false;
        self.dx = @as(f64, @floatFromInt(@as(i32, 0)));
        self.dy = @as(f64, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(self.exit()) orelse return);
        self.contact = false;
        self.sampled = false;
        self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    

    pub fn pressed(self: *Self, id: i32, point: ?*GPoint) void {
        if ((self.contact and (self.contactId != id))) {
            return;
        }
        self.contact = true;
        self.contactId = id;
        self.x = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return);
        self.y = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return);
        self.sampled = true;
    }
    

    pub fn moved(self: *Self, id: i32, point: ?*GPoint, ended: bool) void {
        if ((!self.contact or (id != self.contactId))) {
            return;
        }
        if (self.active_Field) {
            self.dx = (self.dx + (@as(f64, @floatFromInt((((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% self.x)))) * self.touchSpeed));
            self.dy = (self.dy + (@as(f64, @floatFromInt((((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% self.y)))) * self.touchSpeed));
        }
        self.x = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return);
        self.y = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return);
        self.sampled = true;
        if (ended) {
            self.contact = false;
            if (self.releaseWithContact) {
                _ = (Inheritance.jx(self.exit()) orelse return);
            }
        }
    }
    

    pub fn hover(self: *Self, mouseX: i32, mouseY: i32) void {
        if (((!self.active_Field or self.contact) or self.sampled)) {
            return;
        }
        self.dx = (self.dx + @as(f64, @floatFromInt((mouseX -% self.x))));
        self.dy = (self.dy + @as(f64, @floatFromInt((mouseY -% self.y))));
        self.x = mouseX;
        self.y = mouseY;
        self.sampled = true;
    }
    

    pub fn finishFrame(self: *Self) void {
        self.sampled = false;
        self.dx = @as(f64, @floatFromInt(@as(i32, 0)));
        self.dy = @as(f64, @floatFromInt(@as(i32, 0)));
    }
};

