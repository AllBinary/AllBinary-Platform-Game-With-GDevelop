// 
// To change this template, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FlagGameResources = @import("org/allbinary/game/layer/waypoint/FlagGameResources.zig").FlagGameResources;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;

pub const GDFlagResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDFlagResources";
    base: FlagGameResources = undefined,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        Inheritance.clinit(FlagGameResources);
        staticInit();
    }
    

    pub fn getInstance() ?*FlagGameResources {
        Self.jclinit();
        if (Object.same(GDFlagResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GDFlagResources.instance = Inheritance.upcast(@TypeOf(GDFlagResources.instance), GDFlagResources.create());
        }
        return Inheritance.upcast(?*FlagGameResources, Inheritance.upcast(?*FlagGameResources, Inheritance.cast(?*GDFlagResources, GDFlagResources.instance)));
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
        Inheritance.construct(&this.base, "create", .{});
        const ROOT: ?*String = String.literal("/gd_flag");
        const SMALL: ?*String = String.literal("_64_by_64.png");
        const MEDIUM: ?*String = SMALL;
        const SIZE_FOUR: ?*String = SMALL;
        const SIZE_FIVE: ?*String = SMALL;
        const SIZE_SIX: ?*String = SMALL;
        const SIZE: []?*String = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, SMALL), Inheritance.upcast(?*String, MEDIUM), Inheritance.upcast(?*String, SIZE_FOUR), Inheritance.upcast(?*String, SIZE_FIVE), Inheritance.upcast(?*String, SIZE_SIX) }) catch unreachable);
        _ = Inheritance.callSuper(&this.base, "init", .{ ROOT, SIZE });
        Inheritance.fieldPointer(this, "NAME").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "NAME").*), String.literal("Player Waypoint"));
        Inheritance.bindOverrides(this);
    }
};

