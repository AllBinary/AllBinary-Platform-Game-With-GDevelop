// 
// To change this template, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FlagGameResources = @import("org/allbinary/game/layer/waypoint/FlagGameResources.zig").FlagGameResources;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;

pub const GDFlagResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDFlagResources";
    base: FlagGameResources = undefined,
    pub var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, Inheritance.upcast(?Object, Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_OBJECT").*));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDFlagResources");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDFlagResources");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(FlagGameResources)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }
    

    pub fn getInstance() ?*FlagGameResources {
        const JReturn_1 = ?*FlagGameResources;
        if (Self.jclinit()) return Inheritance.none(?*FlagGameResources);
        if (Object.same(JavaRc.rd(GDFlagResources.instance), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "NULL_OBJECT").*))) {
            JavaRc.store(&GDFlagResources.instance, Inheritance.upcast(@TypeOf(GDFlagResources.instance), (Inheritance.jx(GDFlagResources.create()) orelse return Inheritance.none(JReturn_1))));
        }
        return Inheritance.upcast(?*FlagGameResources, Inheritance.upcast(?*FlagGameResources, (Inheritance.jx(Inheritance.cast(?*GDFlagResources, JavaRc.rd(GDFlagResources.instance))) orelse return Inheritance.none(JReturn_1))));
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
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
        const ROOT: ?*String = String.literal("/gd_flag");
        const SMALL: ?*String = String.literal("_64_by_64.png");
        const MEDIUM: ?*String = SMALL;
        const SIZE_FOUR: ?*String = SMALL;
        const SIZE_FIVE: ?*String = SMALL;
        const SIZE_SIX: ?*String = SMALL;
        const SIZE: []?*String = Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, SMALL), Inheritance.upcast(?*String, MEDIUM), Inheritance.upcast(?*String, SIZE_FOUR), Inheritance.upcast(?*String, SIZE_FIVE), Inheritance.upcast(?*String, SIZE_SIX) });
        _ = (Inheritance.jx(this.base.base.init(ROOT, SIZE)) orelse return);
        JavaRc.store(&this.base.NAME, Inheritance.upcast(@TypeOf(this.base.NAME), String.literal("Player Waypoint")));
        Inheritance.bindOverrides(this);
    }
};

