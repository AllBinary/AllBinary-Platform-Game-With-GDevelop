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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const ARectangleFilledAnimation = @import("org/allbinary/animation/vector/ARectangleFilledAnimation.zig").ARectangleFilledAnimation;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;

pub const GDPrimitiveDrawing = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDPrimitiveDrawing";
    base: Animation = undefined,
    logUtil: ?*LogUtil = null,
    animationListArray: []?*BasicArrayList = &.{},
    circularIndexUtil: ?*CircularIndexUtil = null,
    colorAnimationInUseList: ?*BasicArrayList = null,
    colorAnimationCacheList: ?*BasicArrayList = null,
    aRetangleFilledAnimationInUseList: ?*BasicArrayList = null,
    aRetangleFilledAnimationCacheList: ?*BasicArrayList = null,
    animationList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.animationListArray = (allocator.dupe(?*BasicArrayList, &[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()) }) catch unreachable);
        this.circularIndexUtil = Inheritance.upcast(?*CircularIndexUtil, Inheritance.callStatic(CircularIndexUtil, "createInstance", .{ @as(i32, @intCast(this.animationListArray.len)) }));
        this.colorAnimationInUseList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.colorAnimationCacheList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.aRetangleFilledAnimationInUseList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.aRetangleFilledAnimationCacheList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.animationList = Inheritance.upcast(?*BasicArrayList, this.animationListArray[@intCast(@as(i32, @intCast(this.animationListArray.len)) - 1)]);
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn nextFrame(self: *Self) void {
        self.animationList = Inheritance.upcast(@TypeOf(self.animationList), self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))]);
        _ = Inheritance.call(self.circularIndexUtil.?, "next", .{  });
        _ = Inheritance.call(self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))].?, "clear", .{  });
        _ = Inheritance.call(self.colorAnimationCacheList.?, "addAllList", .{ self.colorAnimationInUseList });
        _ = Inheritance.call(self.colorAnimationInUseList.?, "clear", .{  });
        _ = Inheritance.call(self.aRetangleFilledAnimationCacheList.?, "addAllList", .{ self.aRetangleFilledAnimationInUseList });
        _ = Inheritance.call(self.aRetangleFilledAnimationInUseList.?, "clear", .{  });
    }
    

    pub fn addFillColor(self: *Self, basicColor: ?*BasicColor) void {
        if (Inheritance.call(self.colorAnimationCacheList.?, "size", .{  }) == 0) {
            const colorAnimation: ?*Animation = Animation.create();
            _ = Inheritance.call(colorAnimation.?, "setBasicColorP", .{ basicColor });
            _ = Inheritance.call(self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))].?, "add", .{ colorAnimation });
            _ = Inheritance.call(self.colorAnimationInUseList.?, "add", .{ colorAnimation });
        } else {
            const colorAnimation: ?*Animation = Inheritance.upcast(?*Animation, Inheritance.cast(?*Animation, Inheritance.call(self.colorAnimationCacheList.?, "removeAt", .{ Inheritance.call(self.colorAnimationCacheList.?, "size", .{  }) - 1 })));
            _ = Inheritance.call(colorAnimation.?, "setBasicColorP", .{ basicColor });
            _ = Inheritance.call(self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))].?, "add", .{ colorAnimation });
            _ = Inheritance.call(self.colorAnimationInUseList.?, "add", .{ colorAnimation });
        }
    }
    

    pub fn addFillRectangle(self: *Self, x: i32, y: i32, x2: i32, y2: i32) void {
        if (Inheritance.call(self.aRetangleFilledAnimationCacheList.?, "size", .{  }) == 0) {
            const rectangleFilledAnimation: ?*ARectangleFilledAnimation = ARectangleFilledAnimation.create();
            Inheritance.fieldPointer(rectangleFilledAnimation.?, "x").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(rectangleFilledAnimation.?, "x").*), x);
            Inheritance.fieldPointer(rectangleFilledAnimation.?, "y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(rectangleFilledAnimation.?, "y").*), y);
            _ = Inheritance.call(rectangleFilledAnimation.?, "setWidth", .{ x2 - x });
            _ = Inheritance.call(rectangleFilledAnimation.?, "setHeight", .{ y2 - y });
            _ = Inheritance.call(self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))].?, "add", .{ rectangleFilledAnimation });
            _ = Inheritance.call(self.aRetangleFilledAnimationInUseList.?, "add", .{ rectangleFilledAnimation });
        } else {
            const rectangleFilledAnimation: ?*ARectangleFilledAnimation = Inheritance.upcast(?*ARectangleFilledAnimation, Inheritance.cast(?*ARectangleFilledAnimation, Inheritance.call(self.aRetangleFilledAnimationCacheList.?, "removeAt", .{ Inheritance.call(self.aRetangleFilledAnimationCacheList.?, "size", .{  }) - 1 })));
            Inheritance.fieldPointer(rectangleFilledAnimation.?, "x").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(rectangleFilledAnimation.?, "x").*), x);
            Inheritance.fieldPointer(rectangleFilledAnimation.?, "y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(rectangleFilledAnimation.?, "y").*), y);
            _ = Inheritance.call(rectangleFilledAnimation.?, "setWidth", .{ x2 - x });
            _ = Inheritance.call(rectangleFilledAnimation.?, "setHeight", .{ y2 - y });
            _ = Inheritance.call(self.animationListArray[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))].?, "add", .{ rectangleFilledAnimation });
            _ = Inheritance.call(self.aRetangleFilledAnimationInUseList.?, "add", .{ rectangleFilledAnimation });
        }
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const animationList: ?*BasicArrayList = self.animationList;
        const size: i32 = Inheritance.call(animationList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call((Inheritance.cast(?*Animation, Inheritance.call(animationList.?, "get", .{ index }))).?, "paintXY", .{ graphics, x, y });
            }
        }
    }
    

    pub fn paintThreedXYZ(self: *Self, graphics: ?*Graphics, x: i32, y: i32, z: i32) void {
        const animationList: ?*BasicArrayList = self.animationList;
        const size: i32 = Inheritance.call(animationList.?, "size", .{  });
        var animation: ?*Animation = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            animation = Inheritance.upcast(@TypeOf(animation), Inheritance.cast(?*Animation, Inheritance.call(animationList.?, "get", .{ index })));
            _ = Inheritance.call(animation.?, "paintThreedXYZ", .{ graphics, x, y, z });
            }
        }
    }
};

