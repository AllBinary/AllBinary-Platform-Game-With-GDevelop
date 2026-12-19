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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DownKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownKeyEventListenerInterface.zig").DownKeyEventListenerInterface;
const UpKeyEventListenerInterface = @import("org/allbinary/game/input/event/UpKeyEventListenerInterface.zig").UpKeyEventListenerInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const PlayerInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.PlayerInput";
    pub const java_interfaces = .{ DownKeyEventListenerInterface, UpKeyEventListenerInterface };
    base: PlayerGameInput = undefined,
    keyEventList: ?*BasicArrayList = null,
    removalKeyEventList: ?*BasicArrayList = null,
    // Implements DownKeyEventListenerInterface
    // Implements UpKeyEventListenerInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create5(keyEventList: ?*BasicArrayList, removalKeyEventList: ?*BasicArrayList, gameKeyEventList: ?*BasicArrayList, removalGameKeyEventList: ?*BasicArrayList, playerInputId: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId);
        return this;
    }

    pub fn jinit5(this: *Self, keyEventList: ?*BasicArrayList, removalKeyEventList: ?*BasicArrayList, gameKeyEventList: ?*BasicArrayList, removalGameKeyEventList: ?*BasicArrayList, playerInputId: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ gameKeyEventList, removalGameKeyEventList, playerInputId });
        this.initFields();
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
        Inheritance.bindOverrides(this);
    }
    

    pub fn onDownKey(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (Inheritance.arithmetic(.greater, Inheritance.call(keyInteger.?, "intValue", .{  }), 0)) {
            _ = Inheritance.call(self, "addKey", .{ keyInteger });
        } else {
        }
    }
    

    pub fn onUpKeyEvent(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (Inheritance.arithmetic(.greater, Inheritance.call(keyInteger.?, "intValue", .{  }), 0)) {
            _ = Inheritance.call(self, "addKeyForRemoval", .{ keyInteger });
        } else {
        }
    }
    

    pub fn addKey(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (Inheritance.fieldPointer(self, "isRemoveDuplicateKeyPresses").* and Inheritance.call(self.keyEventList.?, "contains", .{ keyInteger })) {
            return;
        }
        if (!Object.isNull(keyInteger)) {
            _ = Inheritance.call(self.keyEventList.?, "add", .{ keyInteger });
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("Danger Passed Null KeyEvent"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "ADD").* });
        }
    }
    

    pub fn addKeyForRemoval(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(self.removalKeyEventList.?, "add", .{ keyInteger });
    }
    

    pub fn isKeyForRemoval(self: *Self, keyInteger: ?*Integer) bool {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        return Inheritance.call(self.removalKeyEventList.?, "contains", .{ keyInteger });
    }
    

    pub fn clear(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.callSuper(&self.base, "clear", .{  });
        _ = Inheritance.call(self.keyEventList.?, "clear", .{  });
    }
    

    pub fn removeNonAIInputGameKeyEvents(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.callSuper(&self.base, "removeNonAIInputGameKeyEvents", .{  });
        const list: ?*BasicArrayList = self.keyEventList;
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  });
            while (value_N66916: { index -= 1; break :value_N66916 index; } >= 0) {
            _ = Inheritance.call(list.?, "removeAt", .{ index });
            }
        }
    }
    

    pub fn update(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.callSuper(&self.base, "update", .{  });
        const removeList: ?*BasicArrayList = self.removalKeyEventList;
        const list: ?*BasicArrayList = self.keyEventList;
        const size: i32 = Inheritance.call(removeList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.fieldPointer(removeList.?, "objectArray").*[@intCast(index)]);
            {
                var index2: i32 = Inheritance.call(list.?, "size", .{  });
                while (value_N67311: { index2 -= 1; break :value_N67311 index2; } >= 0) {
                if (Object.same(Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index2)], anyType)) {
                    _ = Inheritance.call(list.?, "removeAt", .{ index2 });
                }
                }
            }
            }
        }
        _ = Inheritance.call(removeList.?, "clear", .{  });
    }
};

