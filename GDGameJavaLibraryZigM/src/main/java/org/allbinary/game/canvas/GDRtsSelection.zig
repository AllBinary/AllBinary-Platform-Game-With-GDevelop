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
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Tracks the drag preview independently of the committed selection. 
pub const GDRtsSelection = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDRtsSelection";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    selected: ?*HashSet = null,
    preview: ?*HashSet = null,
    startX: i32 = 0,
    startY: i32 = 0,
    dragging: bool = false,
    additive: bool = false,
    subtractive: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.selected, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.preview, (Inheritance.jx(HashSet.create()) orelse return));
        
        
        
        
        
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
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.preview) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.dragging = false;
    }
    

    pub fn contains(self: *Self, unit: ?*GDGameLayer, pending: bool) bool {
        const JReturn_2 = bool;
        return Inheritance.call((((if (pending) JavaRc.rd(self.preview) else JavaRc.rd(self.selected))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "contains", .{ unit });
    }
    

    // throws Exception
    pub fn update(self: *Self, state: ?*GDInstructionState, units: ?*ArrayList, painter: ?*GDGameLayer, x: i32, y: i32, button: ?*String, add: ?*String, subtract: ?*String, color: i32) void {
        _ = (Inheritance.jx(((Inheritance.jx((painter orelse { Inheritance.raiseNull(); return; }).control()) orelse return) orelse { Inheritance.raiseNull(); return; }).beginFrame()) orelse return);
        const pressed: bool = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pointerDown1(button)) orelse return);
        if ((pressed and !self.dragging)) {
            self.dragging = true;
            self.startX = x;
            self.startY = y;
            self.additive = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(add)) orelse return);
            self.subtractive = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(subtract)) orelse return);
            if ((!self.additive and !self.subtractive)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            }
        }
        if (!self.dragging) {
            return;
        }
        const left: i32 = Inheritance.smaller(i32, self.startX, x);
        const right: i32 = Inheritance.larger(i32, self.startX, x);
        const top: i32 = Inheritance.smaller(i32, self.startY, y);
        const bottom: i32 = Inheritance.larger(i32, self.startY, y);
        const box: bool = ((left != right) and (top != bottom));
        if ((pressed and box)) {
            _ = (Inheritance.jx(((Inheritance.jx((painter orelse { Inheritance.raiseNull(); return; }).control()) orelse return) orelse { Inheritance.raiseNull(); return; }).rectangle(left, top, right, bottom, color)) orelse return);
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.preview) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, units)) orelse return)) |unit| {
            const jrcl_N67335 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67335);
            _ = JavaRc.rd(unit);
            if ((Inheritance.jx((unit orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected) orelse { Inheritance.raiseNull(); return; }), "remove", .{ unit })) orelse return);
                continue;
            }
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((unit orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            const centerX: i32 = ((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) -% (Inheritance.jx((unit orelse { Inheritance.raiseNull(); return; }).spriteOriginX()) orelse return));
            const centerY: i32 = ((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) -% (Inheritance.jx((unit orelse { Inheritance.raiseNull(); return; }).spriteOriginY()) orelse return));
            const contains_: bool = (if (box) ((((centerX >= left) and (centerX <= right)) and (centerY >= top)) and (centerY <= bottom)) else (Inheritance.jx((unit orelse { Inheritance.raiseNull(); return; }).pathContains(x, y)) orelse return));
            if (contains_) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.preview) orelse { Inheritance.raiseNull(); return; }), "add", .{ unit })) orelse return);
            }
        }
        if (!pressed) {
            if (self.subtractive) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected) orelse { Inheritance.raiseNull(); return; }), "removeAll", .{ JavaRc.rd(self.preview) })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected) orelse { Inheritance.raiseNull(); return; }), "addAll", .{ JavaRc.rd(self.preview) })) orelse return);
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.preview) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            self.dragging = false;
        }
    }
};

