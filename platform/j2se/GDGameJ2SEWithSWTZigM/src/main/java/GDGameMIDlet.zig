// Generated Code Do Not Modify

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ResourceUtil = @import("org/allbinary/data/resource/ResourceUtil.zig").ResourceUtil;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const InputFeatureFactory = @import("org/allbinary/game/configuration/feature/InputFeatureFactory.zig").InputFeatureFactory;
const SensorFeatureFactory = @import("org/allbinary/game/configuration/feature/SensorFeatureFactory.zig").SensorFeatureFactory;
const AllMotionRecognizer = @import("org/allbinary/input/motion/AllMotionRecognizer.zig").AllMotionRecognizer;
const BasicMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.zig").BasicMotionGesturesHandler;
const GDGameMotionGestureListener = @import("org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.zig").GDGameMotionGestureListener;
const MotionGestureReceiveInterfaceFactory = @import("org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.zig").MotionGestureReceiveInterfaceFactory;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const EarlySoundsFactory = @import("org/allbinary/media/audio/EarlySoundsFactory.zig").EarlySoundsFactory;
const Sounds = @import("org/allbinary/media/audio/Sounds.zig").Sounds;
const DefaultGameInitializationListener = @import("org/allbinary/game/init/DefaultGameInitializationListener.zig").DefaultGameInitializationListener;
const GameMotionGestureListener = @import("org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.zig").GameMotionGestureListener;
const GDGameClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.zig").GDGameClientInformationInterfaceFactory;
const GDGameSoundsFactory = @import("org/allbinary/media/audio/GDGameSoundsFactory.zig").GDGameSoundsFactory;
const MidletJOGLInterface = @import("org/microemu/app/MidletJOGLInterface.zig").MidletJOGLInterface;
const org_allbinary_game_GDGameMIDlet = @import("org/allbinary/game/GDGameMIDlet.zig").GDGameMIDlet;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameMIDlet = struct {
    const Self = @This();
    pub const java_name = "GDGameMIDlet";
    pub const java_interfaces = .{ MidletJOGLInterface };
    base: org_allbinary_game_GDGameMIDlet = undefined,
    DEVICE_ID: i32 = 0,
    motionRecognizer: ?*AllMotionRecognizer = null,
    dragged: bool = false,
    // Implements MidletJOGLInterface

    fn initFields(this: *Self) void {
        this.DEVICE_ID = 0;
        JavaRc.store(&this.motionRecognizer, (Inheritance.jx(AllMotionRecognizer.create()) orelse return));
        this.dragged = false;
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
        Inheritance.construct(&this.base, "create1", .{ (Inheritance.jx(GDGameClientInformationInterfaceFactory.getFactoryInstance()) orelse return) }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        _ = (Inheritance.jx(GDGameSoftwareInfo.setTempClientInformation((Inheritance.jx(Inheritance.call(((Inheritance.jx(GDGameClientInformationInterfaceFactory.getFactoryInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getInstance", .{  })) orelse return))) orelse return);
        const motionGesturesHandler: ?*BasicMotionGesturesHandler = Inheritance.upcast(?*BasicMotionGesturesHandler, (Inheritance.jx(((Inheritance.jx(Inheritance.call((JavaRc.rd(this.motionRecognizer) orelse { Inheritance.raiseNull(); return; }), "getMotionGestureRecognizer", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getMotionGesturesHandler()) orelse return));
        _ = (Inheritance.jx(jcall_N66590: { const jcall_N66590_jo = motionGesturesHandler; const jcall_N66590_ja = .{ (Inheritance.jx(GameMotionGestureListener.create1((Inheritance.jx(MotionGestureReceiveInterfaceFactory.getInstance()) orelse return))) orelse return) }; break :jcall_N66590 Inheritance.call((jcall_N66590_jo orelse { Inheritance.raiseNull(); return; }), "addListenerInterface", jcall_N66590_ja); }) orelse return);
        _ = (Inheritance.jx(jcall_N66664: { const jcall_N66664_jo = motionGesturesHandler; const jcall_N66664_ja = .{ (Inheritance.jx(GDGameMotionGestureListener.create()) orelse return) }; break :jcall_N66664 Inheritance.call((jcall_N66664_jo orelse { Inheritance.raiseNull(); return; }), "addListenerInterface", jcall_N66664_ja); }) orelse return);
        _ = DefaultGameInitializationListener.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self) void {
        { // try
            jtry_3: {
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse break :jtry_3));
            _ = (Inheritance.jx(Inheritance.call((logUtil orelse { Inheritance.raiseNull(); break :jtry_3; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); break :jtry_3; }), "START").*), self, JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); break :jtry_3; }), "INIT").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N66917: { const jcall_N66917_jo = (Inheritance.jx(ResourceUtil.getInstance()) orelse break :jtry_3); const jcall_N66917_ja = .{ (Inheritance.jx(@import("java/lang/ClassLoader.zig").ClassLoader.of((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(self).?.class)))) orelse break :jtry_3))) orelse break :jtry_3) }; break :jcall_N66917 Inheritance.call((jcall_N66917_jo orelse { Inheritance.raiseNull(); break :jtry_3; }), "setClassLoader", jcall_N66917_ja); }) orelse break :jtry_3);
            const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse break :jtry_3));
            const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, (Inheritance.jx(GameFeatureFactory.getInstance()) orelse break :jtry_3));
            const inputFeatureFactory: ?*InputFeatureFactory = Inheritance.upcast(?*InputFeatureFactory, (Inheritance.jx(InputFeatureFactory.getInstance()) orelse break :jtry_3));
            const graphicsFeatureFactory: ?*GraphicsFeatureFactory = Inheritance.upcast(?*GraphicsFeatureFactory, (Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse break :jtry_3));
            const sensorFeatureFactory: ?*SensorFeatureFactory = Inheritance.upcast(?*SensorFeatureFactory, (Inheritance.jx(SensorFeatureFactory.getInstance()) orelse break :jtry_3));
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "removeDefault", .{ JavaRc.rd(Inheritance.fieldPointer((sensorFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "ORIENTATION_SENSORS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((sensorFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "NO_ORIENTATION").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((graphicsFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "IMAGE_GRAPHICS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((graphicsFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "SPRITE_FULL_GRAPHICS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "HEALTH_BARS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "DAMAGE_FLOATERS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "DROPPED_ITEMS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "SOUND").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((inputFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "MULTI_KEY_PRESS").*) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); break :jtry_3; }), "addDefault", .{ JavaRc.rd(Inheritance.fieldPointer((inputFeatureFactory orelse { Inheritance.raiseNull(); break :jtry_3; }), "REMOVE_DUPLICATE_KEY_PRESSES").*) })) orelse break :jtry_3);
            const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, (Inheritance.jx(GameConfigurationCentral.getInstance()) orelse break :jtry_3));
            const smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, (Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse break :jtry_3));
            _ = (Inheritance.jx(jcall_N67924: { const jcall_N67924_jo = JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "VIBRATION").*); const jcall_N67924_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); break :jtry_3; }).getAt(0)) orelse break :jtry_3) }; break :jcall_N67924 (jcall_N67924_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefaultValue(jcall_N67924_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "VIBRATION").*) orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefault()) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N68044: { const jcall_N68044_jo = JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SPEED_CHALLENGE_LEVEL").*); const jcall_N68044_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); break :jtry_3; }).getAt(4)) orelse break :jtry_3) }; break :jcall_N68044 (jcall_N68044_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefaultValue(jcall_N68044_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SPEED_CHALLENGE_LEVEL").*) orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefault()) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N68164: { const jcall_N68164_jo = JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SPEED").*); const jcall_N68164_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); break :jtry_3; }).getAt(9)) orelse break :jtry_3) }; break :jcall_N68164 (jcall_N68164_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefaultValue(jcall_N68164_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SPEED").*) orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefault()) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N68284: { const jcall_N68284_jo = JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "PLAYER_INPUT_WAIT").*); const jcall_N68284_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); break :jtry_3; }).getAt(0)) orelse break :jtry_3) }; break :jcall_N68284 (jcall_N68284_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefaultValue(jcall_N68284_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "PLAYER_INPUT_WAIT").*) orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefault()) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N68404: { const jcall_N68404_jo = JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SCALE").*); const jcall_N68404_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); break :jtry_3; }).getAt(3)) orelse break :jtry_3) }; break :jcall_N68404 (jcall_N68404_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefaultValue(jcall_N68404_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); break :jtry_3; }), "SCALE").*) orelse { Inheritance.raiseNull(); break :jtry_3; }).setDefault()) orelse break :jtry_3);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "CONSTRUCTOR").*), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn stopAll(self: *Self) void {
        { // try
            jtry_5: {
            _ = (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(Sounds, "create1", .{ (Inheritance.jx(EarlySoundsFactory.getInstance()) orelse break :jtry_5) })) orelse break :jtry_5).stopAll()) orelse break :jtry_5);
            _ = (Inheritance.jx((Inheritance.jx(Sounds.create1((Inheritance.jx(GDGameSoundsFactory.getInstance()) orelse break :jtry_5))) orelse break :jtry_5).stopAll()) orelse break :jtry_5);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("stopAll"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn mouseClicked(self: *Self, x: i32, y: i32, button: i32) void {
        _ = x;
        _ = y;
        _ = button;
        _ = &self;
    }
    

    pub fn mousePressed(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            jtry_8: {
            _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_8; }).processStartMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_8);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("mousePressed"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn mouseReleased(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            jtry_10: {
            self.dragged = false;
            _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_10; }).processEndMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_10);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("mouseReleased"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn mouseMoved(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            jtry_12: {
            if (self.dragged) {
                _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_12; }).processDraggedMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_12);
            } else {
                _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_12; }).processMovedMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_12);
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("mouseMoved"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn mouseDragged(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            jtry_14: {
            self.dragged = true;
            _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_14; }).processDraggedMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_14);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("mouseDragged"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn mouseWheelMoved(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            jtry_16: {
            _ = (Inheritance.jx((JavaRc.rd(self.motionRecognizer) orelse { Inheritance.raiseNull(); break :jtry_16; }).processScrolledMotionEvent(x, y, self.DEVICE_ID, button)) orelse break :jtry_16);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.base.base.base.base.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("mouseWheelMoved"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
};

