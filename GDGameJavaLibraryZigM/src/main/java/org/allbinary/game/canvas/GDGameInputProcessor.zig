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
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const ConcurrentLinkedQueue = @import("java/util/concurrent/ConcurrentLinkedQueue.zig").ConcurrentLinkedQueue;
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const GDRGameInputProcessor = @import("org/allbinary/game/input/GDRGameInputProcessor.zig").GDRGameInputProcessor;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameInputStrings = @import("org/allbinary/game/input/GameInputStrings.zig").GameInputStrings;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const PlayerInput = @import("org/allbinary/game/input/PlayerInput.zig").PlayerInput;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDSpecialAnimation = @import("org/allbinary/game/canvas/GDSpecialAnimation.zig").GDSpecialAnimation;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

pub const GDGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameInputProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    gameInputStrings: ?*GameInputStrings = null,
    heldLetters: []bool = &.{},
    currentLetters: ?*ConcurrentLinkedQueue = null,
    digitEvents: []?*GameKeyEvent = &.{},
    physicalSpace: ?*GameKeyEvent = null,
    physicalControl: ?*GameKeyEvent = null,
    gameKeyEventList: ?*BasicArrayList = null,
    removalGameKeyEventList: ?*BasicArrayList = null,
    keyEventList: ?*BasicArrayList = null,
    removalKeyEventList: ?*BasicArrayList = null,
    playerGameInput: ?*PlayerGameInput = null,
    pub var LETTER_SCENES: ?*WeakHashMap = null;
    pub var NO_LETTERS: ?*ConcurrentLinkedQueue = null;
    pub var activeLetters: ?*ConcurrentLinkedQueue = null;
    pub var boundLetters: i32 = 0;
    pub var SPACE: ?*PhysicalKey = null;
    pub var CONTROL: ?*PhysicalKey = null;
    pub var RETURN: ?*PhysicalKey = null;
    pub var DIGITS: []?*PhysicalKey = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&LETTER_SCENES, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&NO_LETTERS, (Inheritance.jx(ConcurrentLinkedQueue.create()) orelse return));
        JavaRc.store(&activeLetters, Inheritance.upcast(?*ConcurrentLinkedQueue, GDGameInputProcessor.NO_LETTERS));
        JavaRc.store(&SPACE, (Inheritance.jx(PhysicalKey.create1(32)) orelse return));
        JavaRc.store(&CONTROL, (Inheritance.jx(PhysicalKey.create1(17)) orelse return));
        JavaRc.store(&RETURN, (Inheritance.jx(PhysicalKey.create1(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)) orelse return));
        JavaRc.store(&DIGITS, (Inheritance.jx(GDGameInputProcessor.createDigitKeys()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameInputProcessor");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDGameInputProcessor");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.gameInputStrings, Inheritance.upcast(?*GameInputStrings, (Inheritance.jx(GameInputStrings.getInstance()) orelse return)));
        JavaRc.store(&this.heldLetters, array_N67247: { const array_N67247_array = Inheritance.allocateArray(bool, @intCast(26)) catch unreachable; @memset(array_N67247_array, false); break :array_N67247 array_N67247_array; });
        JavaRc.store(&this.currentLetters, Inheritance.upcast(?*ConcurrentLinkedQueue, GDGameInputProcessor.NO_LETTERS));
        JavaRc.store(&this.digitEvents, (Inheritance.jx(this.createDigitEvents()) orelse return));
        JavaRc.store(&this.physicalSpace, Inheritance.upcast(?*GameKeyEvent, (Inheritance.jx(Inheritance.callStatic(GameKeyEvent, "createEvent", .{ this, 0, (GDGameInputProcessor.SPACE orelse { Inheritance.raiseNull(); return; }).code })) orelse return)));
        JavaRc.store(&this.physicalControl, Inheritance.upcast(?*GameKeyEvent, (Inheritance.jx(Inheritance.callStatic(GameKeyEvent, "createEvent", .{ this, 0, (GDGameInputProcessor.CONTROL orelse { Inheritance.raiseNull(); return; }).code })) orelse return)));
        JavaRc.store(&this.gameKeyEventList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.removalGameKeyEventList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.keyEventList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.removalKeyEventList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.playerGameInput, Inheritance.upcast(?*PlayerGameInput, (Inheritance.jx(PlayerInput.create5(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0)) orelse return)));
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
        this.initFields();
    }
    

    pub fn enqueueBoundLetter(letter: i32, down: bool) bool {
        if (Self.jclinit()) return Inheritance.none(bool);
        if ((((letter < @as(i32, @as(u16, 'A'))) or (letter > @as(i32, @as(u16, 'Z')))) or (((GDGameInputProcessor.boundLetters & (Inheritance.shifted(.left, i32, @as(i32, 1), ((letter -% @as(i32, @as(u16, 'A')))))))) == @as(i32, 0)))) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }
    

    pub fn registerLetterInput(scene: ?*GDSceneGlobals) void {
        if (Self.jclinit()) return Inheritance.none(void);
        {
            const monitor_N66686 = Object.monitor(JavaRc.rd(GDGameInputProcessor.LETTER_SCENES));
            if (Inheritance.thrown()) return;
            _ = monitor_N66686.enter();
            defer monitor_N66686.exit();
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(GDGameInputProcessor.LETTER_SCENES) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ scene })) orelse return)) {
                _ = Inheritance.cast(?*ConcurrentLinkedQueue, (Inheritance.jx(jcall_N66756: { const jcall_N66756_jo = JavaRc.rd(GDGameInputProcessor.LETTER_SCENES); const jcall_N66756_ja = .{ scene, (Inheritance.jx(ConcurrentLinkedQueue.create()) orelse return) }; break :jcall_N66756 Inheritance.call((jcall_N66756_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N66756_ja); }) orelse return));
            }
        }
    }
    

    pub fn enqueueLetter(letter: i32, down: bool) bool {
        const JReturn_3 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        const events: ?*ConcurrentLinkedQueue = Inheritance.upcast(?*ConcurrentLinkedQueue, JavaRc.rd(GDGameInputProcessor.activeLetters));
        if (((Object.same(events, JavaRc.rd(GDGameInputProcessor.NO_LETTERS)) or (letter < @as(i32, @as(u16, 'A')))) or (letter > @as(i32, @as(u16, 'Z'))))) {
            return false;
        }
        _ = (Inheritance.jx(Inheritance.call((events orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "offer", .{ Inheritance.box(@as(i32, (if (down) letter else (-%letter)))) })) orelse return Inheritance.none(JReturn_3));
        return true;
    }
    

    // throws Exception
    pub fn processLetters(self: *Self, globals: ?*GDSceneGlobals, manager: ?*AllBinaryLayerManager) void {
        var events: ?*ConcurrentLinkedQueue = null;
        const polled: i32 = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*) orelse { Inheritance.raiseNull(); return; }).polledLetterMask()) orelse return);
        {
            const monitor_N67472 = Object.monitor(JavaRc.rd(GDGameInputProcessor.LETTER_SCENES));
            if (Inheritance.thrown()) return;
            _ = monitor_N67472.enter();
            defer monitor_N67472.exit();
            if (((polled != @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(GDGameInputProcessor.LETTER_SCENES) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ globals })) orelse return))) {
                _ = (Inheritance.jx(GDGameInputProcessor.registerLetterInput(globals)) orelse return);
            }
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(GDGameInputProcessor.LETTER_SCENES) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ globals })) orelse return)) {
                {
                    var key: i32 = @as(i32, @as(u16, 'a'));
                    while (((key <= @as(i32, @as(u16, 'z'))) and (key < (Inheritance.arrayLength(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*) orelse return)))) : (key +%= 1) {
                    const jrcl_N67670 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67670);
                    if (Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, key) orelse return).*)), GDRGameInputProcessor)) {
                        _ = (Inheritance.jx(GDGameInputProcessor.registerLetterInput(globals)) orelse return);
                        break;
                    }
                    }
                }
            }
            events = Inheritance.upcast(@TypeOf(events), Inheritance.cast(?*ConcurrentLinkedQueue, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDGameInputProcessor.LETTER_SCENES) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ globals, JavaRc.rd(GDGameInputProcessor.NO_LETTERS) })) orelse return)));
        }
        if (!Object.same(JavaRc.rd(self.currentLetters), events)) {
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(self.heldLetters) orelse return))) : (i +%= 1) {
                (Inheritance.at(JavaRc.rd(self.heldLetters), i) orelse return).* = false;
                }
            }
            JavaRc.store(&self.currentLetters, events);
        }
        JavaRc.store(&GDGameInputProcessor.activeLetters, Inheritance.upcast(@TypeOf(GDGameInputProcessor.activeLetters), events));
        if (Object.same(events, JavaRc.rd(GDGameInputProcessor.NO_LETTERS))) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        const edge: ?*Integer = Inheritance.upcast(?*Integer, (Inheritance.jx(Inheritance.call((events orelse { Inheritance.raiseNull(); return; }), "poll", .{  })) orelse return));
        if (!Object.isNull(edge)) {
            const letter: i32 = Inheritance.abs((Inheritance.unboxed(i32, edge) orelse return));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*) orelse { Inheritance.raiseNull(); return; }).key(letter, ((Inheritance.unboxed(i32, edge) orelse return) > @as(i32, 0)))) orelse return);
            (Inheritance.at(JavaRc.rd(self.heldLetters), (letter -% @as(i32, @as(u16, 'A')))) orelse return).* = ((Inheritance.unboxed(i32, edge) orelse return) > @as(i32, 0));
        }
        var bindings: i32 = polled;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.heldLetters) orelse return))) : (i +%= 1) {
            const jrcl_N68744 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68744);
            const code: i32 = (@as(i32, @as(u16, 'a')) +% i);
            if (((code >= (Inheritance.arrayLength(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*) orelse return)) or !(Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, code) orelse return).*)), GDRGameInputProcessor)))) {
                continue;
            }
            bindings = (bindings | Inheritance.shifted(.left, i32, @as(i32, 1), i));
            const released: bool = (!Object.isNull(edge) and ((Inheritance.unboxed(i32, edge) orelse return) == (-%((@as(i32, @as(u16, 'A')) +% i)))));
            if ((!(Inheritance.at(self.heldLetters, i) orelse return).* and !released)) {
                continue;
            }
            const key: ?*GameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (Inheritance.jx(Inheritance.callStatic(GameKeyEvent, "createEvent", .{ self, 0, code })) orelse return));
            if (released) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, code) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processReleasedEvent", .{ manager, key })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, code) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processEvent", .{ manager, key })) orelse return);
            }
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }
    

    pub fn createDigitKeys() []?*PhysicalKey {
        const JReturn_11 = []?*PhysicalKey;
        if (Self.jclinit()) return Inheritance.none([]?*PhysicalKey);
        const keys: []?*PhysicalKey = array_N71373: { const array_N71373_array = Inheritance.allocateArray(?*PhysicalKey, @intCast(10)) catch unreachable; @memset(array_N71373_array, null); break :array_N71373 array_N71373_array; };
        JavaRc.store(&(Inheritance.at(keys, 0) orelse return Inheritance.none(JReturn_11)).*, Inheritance.upcast(@TypeOf((Inheritance.at(keys, 0) orelse return Inheritance.none(JReturn_11)).*), GDGameInputProcessor.RETURN));
        {
            var digit: i32 = 1;
            while ((digit < (Inheritance.arrayLength(keys) orelse return Inheritance.none(JReturn_11)))) : (digit +%= 1) {
            const jrcl_N71473 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71473);
            _ = value_N71485: { const value_N71485_ja = keys; const value_N71485_ji = digit; const value_N71485_jv = Inheritance.upcast(@TypeOf(value_N71485_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(keys, digit) orelse return Inheritance.none(JReturn_11)).*), (Inheritance.jx(PhysicalKey.create1((Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0 +% digit))) orelse return Inheritance.none(JReturn_11)))); JavaRc.store(&(Inheritance.at(value_N71485_ja, value_N71485_ji) orelse return Inheritance.none(JReturn_11)).*, value_N71485_jv); break :value_N71485 {}; };
            }
        }
        return keys;
    }
    

    pub fn createDigitEvents(self: *Self) []?*GameKeyEvent {
        const JReturn_13 = []?*GameKeyEvent;
        const events: []?*GameKeyEvent = array_N71743: { const array_N71743_array = Inheritance.allocateArray(?*GameKeyEvent, (Inheritance.arraySize((Inheritance.arrayLength(GDGameInputProcessor.DIGITS) orelse return Inheritance.none(JReturn_13))) orelse return Inheritance.none(JReturn_13))) catch unreachable; @memset(array_N71743_array, null); break :array_N71743 array_N71743_array; };
        {
            var digit: i32 = 0;
            while ((digit < (Inheritance.arrayLength(events) orelse return Inheritance.none(JReturn_13)))) : (digit +%= 1) {
            const jrcl_N71815 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71815);
            _ = value_N71827: { const value_N71827_ja = events; const value_N71827_ji = digit; const value_N71827_jv = Inheritance.upcast(@TypeOf(value_N71827_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(events, digit) orelse return Inheritance.none(JReturn_13)).*), (Inheritance.jx(Inheritance.callStatic(GameKeyEvent, "createEvent", .{ self, 0, ((Inheritance.at(GDGameInputProcessor.DIGITS, digit) orelse return Inheritance.none(JReturn_13)).* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).code })) orelse return Inheritance.none(JReturn_13)))); JavaRc.store(&(Inheritance.at(value_N71827_ja, value_N71827_ji) orelse return Inheritance.none(JReturn_13)).*, value_N71827_jv); break :value_N71827 {}; };
            }
        }
        return events;
    }
    

    pub fn enqueueDigit(digit: i32, down: bool) bool {
        const JReturn_15 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return (JavaRc.rd((Inheritance.at(GDGameInputProcessor.DIGITS, digit) orelse return Inheritance.none(JReturn_15)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).enqueue(down);
    }
    

    pub fn enqueueControl(down: bool) bool {
        const JReturn_16 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return (JavaRc.rd(GDGameInputProcessor.CONTROL) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).enqueue(down);
    }
    

    pub fn enqueueSpace(down: bool) bool {
        const JReturn_17 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return (JavaRc.rd(GDGameInputProcessor.SPACE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).enqueue(down);
    }
    

    pub fn enqueueReturn(down: bool) bool {
        const JReturn_18 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        return (JavaRc.rd(GDGameInputProcessor.RETURN) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).enqueue(down);
    }
    

    // throws Exception
    pub fn process(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, specialAnimation: ?*Animation) void {
        if (Object.same(specialAnimation, (Inheritance.jx(SpecialAnimation.getInstance()) orelse return))) {
            return;
        }
        const globals: ?*GDSceneGlobals = Inheritance.upcast(?*GDSceneGlobals, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*GDSpecialAnimation, specialAnimation)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getGlobals", .{  })) orelse return));
        _ = (Inheritance.jx(self.processLetters(globals, allbinaryLayerManager)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(GDGameInputProcessor.SPACE) orelse { Inheritance.raiseNull(); return; }).process(globals, allbinaryLayerManager, JavaRc.rd(self.physicalSpace))) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(GDGameInputProcessor.CONTROL) orelse { Inheritance.raiseNull(); return; }).process(globals, allbinaryLayerManager, JavaRc.rd(self.physicalControl))) orelse return);
        {
            var digit: i32 = 0;
            while ((digit < (Inheritance.arrayLength(GDGameInputProcessor.DIGITS) orelse return))) : (digit +%= 1) {
            const jrcl_N73434 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73434);
            _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(GDGameInputProcessor.DIGITS, digit) orelse return).*) orelse { Inheritance.raiseNull(); return; }).process(globals, allbinaryLayerManager, JavaRc.rd((Inheritance.at(self.digitEvents, digit) orelse return).*))) orelse return);
            }
        }
        var gameKeyEvent: ?*GameKeyEvent = null;
        const size: i32 = (Inheritance.jx((JavaRc.rd(self.gameKeyEventList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N73744 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73744);
            gameKeyEvent = JavaRc.hold(jrcl_N73744 - 1, Inheritance.upcast(@TypeOf(gameKeyEvent), (Inheritance.jx(Inheritance.cast(?*GameKeyEvent, (Inheritance.jx((JavaRc.rd(self.gameKeyEventList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(jcall_N73836: { const jcall_N73836_jo = JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*); const jcall_N73836_ja = .{ (Inheritance.jx((gameKeyEvent orelse { Inheritance.raiseNull(); return; }).getKey()) orelse return), true }; break :jcall_N73836 (jcall_N73836_jo orelse { Inheritance.raiseNull(); return; }).key(jcall_N73836_ja[0], jcall_N73836_ja[1]); }) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*), (Inheritance.jx((gameKeyEvent orelse { Inheritance.raiseNull(); return; }).getKey()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processEvent", .{ allbinaryLayerManager, gameKeyEvent })) orelse return);
            }
        }
        const size2: i32 = (Inheritance.jx((JavaRc.rd(self.removalGameKeyEventList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size2)) : (index +%= 1) {
            const jrcl_N74154 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74154);
            gameKeyEvent = JavaRc.hold(jrcl_N74154 - 1, Inheritance.upcast(@TypeOf(gameKeyEvent), (Inheritance.jx(Inheritance.cast(?*GameKeyEvent, (Inheritance.jx((JavaRc.rd(self.removalGameKeyEventList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(jcall_N74246: { const jcall_N74246_jo = JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*); const jcall_N74246_ja = .{ (Inheritance.jx((gameKeyEvent orelse { Inheritance.raiseNull(); return; }).getKey()) orelse return), false }; break :jcall_N74246 (jcall_N74246_jo orelse { Inheritance.raiseNull(); return; }).key(jcall_N74246_ja[0], jcall_N74246_ja[1]); }) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*), (Inheritance.jx((gameKeyEvent orelse { Inheritance.raiseNull(); return; }).getKey()) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processReleasedEvent", .{ allbinaryLayerManager, gameKeyEvent })) orelse return);
            }
        }
        var keyAsInteger: ?*Integer = null;
        const size3: i32 = (Inheritance.jx((JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        if ((size3 > @as(i32, 0))) {
            keyAsInteger = Inheritance.upcast(@TypeOf(keyAsInteger), (Inheritance.jx(Inheritance.cast(?*Integer, (Inheritance.jx((JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }).get(0)) orelse return))) orelse return));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "anyKeyProcessorArray").*, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "process", .{ allbinaryLayerManager, keyAsInteger })) orelse return);
        }
        {
            var index: i32 = 0;
            while ((index < size3)) : (index +%= 1) {
            const jrcl_N74777 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74777);
            keyAsInteger = JavaRc.hold(jrcl_N74777 - 1, Inheritance.upcast(@TypeOf(keyAsInteger), (Inheritance.jx(Inheritance.cast(?*Integer, (Inheritance.jx((JavaRc.rd(self.keyEventList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "unmappedInputProcessorArray").*), (Inheritance.jx(Inheritance.call((keyAsInteger orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "process", .{ allbinaryLayerManager, keyAsInteger })) orelse return);
            }
        }
        const size4: i32 = (Inheritance.jx((JavaRc.rd(self.removalKeyEventList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size4)) : (index +%= 1) {
            const jrcl_N75107 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75107);
            keyAsInteger = JavaRc.hold(jrcl_N75107 - 1, Inheritance.upcast(@TypeOf(keyAsInteger), (Inheritance.jx(Inheritance.cast(?*Integer, (Inheritance.jx((JavaRc.rd(self.removalKeyEventList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "unmappedInputProcessorArray").*), (Inheritance.jx(Inheritance.call((keyAsInteger orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return)) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processReleased", .{ allbinaryLayerManager, keyAsInteger })) orelse return);
            }
        }
        _ = self.processInput(allbinaryLayerManager);
    }
    

    // throws Exception
    pub fn processInput(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allbinaryLayerManager;
        { // try
            jtry_26: {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.playerGameInput) orelse { Inheritance.raiseNull(); break :jtry_26; }), "update", .{  })) orelse break :jtry_26);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |_| {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, JavaRc.rd(Inheritance.fieldPointer((self.gameInputStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS_INPUT").*) })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn getPlayerGameInput(self: *Self) ?*PlayerGameInput {
        return Inheritance.upcast(?*PlayerGameInput, JavaRc.rd(self.playerGameInput));
    }
    

    pub fn getGameKeyEventList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.gameKeyEventList));
    }
    // Deliver physical keys to the active scene, one edge per game tick.
    pub const PhysicalKey = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.PhysicalKey";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        code: i32 = 0,
        edges: ?*ConcurrentLinkedQueue = null,
        bound: bool = false,
        held: bool = false,

    fn initFields(this: *Self1) void {
            
            JavaRc.store(&this.edges, (Inheritance.jx(ConcurrentLinkedQueue.create()) orelse return));
            
            
    }
        

        pub fn create1(code: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(code);
            return this;
        }

        pub fn jinit1(this: *Self1, code: i32) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            this.code = code;
        }
        

        pub fn enqueue(self: *Self1, down: bool) bool {
            const JReturn_9 = bool;
            if (!self.bound) {
                return false;
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.edges) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "offer", .{ Inheritance.box(@as(bool, down)) })) orelse return Inheritance.none(JReturn_9));
            return true;
        }
        

        // throws Exception
        pub fn process(self: *Self1, globals: ?*GDSceneGlobals, manager: ?*AllBinaryLayerManager, key: ?*GameKeyEvent) void {
            const hasHandler: bool = Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, self.code) orelse return).*)), GDRGameInputProcessor);
            if ((!hasHandler and !(Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*) orelse { Inheritance.raiseNull(); return; }).pollsPhysicalKey(self.code)) orelse return))) {
                if (self.bound) {
                    self.bound = false;
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.edges) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
                }
                self.held = false;
                return;
            }
            self.bound = true;
            const edge: ?*Boolean = Inheritance.upcast(?*Boolean, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.edges) orelse { Inheritance.raiseNull(); return; }), "poll", .{  })) orelse return));
            if (!Object.isNull(edge)) {
                self.held = (Inheritance.unboxed(bool, edge) orelse return);
                _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "instructions").*) orelse { Inheritance.raiseNull(); return; }).key(self.code, self.held)) orelse return);
                if ((!self.held and hasHandler)) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, self.code) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processReleasedEvent", .{ manager, key })) orelse return);
                }
            }
            if ((self.held and hasHandler)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((globals orelse { Inheritance.raiseNull(); return; }), "inputProcessorArray").*, self.code) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "processEvent", .{ manager, key })) orelse return);
            }
        }
    };
};

