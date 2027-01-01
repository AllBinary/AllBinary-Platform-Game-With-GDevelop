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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.born(this);
        this.jinit5(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId);
        return this;
    }

    pub fn jinit5(this: *Self, keyEventList: ?*BasicArrayList, removalKeyEventList: ?*BasicArrayList, gameKeyEventList: ?*BasicArrayList, removalGameKeyEventList: ?*BasicArrayList, playerInputId: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ gameKeyEventList, removalGameKeyEventList, playerInputId }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.keyEventList, keyEventList);
        JavaRc.store(&this.removalKeyEventList, removalKeyEventList);
        Inheritance.bindOverrides(this);
    }
    

    pub fn onDownKey(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (((Inheritance.jx(Inheritance.call((keyInteger orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return) > @as(i32, 0))) {
            _ = (Inheritance.jx(self.addKey(keyInteger)) orelse return);
        } else {
        }
    }
    

    pub fn onUpKeyEvent(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (((Inheritance.jx(Inheritance.call((keyInteger orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return) > @as(i32, 0))) {
            _ = (Inheritance.jx(self.addKeyForRemoval(keyInteger)) orelse return);
        } else {
        }
    }
    

    pub fn addKey(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if ((self.base.base.isRemoveDuplicateKeyPresses and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }), "contains", .{ keyInteger })) orelse return))) {
            return;
        }
        if (!Object.isNull(keyInteger)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }), "add", .{ keyInteger })) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ String.literal("Danger Passed Null KeyEvent"), self, JavaRc.rd(Inheritance.fieldPointer((self.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "ADD").*) })) orelse return);
        }
    }
    

    pub fn addKeyForRemoval(self: *Self, keyInteger: ?*Integer) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call((JavaRc.rd(self.removalKeyEventList) orelse { Inheritance.raiseNull(); return; }), "add", .{ keyInteger });
    }
    

    pub fn isKeyForRemoval(self: *Self, keyInteger: ?*Integer) bool {
        const JReturn_6 = bool;
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        return Inheritance.call((JavaRc.rd(self.removalKeyEventList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "contains", .{ keyInteger });
    }
    

    pub fn clear(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = (Inheritance.jx(self.base.base.clear()) orelse return);
        _ = (JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }).clear();
    }
    

    pub fn removeNonAIInputGameKeyEvents(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = (Inheritance.jx(self.base.base.removeNonAIInputGameKeyEvents()) orelse return);
        const list: ?*BasicArrayList = JavaRc.rd(self.keyEventList);
        {
            var index: i32 = (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
            while ((value_N67144: { index -%= 1; break :value_N67144 index; } >= @as(i32, 0))) {
            const jrcl_N67080 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67080);
            _ = (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).removeAt(index)) orelse return);
            }
        }
    }
    

    pub fn update(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = (Inheritance.jx(self.base.base.update()) orelse return);
        const removeList: ?*BasicArrayList = JavaRc.rd(self.removalKeyEventList);
        const list: ?*BasicArrayList = JavaRc.rd(self.keyEventList);
        const size: i32 = (Inheritance.jx((removeList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67430 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67430);
            const anyType: ?Object = Inheritance.upcast(?Object, JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((removeList orelse { Inheritance.raiseNull(); return; }), "objectArray").*, index) orelse return).*));
            {
                var index2: i32 = (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
                while ((value_N67636: { index2 -%= 1; break :value_N67636 index2; } >= @as(i32, 0))) {
                const jrcl_N67506 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67506);
                if (Object.same(JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((list orelse { Inheritance.raiseNull(); return; }), "objectArray").*, index2) orelse return).*), anyType)) {
                    _ = (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).removeAt(index2)) orelse return);
                }
                }
            }
            }
        }
        _ = (removeList orelse { Inheritance.raiseNull(); return; }).clear();
    }
};

