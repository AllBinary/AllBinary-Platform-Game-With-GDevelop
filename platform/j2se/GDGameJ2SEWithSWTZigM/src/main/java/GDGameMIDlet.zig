// Generated Code Do Not Modify

const std = @import("std");
const allocator = std.heap.page_allocator;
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
        this.motionRecognizer = AllMotionRecognizer.create();
        this.dragged = false;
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
        Inheritance.construct(&this.base, "create1", .{ GDGameClientInformationInterfaceFactory.getFactoryInstance() });
        this.initFields();
        _ = Inheritance.callStatic(GDGameSoftwareInfo, "setTempClientInformation", .{ Inheritance.call(GDGameClientInformationInterfaceFactory.getFactoryInstance().?, "getInstance", .{  }) });
        const motionGesturesHandler: ?*BasicMotionGesturesHandler = Inheritance.upcast(?*BasicMotionGesturesHandler, Inheritance.call(Inheritance.call(this.motionRecognizer.?, "getMotionGestureRecognizer", .{  }).?, "getMotionGesturesHandler", .{  }));
        _ = Inheritance.call(motionGesturesHandler.?, "addListenerInterface", .{ Inheritance.callStatic(GameMotionGestureListener, "create1", .{ MotionGestureReceiveInterfaceFactory.getInstance() }) });
        _ = Inheritance.call(motionGesturesHandler.?, "addListenerInterface", .{ GDGameMotionGestureListener.create() });
        _ = DefaultGameInitializationListener.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self) void {
        { // try
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
            _ = Inheritance.call(ResourceUtil.getInstance().?, "setClassLoader", .{ @import("java/lang/ClassLoader.zig").ClassLoader.of(@as(?*anyopaque, @ptrCast(@constCast(Object.of(self).?.class)))) });
            const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
            const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, GameFeatureFactory.getInstance());
            const inputFeatureFactory: ?*InputFeatureFactory = Inheritance.upcast(?*InputFeatureFactory, InputFeatureFactory.getInstance());
            const graphicsFeatureFactory: ?*GraphicsFeatureFactory = Inheritance.upcast(?*GraphicsFeatureFactory, GraphicsFeatureFactory.getInstance());
            const sensorFeatureFactory: ?*SensorFeatureFactory = Inheritance.upcast(?*SensorFeatureFactory, SensorFeatureFactory.getInstance());
            _ = Inheritance.call(features.?, "removeDefault", .{ Inheritance.fieldPointer(sensorFeatureFactory.?, "ORIENTATION_SENSORS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(sensorFeatureFactory.?, "NO_ORIENTATION").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "IMAGE_GRAPHICS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "SPRITE_FULL_GRAPHICS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "HEALTH_BARS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "DAMAGE_FLOATERS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "DROPPED_ITEMS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(gameFeatureFactory.?, "SOUND").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(inputFeatureFactory.?, "MULTI_KEY_PRESS").* });
            _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(inputFeatureFactory.?, "REMOVE_DUPLICATE_KEY_PRESSES").* });
            const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, GameConfigurationCentral.getInstance());
            const smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "VIBRATION").*.?, "setDefaultValue", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ 0 }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "VIBRATION").*.?, "setDefault", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*.?, "setDefaultValue", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ 4 }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*.?, "setDefault", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED").*.?, "setDefaultValue", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ 9 }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED").*.?, "setDefault", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "PLAYER_INPUT_WAIT").*.?, "setDefaultValue", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ 0 }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "PLAYER_INPUT_WAIT").*.?, "setDefault", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SCALE").*.?, "setDefaultValue", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ 3 }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SCALE").*.?, "setDefault", .{  });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
    }
    

    pub fn stopAll(self: *Self) void {
        _ = &self;
        { // try
            _ = Inheritance.callStatic(Sounds, "create1", .{ EarlySoundsFactory.getInstance() }).stopAll();
            _ = Inheritance.callStatic(Sounds, "create1", .{ GDGameSoundsFactory.getInstance() }).stopAll();
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("stopAll"), e });
    }
    

    pub fn mouseClicked(self: *Self, x: i32, y: i32, button: i32) void {
        _ = x;
        _ = y;
        _ = button;
        _ = &self;
    }
    

    pub fn mousePressed(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            _ = Inheritance.call(self.motionRecognizer.?, "processStartMotionEvent", .{ x, y, self.DEVICE_ID, button });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("mousePressed"), e });
    }
    

    pub fn mouseReleased(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            self.dragged = false;
            _ = Inheritance.call(self.motionRecognizer.?, "processEndMotionEvent", .{ x, y, self.DEVICE_ID, button });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("mouseReleased"), e });
    }
    

    pub fn mouseMoved(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            if (self.dragged) {
                _ = Inheritance.call(self.motionRecognizer.?, "processDraggedMotionEvent", .{ x, y, self.DEVICE_ID, button });
            } else {
                _ = Inheritance.call(self.motionRecognizer.?, "processMovedMotionEvent", .{ x, y, self.DEVICE_ID, button });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("mouseMoved"), e });
    }
    

    pub fn mouseDragged(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            self.dragged = true;
            _ = Inheritance.call(self.motionRecognizer.?, "processDraggedMotionEvent", .{ x, y, self.DEVICE_ID, button });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("mouseDragged"), e });
    }
    

    pub fn mouseWheelMoved(self: *Self, x: i32, y: i32, button: i32) void {
        { // try
            _ = Inheritance.call(self.motionRecognizer.?, "processScrolledMotionEvent", .{ x, y, self.DEVICE_ID, button });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("mouseWheelMoved"), e });
    }
};

