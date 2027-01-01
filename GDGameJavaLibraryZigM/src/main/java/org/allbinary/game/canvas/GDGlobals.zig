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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const HashSet = @import("java/util/HashSet.zig").HashSet;
// const Control = @import("javax/microedition/media/Control.zig").Control;
// const RateControl = @import("javax/microedition/media/control/RateControl.zig").RateControl;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const Player = @import("javax/microedition/media/Player.zig").Player;
const CompositeSound = @import("org/allbinary/media/audio/CompositeSound.zig").CompositeSound;
const NoPlayer = @import("org/allbinary/media/audio/NoPlayer.zig").NoPlayer;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDExtensionSound = @import("org/allbinary/game/canvas/GDExtensionSound.zig").GDExtensionSound;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

pub const GDGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGlobals";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    extensionNodes: ?*HashMap = null,
    implicitStructureStrings: ?*HashMap = null,
    selectedLeaderboardIndex: i32 = 0,
    highScoresTitle: ?*String = null,
    highScoresNameArray: []?*String = &.{},
    highScoresLongArray: []i64 = &.{},
    masterVolume_Field: f64 = 0.0,
    listenerX: f64 = 0.0,
    listenerY: f64 = 0.0,
    listenerZ: f64 = 0.0,
    pendingSoundPositions: ?*HashMap = null,
    songShare: i32 = 0,
    soundShare: i32 = 0,
    songVolumes: ?*HashMap = null,
    soundChannels: ?*HashMap = null,
    musicChannels: ?*HashMap = null,
    loadedSounds: ?*HashSet = null,
    extensionSounds: ?*HashMap = null,
    extraChannels: ?*HashMap = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    groupFactory: ?*GroupFactory = null,
    commonStrings: ?*CommonStrings = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.extensionNodes, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.implicitStructureStrings, (Inheritance.jx(HashMap.create()) orelse return));
        
        JavaRc.store(&this.highScoresTitle, String.literal(""));
        JavaRc.store(&this.highScoresNameArray, array_N66712: { const array_N66712_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N66712_array, null); break :array_N66712 array_N66712_array; });
        JavaRc.store(&this.highScoresLongArray, array_N66774: { const array_N66774_array = Inheritance.allocateArray(i64, @intCast(0)) catch unreachable; @memset(array_N66774_array, 0); break :array_N66774 array_N66774_array; });
        this.masterVolume_Field = @as(f64, @floatFromInt(@as(i32, 100)));
        
        
        
        JavaRc.store(&this.pendingSoundPositions, (Inheritance.jx(HashMap.create()) orelse return));
        this.songShare = 100;
        this.soundShare = 100;
        JavaRc.store(&this.songVolumes, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.soundChannels, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.musicChannels, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.loadedSounds, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.extensionSounds, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.extraChannels, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.nullUtil, Inheritance.upcast(?*NullUtil, (Inheritance.jx(NullUtil.getInstance()) orelse return)));
        JavaRc.store(&this.arrayUtil, Inheritance.upcast(?*ArrayUtil, (Inheritance.jx(ArrayUtil.getInstance()) orelse return)));
        JavaRc.store(&this.groupFactory, Inheritance.upcast(?*GroupFactory, (Inheritance.jx(GroupFactory.getInstance()) orelse return)));
        JavaRc.store(&this.commonStrings, Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return)));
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
    

    pub fn registerExtensionNode(self: *Self, name: ?*String, node: ?*GDNode) void {
        if (!Object.isNull(node)) {
            _ = Inheritance.cast(?*GDNode, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.extensionNodes) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, node })) orelse return));
        }
    }
    

    // throws Exception
    pub fn extensionNode(self: *Self, name: ?*String, registry: ?Object) ?*GDNode {
        const JReturn_2 = ?*GDNode;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.extensionNodes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_2))) {
            return Inheritance.upcast(?*GDNode, Inheritance.cast(?*GDNode, Inheritance.call((JavaRc.rd(self.extensionNodes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ name })));
        }
        return Inheritance.upcast(?*GDNode, Inheritance.upcast(?*GDNode, (Inheritance.jx(Inheritance.cast(?*GDNode, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(registry).?.class)))) orelse return Inheritance.none(JReturn_2)), name)) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ registry })) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))));
    }
    

    pub fn positionSound(self: *Self, index: i32, x: f64, y: f64, z: f64) void {
        const sound: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return)));
        if (Object.isNull(sound)) {
            _ = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pendingSoundPositions) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, index)), Inheritance.arrayDupe(f64, &[_]f64{ x, y, z }) })) orelse return));
            return;
        }
        (sound orelse { Inheritance.raiseNull(); return; }).spatial = true;
        (sound orelse { Inheritance.raiseNull(); return; }).x = x;
        (sound orelse { Inheritance.raiseNull(); return; }).y = y;
        (sound orelse { Inheritance.raiseNull(); return; }).z = z;
        _ = (sound orelse { Inheritance.raiseNull(); return; }).setVolume((sound orelse { Inheritance.raiseNull(); return; }).volume);
    }
    

    pub fn moveListener(self: *Self, x: f64, y: f64, z: f64) void {
        if ((((self.listenerX == x) and (self.listenerY == y)) and (self.listenerZ == z))) {
            return;
        }
        self.listenerX = x;
        self.listenerY = y;
        self.listenerZ = z;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |sound| {
            const jrcl_N69325 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69325);
            _ = JavaRc.rd(sound);
            if ((sound orelse { Inheritance.raiseNull(); return; }).spatial) {
                _ = (Inheritance.jx((sound orelse { Inheritance.raiseNull(); return; }).setVolume((sound orelse { Inheritance.raiseNull(); return; }).volume)) orelse return);
            }
        }
    }
    

    pub fn masterVolume(self: *Self) f64 {
        return self.masterVolume_Field;
    }
    

    pub fn setPlaybackVolume(self: *Self, player: ?*PlayerComposite, requested: i32) void {
        const share: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ player })) orelse return)) self.songShare else self.soundShare);
        const level: i32 = Inheritance.number(i32, Inheritance.rounded(i64, ((((@as(f64, @floatFromInt(requested)) * self.masterVolume_Field) / @as(f64, @floatFromInt(@as(i32, 100)))) * @as(f64, @floatFromInt(share))) / @as(f64, @floatFromInt(@as(i32, 100))))));
        _ = Inheritance.call((player orelse { Inheritance.raiseNull(); return; }), "setVolume", .{ level, level });
    }
    

    pub fn setSongVolume(self: *Self, player: ?*PlayerComposite, requested: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "put", .{ player, Inheritance.box(@as(i32, requested)) })) orelse return);
        _ = self.setPlaybackVolume(player, requested);
    }
    

    pub fn songLevel(self: *Self, requested: i32) i32 {
        return @divTrunc((requested *% self.songShare), @as(i32, 100));
    }
    

    pub fn setVolumeShares(self: *Self, songShare: i32, soundShare: i32) void {
        if (((self.songShare == songShare) and (self.soundShare == soundShare))) {
            return;
        }
        self.songShare = songShare;
        self.soundShare = soundShare;
        for ((Inheritance.jx(Inheritance.forEachItems(?*PlayerComposite, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |player| {
            const jrcl_N70603 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70603);
            _ = JavaRc.rd(player);
            _ = (Inheritance.jx(self.setPlaybackVolume(player, (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "get", .{ player })) orelse return)) orelse return))) orelse return);
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |channel| {
            const jrcl_N70755 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70755);
            _ = JavaRc.rd(channel);
            _ = (Inheritance.jx((channel orelse { Inheritance.raiseNull(); return; }).setVolume((channel orelse { Inheritance.raiseNull(); return; }).volume)) orelse return);
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |channel| {
            const jrcl_N70881 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70881);
            _ = JavaRc.rd(channel);
            _ = (Inheritance.jx((channel orelse { Inheritance.raiseNull(); return; }).setVolume((channel orelse { Inheritance.raiseNull(); return; }).volume)) orelse return);
        }
    }
    

    pub fn setMasterVolume(self: *Self, value: f64) void {
        self.masterVolume_Field = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 100))), value));
        for ((Inheritance.jx(Inheritance.forEachItems(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |channel| {
            const jrcl_N71176 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71176);
            _ = JavaRc.rd(channel);
            _ = (Inheritance.jx((channel orelse { Inheritance.raiseNull(); return; }).setVolume((channel orelse { Inheritance.raiseNull(); return; }).volume)) orelse return);
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |channel| {
            const jrcl_N71302 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71302);
            _ = JavaRc.rd(channel);
            _ = (Inheritance.jx((channel orelse { Inheritance.raiseNull(); return; }).setVolume((channel orelse { Inheritance.raiseNull(); return; }).volume)) orelse return);
        }
    }
    

    // throws Exception
    pub fn playExtensionSound(self: *Self, name: ?*String) void {
        _ = self.playExtensionSound2(name, 100);
    }
    

    // throws Exception
    pub fn playExtensionSound2(self: *Self, name: ?*String, volume: i32) void {
        if ((((!(Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal(".wav") })) orelse return) or (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("/") })) orelse return)) or (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("\\") })) orelse return)) or (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("..") })) orelse return))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Expected a packaged WAV resource") })) orelse return)); return; }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.extensionSounds) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            _ = Inheritance.cast(?*Sound, (Inheritance.jx(jcall_N72165: { const jcall_N72165_jo = JavaRc.rd(self.extensionSounds); const jcall_N72165_ja = .{ name, (Inheritance.jx(GDExtensionSound.create1(name)) orelse return) }; break :jcall_N72165 Inheritance.call((jcall_N72165_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N72165_ja); }) orelse return));
        }
        const player: ?*PlayerComposite = Inheritance.upcast(?*PlayerComposite, (Inheritance.jx(self.prepareAudio(Inheritance.cast(?*Sound, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.extensionSounds) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)))) orelse return));
        _ = (Inheritance.jx(self.setPlaybackVolume(player, volume)) orelse return);
        _ = (player orelse { Inheritance.raiseNull(); return; }).start();
    }
    

    // throws Exception
    pub fn prepareAudio(self: *Self, sound: ?*Sound) ?*PlayerComposite {
        const JReturn_21 = ?*PlayerComposite;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.loadedSounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "add", .{ sound })) orelse return Inheritance.none(JReturn_21));
        if (Object.same((Inheritance.jx((sound orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).getPlayerP()) orelse return Inheritance.none(JReturn_21)), JavaRc.rd((jclinit_N72586: { if (Inheritance.initialize(NoPlayer)) return Inheritance.none(JReturn_21); break :jclinit_N72586 Inheritance.Declaring(NoPlayer, "NO_PLAYER").NO_PLAYER; })))) {
            _ = (Inheritance.jx(Inheritance.call((sound orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "init", .{  })) orelse return Inheritance.none(JReturn_21));
        }
        return Inheritance.upcast(?*PlayerComposite, Inheritance.upcast(?*PlayerComposite, (Inheritance.jx(Inheritance.cast(?*PlayerComposite, (Inheritance.jx((sound orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).getPlayerP()) orelse return Inheritance.none(JReturn_21)))) orelse return Inheritance.none(JReturn_21))));
    }
    

    // throws Exception
    pub fn includeLoadedAudio(self: *Self, sounds: ?*BasicArrayList) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((sounds orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N72757 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72757);
            _ = (Inheritance.jx(jcall_N72769: { const jcall_N72769_jo = JavaRc.rd(self.loadedSounds); const jcall_N72769_ja = .{ (Inheritance.jx(Inheritance.cast(?*Sound, (Inheritance.jx((sounds orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return) }; break :jcall_N72769 Inheritance.call((jcall_N72769_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N72769_ja); }) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn unloadAllAudio(self: *Self, channels: []?*BasicArrayList) void {
        for ((Inheritance.jx(Inheritance.forEachItems(?*Sound, (Inheritance.jx(Inheritance.callStatic(HashSet, "create1", .{ JavaRc.rd(self.loadedSounds) })) orelse return))) orelse return)) |sound| {
            const jrcl_N73020 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73020);
            _ = JavaRc.rd(sound);
            _ = (Inheritance.jx(self.unloadAudio(sound)) orelse return);
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pendingSoundPositions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.extraChannels) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        for ((Inheritance.notNull(channels) orelse return)) |list| {
            const jrcl_N73272 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73272);
            _ = JavaRc.rd(list);
            if (!Object.isNull(list)) {
                _ = (Inheritance.jx((list orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
            }
        }
    }
    

    pub fn removeChannels(channels: ?*HashMap, player: ?*Player) void {
        const matching: ?*HashSet = (Inheritance.jx(HashSet.create()) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((channels orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |index| {
            const jrcl_N73539 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73539);
            _ = JavaRc.rd(index);
            if (Object.same(JavaRc.rd((Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((channels orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)) orelse { Inheritance.raiseNull(); return; }).player), player)) {
                _ = (Inheritance.jx(Inheritance.call((matching orelse { Inheritance.raiseNull(); return; }), "add", .{ index })) orelse return);
            }
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, matching)) orelse return)) |index| {
            const jrcl_N73720 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73720);
            _ = JavaRc.rd(index);
            _ = Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((channels orelse { Inheritance.raiseNull(); return; }), "remove", .{ index })) orelse return));
        }
    }
    

    // throws Exception
    pub fn unloadAudio(self: *Self, sound: ?*Sound) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.loadedSounds) orelse { Inheritance.raiseNull(); return; }), "remove", .{ sound })) orelse return);
        if (Object.same((Inheritance.jx((sound orelse { Inheritance.raiseNull(); return; }).getPlayerP()) orelse return), JavaRc.rd((jclinit_N73996: { if (Inheritance.initialize(NoPlayer)) return; break :jclinit_N73996 Inheritance.Declaring(NoPlayer, "NO_PLAYER").NO_PLAYER; })))) {
            return;
        }
        const player: ?*Player = Inheritance.upcast(?*Player, (Inheritance.jx((sound orelse { Inheritance.raiseNull(); return; }).getPlayerP()) orelse return));
        _ = (Inheritance.jx(GDGlobals.removeChannels(JavaRc.rd(self.soundChannels), player)) orelse return);
        _ = (Inheritance.jx(GDGlobals.removeChannels(JavaRc.rd(self.musicChannels), player)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "remove", .{ player })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((player orelse { Inheritance.raiseNull(); return; }), "stop", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((player orelse { Inheritance.raiseNull(); return; }), "deallocate", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((player orelse { Inheritance.raiseNull(); return; }), "close", .{  })) orelse return);
        _ = Inheritance.call((sound orelse { Inheritance.raiseNull(); return; }), "setPlayerP", .{ JavaRc.rd((jclinit_N74353: { if (Inheritance.initialize(NoPlayer)) return; break :jclinit_N74353 Inheritance.Declaring(NoPlayer, "NO_PLAYER").NO_PLAYER; })) });
    }
    

    pub fn musicPaused(self: *Self, index: i32) bool {
        const JReturn_31 = bool;
        const music: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_31))));
        return (!Object.isNull(music) and (music orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }).paused);
    }
    

    pub fn musicPlaying(self: *Self, index: i32) bool {
        const JReturn_32 = bool;
        const music: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_32))));
        return ((!Object.isNull(music) and !(music orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).paused) and ((Inheritance.jx((JavaRc.rd((music orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).player) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).getState()) orelse return Inheritance.none(JReturn_32)) == Inheritance.Declaring(Player, "STARTED").STARTED));
    }
    

    pub fn soundPaused(self: *Self, index: i32) bool {
        const JReturn_33 = bool;
        const channel: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_33))));
        return (!Object.isNull(channel) and (channel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).paused);
    }
    

    pub fn soundStopped(self: *Self, index: i32) bool {
        const JReturn_34 = bool;
        const channel: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_34))));
        if (Object.isNull(channel)) {
            return true;
        }
        if ((channel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }).paused) {
            return false;
        }
        const state: i32 = (Inheritance.jx((JavaRc.rd((channel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }).player) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }).getState()) orelse return Inheritance.none(JReturn_34));
        return ((state == Inheritance.Declaring(Player, "PREFETCHED").PREFETCHED) or (state == Inheritance.Declaring(Player, "CLOSED").CLOSED));
    }
    

    pub fn channelIndex(self: *Self, expression: ?*GDNode, argument: ?*String) i32 {
        _ = &self;
        const JReturn_35 = i32;
        const objects: []?Object = Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, String.literal("")), Inheritance.upcast(?Object, argument) });
        _ = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "processExtensionParams", .{ objects, array_N75634: { const array_N75634_array = Inheritance.allocateArray(i32, @intCast(2)) catch unreachable; @memset(array_N75634_array, 0); break :array_N75634 array_N75634_array; }, array_N75657: { const array_N75657_array = Inheritance.allocateArray(i64, @intCast(2)) catch unreachable; @memset(array_N75657_array, 0); break :array_N75657 array_N75657_array; }, array_N75680: { const array_N75680_array = Inheritance.allocateArray(f32, @intCast(2)) catch unreachable; @memset(array_N75680_array, 0.0); break :array_N75680 array_N75680_array; } })) orelse return Inheritance.none(JReturn_35));
        return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "getReturnValue", .{  })) orelse return Inheritance.none(JReturn_35)))) orelse return Inheritance.none(JReturn_35))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "intValue", .{  });
    }
    

    pub fn channelList(self: *Self, channels: []?*BasicArrayList, index: i32) ?*BasicArrayList {
        const JReturn_36 = ?*BasicArrayList;
        if (((index >= @as(i32, 0)) and (index < (Inheritance.arrayLength(channels) orelse return Inheritance.none(JReturn_36))))) {
            return Inheritance.upcast(?*BasicArrayList, JavaRc.rd((Inheritance.at(channels, index) orelse return Inheritance.none(JReturn_36)).*));
        }
        if ((index < @as(i32, 0))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Negative channel "), index) })) orelse return Inheritance.none(JReturn_36))); return Inheritance.none(JReturn_36); }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.extraChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "containsKey", .{ Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_36))) {
            _ = Inheritance.cast(?*BasicArrayList, (Inheritance.jx(jcall_N76098: { const jcall_N76098_jo = JavaRc.rd(self.extraChannels); const jcall_N76098_ja = .{ Inheritance.box(@as(i32, index)), (Inheritance.jx(BasicArrayListD.create()) orelse return Inheritance.none(JReturn_36)) }; break :jcall_N76098 Inheritance.call((jcall_N76098_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "put", jcall_N76098_ja); }) orelse return Inheritance.none(JReturn_36)));
        }
        return Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call((JavaRc.rd(self.extraChannels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "get", .{ Inheritance.box(@as(i32, index)) })));
    }
    

    // throws Exception
    pub fn stopSoundChannel(self: *Self, index: i32) void {
        const channel: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.soundChannels) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, index)) })) orelse return)));
        if (!Object.isNull(channel)) {
            _ = (Inheritance.jx((JavaRc.rd((channel orelse { Inheritance.raiseNull(); return; }).player) orelse { Inheritance.raiseNull(); return; }).stop()) orelse return);
        }
    }
    

    // throws Exception
    pub fn stopMusicChannel(self: *Self, index: i32) void {
        const channel: ?*Channel = Inheritance.upcast(?*Channel, Inheritance.cast(?*Channel, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.musicChannels) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, index)) })) orelse return)));
        if (!Object.isNull(channel)) {
            _ = (Inheritance.jx((JavaRc.rd((channel orelse { Inheritance.raiseNull(); return; }).player) orelse { Inheritance.raiseNull(); return; }).stop()) orelse return);
        }
    }
    

    pub fn pitch(channel: ?*Channel) f64 {
        const JReturn_39 = f64;
        if (Object.isNull(channel)) {
            return @as(f64, @floatFromInt(@as(i32, 1)));
        }
        const control: ?*Control = Inheritance.upcast(?*Control, (Inheritance.jx((JavaRc.rd((channel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }).player) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }).getControl(String.literal("RateControl"))) orelse return Inheritance.none(JReturn_39)));
        if (Object.instanceOf(Object.of(control), RateControl)) {
            return (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*RateControl, control)) orelse return Inheritance.none(JReturn_39))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "getRate", .{  })) orelse return Inheritance.none(JReturn_39)))) / @as(f64, 100000.0));
        }
        return @as(f64, @floatFromInt(@as(i32, 1)));
    }
    

    pub fn applyPitch(player: ?*PlayerComposite, pitch_: f64) void {
        const control: ?*Control = Inheritance.upcast(?*Control, (Inheritance.jx((player orelse { Inheritance.raiseNull(); return; }).getControl(String.literal("RateControl"))) orelse return));
        if (Object.instanceOf(Object.of(control), RateControl)) {
            _ = (Inheritance.jx(jcall_N77125: { const jcall_N77125_jo = ((Inheritance.jx(Inheritance.cast(?*RateControl, control)) orelse return)); const jcall_N77125_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.larger(f64, @as(f64, 0.5), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 4))), pitch_)) * @as(f64, @floatFromInt(@as(i32, 100000)))))) }; break :jcall_N77125 Inheritance.call((jcall_N77125_jo orelse { Inheritance.raiseNull(); return; }), "setRate", jcall_N77125_ja); }) orelse return);
        }
    }
    

    pub fn trackSound(self: *Self, index: i32, player: ?*PlayerComposite, volume: i32) void {
        _ = Inheritance.cast(?*Channel, (Inheritance.jx(jcall_N77377: { const jcall_N77377_jo = JavaRc.rd(self.soundChannels); const jcall_N77377_ja = .{ Inheritance.box(@as(i32, index)), (Inheritance.jx(Inheritance.createInner(Channel, "create2", .{ player, volume }, self)) orelse return) }; break :jcall_N77377 Inheritance.call((jcall_N77377_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N77377_ja); }) orelse return));
        const pending: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pendingSoundPositions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, index)) })) orelse return));
        if (!Object.isNull(pending)) {
            _ = (Inheritance.jx(self.positionSound(index, (Inheritance.at(pending, 0) orelse return).*, (Inheritance.at(pending, 1) orelse return).*, (Inheritance.at(pending, 2) orelse return).*)) orelse return);
        }
    }
    

    pub fn trackMusic(self: *Self, index: i32, player: ?*PlayerComposite, volume: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.songVolumes) orelse { Inheritance.raiseNull(); return; }), "put", .{ player, Inheritance.box(@as(i32, volume)) })) orelse return);
        _ = Inheritance.cast(?*Channel, jcall_N77837: { const jcall_N77837_jo = JavaRc.rd(self.musicChannels); const jcall_N77837_ja = .{ Inheritance.box(@as(i32, index)), (Inheritance.jx(Inheritance.createInner(Channel, "create2", .{ player, volume }, self)) orelse return) }; break :jcall_N77837 Inheritance.call((jcall_N77837_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N77837_ja); });
    }
    // Sound and music channels have separate identifiers and persist across scenes.
    pub const Channel = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Channel";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        player: ?*PlayerComposite = null,
        volume: i32 = 0,
        volumeFraction: f64 = 0.0,
        paused: bool = false,
        spatial: bool = false,
        x: f64 = 0.0,
        y: f64 = 0.0,
        z: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
    }
        

        pub fn setVolume(self: *Self1, volume: i32) void {
            self.volume = volume;
            if (!self.spatial) {
                _ = (Inheritance.jx(Inheritance.call(self.jouter.?, "setPlaybackVolume", .{ JavaRc.rd(self.player), volume })) orelse return);
                return;
            }
            const dx: f64 = (self.x - self.jouter.?.listenerX);
            const dy: f64 = (self.y - self.jouter.?.listenerY);
            const dz: f64 = (self.z - self.jouter.?.listenerZ);
            const distance: f64 = @sqrt((((dx * dx) + (dy * dy)) + (dz * dz)));
            const horizontal: f64 = Inheritance.callStatic(Math, "hypot", .{ dx, dz });
            const pan: f64 = (if ((horizontal == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else (dx / horizontal));
            const level: f64 = (((@as(f64, @floatFromInt(volume)) * self.jouter.?.masterVolume_Field) * @as(f64, @floatFromInt(self.jouter.?.soundShare))) / ((@as(f64, @floatFromInt(@as(i32, 10000))) * Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), distance))));
            const angle: f64 = ((((pan + @as(f64, @floatFromInt(@as(i32, 1))))) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(@as(i32, 4))));
            _ = jcall_N67949: { const jcall_N67949_jo = JavaRc.rd(self.player); const jcall_N67949_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (level * @cos(angle)))), Inheritance.number(i32, Inheritance.rounded(i64, (level * @sin(angle)))) }; break :jcall_N67949 Inheritance.call((jcall_N67949_jo orelse { Inheritance.raiseNull(); return; }), "setVolume", jcall_N67949_ja); };
        }
        

        pub fn create2(player: ?*PlayerComposite, volume: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(player, volume);
            return this;
        }

        pub fn jinit2(this: *Self1, player: ?*PlayerComposite, volume: i32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.player, player);
            this.volume = volume;
        }
    };
};

