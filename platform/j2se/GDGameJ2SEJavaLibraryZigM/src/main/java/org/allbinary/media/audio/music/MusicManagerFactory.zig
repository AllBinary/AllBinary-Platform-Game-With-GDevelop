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
// package org.allbinary.media.audio.music

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const MusicManager = @import("org/allbinary/media/audio/music/MusicManager.zig").MusicManager;
const MusicService = @import("org/allbinary/media/audio/music/MusicService.zig").MusicService;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;

pub const MusicManagerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.music.MusicManagerFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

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
    }
    

    pub fn createMusicManager(list: ?*BasicArrayList) ?*MusicManager {
        return MusicManager.create2(@as(?*anyopaque, @ptrCast(@constCast(Object.classOf(MusicService)))), list);
    }
};

