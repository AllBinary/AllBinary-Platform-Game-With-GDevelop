// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const GDNodeUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodeUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NULL_GDNODE: ?*GDNode = null,
    gdNodesList: ?*BasicArrayList = null,
    var instance: ?*GDNodeUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDNodeUtil.create();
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NULL_GDNODE = Inheritance.callStatic(GDNode, "create1", .{ @as(i32, std.math.minInt(i32)) });
        this.gdNodesList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GDNodeUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GDNodeUtil, Inheritance.upcast(?*GDNodeUtil, GDNodeUtil.instance));
    }
    

    pub fn getOrCreateInstance(self: *Self, index: i32) ?*GDNodes {
        while (index > Inheritance.call(self.gdNodesList.?, "size", .{  }) - 1) {
            _ = Inheritance.call(self.gdNodesList.?, "add", .{ GDNodes.create() });
        }
        return Inheritance.upcast(?*GDNodes, Inheritance.upcast(?*GDNodes, Inheritance.cast(?*GDNodes, Inheritance.call(self.gdNodesList.?, "get", .{ index }))));
    }
};

