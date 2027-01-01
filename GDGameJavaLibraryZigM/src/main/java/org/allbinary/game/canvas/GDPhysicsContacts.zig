// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const Body = @import("org/jbox2d/dynamics/Body.zig").Body;
const ContactEdge = @import("org/jbox2d/dynamics/contacts/ContactEdge.zig").ContactEdge;
const Boolean = @import("java/lang/Boolean.zig").Boolean;

// Preserve contacts that begin and end between two GDevelop event passes. 
pub const GDPhysicsContacts = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPhysicsContacts";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    previous: ?*IdentityHashMap = null,
    current: ?*IdentityHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.previous, (Inheritance.jx(IdentityHashMap.create()) orelse return));
        JavaRc.store(&this.current, (Inheritance.jx(IdentityHashMap.create()) orelse return));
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
    

    pub fn begin(self: *Self, body: ?*Body) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.previous) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        {
            var edge: ?*ContactEdge = Inheritance.upcast(?*ContactEdge, (Inheritance.jx((body orelse { Inheritance.raiseNull(); return; }).getContactList()) orelse return));
            while (!Object.isNull(edge)) : (edge = Inheritance.upcast(@TypeOf(edge), JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "next").*))) {
            const jrcl_N65880 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65880);
            if ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "contact").*) orelse { Inheritance.raiseNull(); return; }).isTouching()) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.previous) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "other").*), JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) })) orelse return);
            }
            }
        }
        _ = Inheritance.call((JavaRc.rd(self.current) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn sample(self: *Self, body: ?*Body) void {
        {
            var edge: ?*ContactEdge = Inheritance.upcast(?*ContactEdge, (Inheritance.jx((body orelse { Inheritance.raiseNull(); return; }).getContactList()) orelse return));
            while (!Object.isNull(edge)) : (edge = Inheritance.upcast(@TypeOf(edge), JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "next").*))) {
            const jrcl_N66211 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66211);
            if ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "contact").*) orelse { Inheritance.raiseNull(); return; }).isTouching()) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.current) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((edge orelse { Inheritance.raiseNull(); return; }), "other").*), JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) })) orelse return);
            }
            }
        }
    }
    

    pub fn touching(self: *Self, other: ?*Body, started: bool) bool {
        const JReturn_5 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.current) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "containsKey", .{ other })) orelse return Inheritance.none(JReturn_5)) and ((!started or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.previous) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "containsKey", .{ other })) orelse return Inheritance.none(JReturn_5)))));
    }
};

