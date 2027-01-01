// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDBehaviorMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.zig").GDBehaviorMetadata;
const GDProjectBehavior = @import("org/allbinary/gdevelop/project/GDProjectBehavior.zig").GDProjectBehavior;
const GDProjectBehaviorsSharedData = @import("org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.zig").GDProjectBehaviorsSharedData;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDPlatformExtension = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.GDPlatformExtension";
    base: GDBehaviorMetadata = undefined,
    NAMESPACE_SEP: ?*String = null,
    pub var instance: ?*GDPlatformExtension = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDPlatformExtension.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.extensions.GDPlatformExtension");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.extensions.GDPlatformExtension");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDBehaviorMetadata)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.NAMESPACE_SEP, String.literal("::"));
    }
    

    pub fn getInstance() ?*GDPlatformExtension {
        if (Self.jclinit()) return Inheritance.none(?*GDPlatformExtension);
        return Inheritance.upcast(?*GDPlatformExtension, Inheritance.upcast(?*GDPlatformExtension, JavaRc.rd(GDPlatformExtension.instance)));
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
        Inheritance.construct(&this.base, "create10", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd((jclinit_N66178: { if (Inheritance.initialize(GDProjectBehavior)) return; break :jclinit_N66178 Inheritance.Declaring(GDProjectBehavior, "NULL_GDBEHAVIOR").NULL_GDBEHAVIOR; })), JavaRc.rd((jclinit_N66197: { if (Inheritance.initialize(GDProjectBehaviorsSharedData)) return; break :jclinit_N66197 Inheritance.Declaring(GDProjectBehaviorsSharedData, "NULL_GDBEHAVIORSHAREDDATA").NULL_GDBEHAVIORSHAREDDATA; })) }); if (Inheritance.thrown()) return;
        this.initFields();
        Inheritance.bindOverrides(this);
    }
};

