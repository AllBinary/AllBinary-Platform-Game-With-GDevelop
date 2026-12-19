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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;

pub const GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    runnableList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.runnableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }

    pub fn create() *Self {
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
    

    pub fn process(self: *Self) void {
        var gdNode: ?*GDNode = null;
        const size2: i32 = Inheritance.call(self.runnableList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size2) : (index += 1) {
            gdNode = Inheritance.upcast(@TypeOf(gdNode), Inheritance.cast(?*GDNode, Inheritance.call(self.runnableList.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.fieldPointer(gdNode.?, "currentRunnable").*.?, "run", .{  });
            }
        }
    }
    

    pub fn clear(self: *Self) void {
        var gdNode: ?*GDNode = null;
        const size2: i32 = Inheritance.call(self.runnableList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size2) : (index += 1) {
            gdNode = Inheritance.upcast(@TypeOf(gdNode), Inheritance.cast(?*GDNode, Inheritance.call(self.runnableList.?, "get", .{ index })));
            Inheritance.fieldPointer(gdNode.?, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(gdNode.?, "currentRunnable").*), NullRunnable.getInstance());
            }
        }
    }
};

