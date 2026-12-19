// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PrimaryWaypointHelper = @import("org/allbinary/game/input/form/PrimaryWaypointHelper.zig").PrimaryWaypointHelper;
const PathFindingLayerInterface = @import("org/allbinary/game/layer/PathFindingLayerInterface.zig").PathFindingLayerInterface;
const RTSLayerEvent = @import("org/allbinary/game/layer/RTSLayerEvent.zig").RTSLayerEvent;
const SensorAction = @import("org/allbinary/game/layer/SensorAction.zig").SensorAction;
const SensorActionFactory = @import("org/allbinary/game/layer/SensorActionFactory.zig").SensorActionFactory;
const WaypointBehaviorBase = @import("org/allbinary/game/layer/WaypointBehaviorBase.zig").WaypointBehaviorBase;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const UnitWaypointStrings = @import("org/allbinary/game/layer/unit/UnitWaypointStrings.zig").UnitWaypointStrings;
const WaypointEventListenerInterface = @import("org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.zig").WaypointEventListenerInterface;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventStrings = @import("org/allbinary/logic/util/event/EventStrings.zig").EventStrings;
const GeographicMapCellHistory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.zig").GeographicMapCellHistory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const ImmutableBasicArrayList = @import("org/allbinary/util/ImmutableBasicArrayList.zig").ImmutableBasicArrayList;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDWaypointBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.waypoint.GDWaypointBehavior";
    pub const java_interfaces = .{ WaypointEventListenerInterface };
    base: WaypointBehaviorBase = undefined,
    logUtil: ?*LogUtil = null,
    unitWaypointStrings: ?*UnitWaypointStrings = null,
    longWeaponRange: i32 = 0,
    sensorAction: ?*SensorAction = null,
    completeTimeDelayHelper: ?*TimeDelayHelper = null,
    currentGeographicMapCellHistoryP: ?*GeographicMapCellHistory = null,
    lastPathGeographicMapCellPosition: ?*GeographicMapCellPosition = null,
    currentPathGeographicMapCellPosition: ?*GeographicMapCellPosition = null,
    FAKE_WAYPOINT_LAYER: ?*CollidableDestroyableDamageableLayer = null,
    targetListP: ?*BasicArrayList = null,
    moving: bool = false,
    movingFromStopped: bool = false,
    waypointPathsListP: ?*BasicArrayList = null,
    possibleTargetList: ?*BasicArrayList = null,
    currentTargetDistance: i32 = 0,
    currentTargetLayerInterfaceP: ?*CollidableDestroyableDamageableLayer = null,
    currentTargetGeographicMapCellPosition: ?*GeographicMapCellPosition = null,
    trackingWaypoint: bool = false,
    associatedAdvancedRTSGameLayer: ?*PathFindingLayerInterface = null,
    repeatedToLong: ?*TimeDelayHelper = null,
    // Implements WaypointEventListenerInterface
    pub var DEFAULT: ?*BasicArrayList = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        DEFAULT = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(ImmutableBasicArrayList, "create2", .{ String.literal("DefaultAndImmutable"), 0 }));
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
        Inheritance.clinit(WaypointBehaviorBase);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.unitWaypointStrings = Inheritance.upcast(?*UnitWaypointStrings, UnitWaypointStrings.getInstance());
        this.longWeaponRange = 0;
        this.sensorAction = Inheritance.upcast(?*SensorAction, Inheritance.fieldPointer(SensorActionFactory.getInstance().?, "ATTACK").*);
        
        
        this.lastPathGeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66725: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66725 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        this.currentPathGeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66771: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66771 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        
        
        this.moving = false;
        this.movingFromStopped = false;
        this.waypointPathsListP = Inheritance.upcast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }));
        
        this.currentTargetDistance = @as(i32, std.math.maxInt(i32));
        this.currentTargetLayerInterfaceP = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, CollidableDestroyableDamageableLayer.getNullInstance());
        this.currentTargetGeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67121: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67121 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        this.trackingWaypoint = false;
        
        this.repeatedToLong = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 22000 });
    }
    

    pub fn create2(associatedAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(associatedAdvancedRTSGameLayer, fakeWaypoint);
        return this;
    }

    pub fn jinit2(this: *Self, associatedAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 30000 });
        this.targetListP = Inheritance.upcast(@TypeOf(this.targetListP), BasicArrayListD.create());
        this.possibleTargetList = Inheritance.upcast(@TypeOf(this.possibleTargetList), BasicArrayListD.create());
        _ = Inheritance.call(this, "setWaypointPathsList", .{ GDWaypointBehavior.DEFAULT });
        this.currentGeographicMapCellHistoryP = GeographicMapCellHistory.create();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
        Inheritance.bindOverrides(this);
    }
    

    pub fn initRange(self: *Self, weaponRange: i32) void {
        self.longWeaponRange = @divTrunc(weaponRange, 2);
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(EventStrings.getInstance().?, "PERFORMANCE_MESSAGE").*, self });
    }
    

    // throws Exception
    pub fn onWaypointEvent(self: *Self, event: ?*RTSLayerEvent) void {
        const advancedRTSGameLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, Inheritance.call(event.?, "getRtsLayer", .{  })));
        _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "onWaypointEvent", .{ self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer });
        if (Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "isSelected", .{  })) {
            _ = Inheritance.call(self, "addWaypointFromUser", .{ advancedRTSGameLayer });
        } else if (Inheritance.call(advancedRTSGameLayer.?, "shouldAddWaypointFromBuilding", .{  })) {
            _ = Inheritance.call(self, "addWaypointFromBuilding", .{ advancedRTSGameLayer });
        }
    }
    

    // throws Exception
    pub fn addWaypointFromUser(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        _ = advancedRTSGameLayer;
        _ = &self;
    }
    

    // throws Exception
    pub fn addWaypointFromBuilding(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        if (Object.same(advancedRTSGameLayer, Inheritance.call(PrimaryWaypointHelper.getInstance().?, "getWaypointLayer", .{  })) or Object.same(Inheritance.call(advancedRTSGameLayer.?, "getParentLayer", .{  }), Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getParentLayer", .{  }))) {
            if (!Inheritance.call(self.targetListP.?, "contains", .{ advancedRTSGameLayer })) {
                _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "addWaypointFromBuilding", .{ self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer });
                if (Inheritance.call(advancedRTSGameLayer.?, "isDestroyed", .{  })) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Trying to add a dead: "), advancedRTSGameLayer) }; break :exception error.Exception; }});
                }
                _ = Inheritance.call(self.targetListP.?, "add", .{ advancedRTSGameLayer });
                _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "addWaypointFromBuildingList", .{ self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetListP });
            }
        }
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn insertWaypoint(self: *Self, index: i32, rtsLayer: ?*CollidableDestroyableDamageableLayer) bool {
        if (Inheritance.call(self, "canInsertWaypoint", .{ index, rtsLayer })) {
            _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "insertWaypoint", .{ self.associatedAdvancedRTSGameLayer, index, rtsLayer, Inheritance.call(self, "getName", .{  }) });
            if (Inheritance.call(rtsLayer.?, "isDestroyed", .{  })) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Trying to add a dead: "), rtsLayer) }; break :exception error.Exception; }});
            }
            _ = Inheritance.call(self.targetListP.?, "addAt", .{ index, rtsLayer });
            _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "insertWaypointList", .{ self.associatedAdvancedRTSGameLayer, index, rtsLayer, Inheritance.call(self, "getName", .{  }), self.targetListP });
            return true;
        }
        return false;
    }
    

    pub fn move(self: *Self) void {
        if (Inheritance.call(self, "isMoving", .{  })) {
            _ = Inheritance.call(self, "setMovingFromStopped", .{ false });
        } else {
            _ = Inheritance.call(self, "setMovingFromStopped", .{ true });
        }
        _ = Inheritance.call(self, "setMoving", .{ false });
    }
    

    // throws Exception
    pub fn setRandomGeographicMapCellHistory(self: *Self, pathsList: ?*BasicArrayList) void {
        if (Object.same(pathsList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }))) {
            _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "setRandomGeographicMapCellHistory", .{ self.associatedAdvancedRTSGameLayer });
            return;
        }
        const size: i32 = Inheritance.call(pathsList.?, "size", .{  });
        _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "setRandomGeographicMapCellHistoryList", .{ self.associatedAdvancedRTSGameLayer, pathsList });
        if (size > 0) {
            const geographicMapCellPositionBasicArrayList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getRandom", .{ pathsList })));
            _ = Inheritance.call(self, "setGeographicMapCellHistoryPath", .{ geographicMapCellPositionBasicArrayList });
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(self: *Self, geographicMapCellPositionBasicArrayList: ?*BasicArrayList) void {
        self.lastPathGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.lastPathGeographicMapCellPosition), (jclinit_N69485: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69485 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        if (Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "isShowMoreCaptionStates", .{  })) {
            _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "PATHING").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").* });
        }
        _ = Inheritance.call(self.currentGeographicMapCellHistoryP.?, "init", .{  });
        _ = Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "init", .{ self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList });
        _ = Inheritance.call(self, "setTrackingWaypoint", .{ true });
        _ = Inheritance.call(Inheritance.call(self, "getCompleteTimeDelayHelper", .{  }).?, "setStartTimeTNT", .{  });
    }
    

    pub fn canInsertWaypoint(self: *Self, index: i32, rtsLayer: ?*CollidableDestroyableDamageableLayer) bool {
        _ = index;
        if (Inheritance.call(self.targetListP.?, "size", .{  }) > 4) {
        } else if (Inheritance.call(self.targetListP.?, "contains", .{ rtsLayer })) {
        } else {
            return true;
        }
        return false;
    }
    

    // throws Exception
    pub fn addBuildingChase(self: *Self, allbinaryLayer: ?*AllBinaryLayer, cellPosition: ?*GeographicMapCellPosition) void {
        _ = allbinaryLayer;
        _ = cellPosition;
        _ = &self;
    }
    

    // throws Exception
    pub fn moveAwayFromBuilding(self: *Self, buildingLayer: ?*PathFindingLayerInterface) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getCurrentGeographicMapCellPosition", .{  }));
        if (Object.same(geographicMapCellPosition, (jclinit_N70109: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70109 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return;
        }
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(Inheritance.call(buildingLayer.?, "getGeographicMapCellPositionArea", .{  }).?, "getOccupyingGeographicMapCellPositionList", .{  }));
        if (Inheritance.call(list.?, "contains", .{ geographicMapCellPosition })) {
            if (Inheritance.call(self, "insertWaypoint", .{ 0, self.FAKE_WAYPOINT_LAYER })) {
                _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "moveAwayFromBuilding", .{ self.associatedAdvancedRTSGameLayer });
                _ = Inheritance.call(self, "setCurrentTargetLayerInterface", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, self.FAKE_WAYPOINT_LAYER) });
                const pathsList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(buildingLayer.?, "getMoveOutOfBuildAreaPath", .{ geographicMapCellPosition }));
                _ = Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "setClosestGeographicMapCellHistory", .{ pathsList });
            }
        }
    }
    

    pub fn needToMove(self: *Self) bool {
        _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "needToMove", .{ self.associatedAdvancedRTSGameLayer, self });
        if (Inheritance.call(self, "isTrackingWaypoint", .{  }) or Object.same(self.sensorAction, Inheritance.fieldPointer(SensorActionFactory.getInstance().?, "EVADE").*) or (!Object.same(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) and Inheritance.arithmetic(.greater_equal, Inheritance.call(self, "getCurrentTargetDistance", .{  }), self.longWeaponRange + Inheritance.call(self.currentTargetLayerInterfaceP.?, "getHalfHeight", .{  })))) {
            _ = Inheritance.call(self.repeatedToLong.?, "setStartTimeTNT", .{  });
            return true;
        }
        if (Inheritance.call(self.repeatedToLong.?, "isTimeTNT", .{  })) {
            const message: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Repeating too long: "), Inheritance.call(self, "getMovementLogicAsString", .{  })));
            _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ message, self.associatedAdvancedRTSGameLayer });
        }
        return false;
    }
    

    pub fn getMovementLogicAsString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("isTrackingWaypoint: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isTrackingWaypoint", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" sensorAction: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.sensorAction.?, "name").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" getCurrentTargetLayerInterface: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ self.currentTargetLayerInterfaceP }) });
        if (!Object.same(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Target Range: ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(self, "getCurrentTargetDistance", .{  }) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" >= ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, self.longWeaponRange + Inheritance.call(self.currentTargetLayerInterfaceP.?, "getHalfHeight", .{  })) });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn isMovingFromStopped(self: *Self) bool {
        return self.movingFromStopped;
    }
    

    pub fn setMovingFromStopped(self: *Self, movingFromStopped: bool) void {
        self.movingFromStopped = movingFromStopped;
    }
    

    pub fn setWaypointPathsList(self: *Self, waypointPathsList: ?*BasicArrayList) void {
        self.waypointPathsListP = waypointPathsList;
    }
    

    pub fn getWaypointPathsList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.waypointPathsListP);
    }
    

    pub fn isMoving(self: *Self) bool {
        return self.moving;
    }
    

    pub fn setMoving(self: *Self, moving: bool) void {
        self.moving = moving;
    }
    

    pub fn isTrackingWaypoint(self: *Self) bool {
        return self.trackingWaypoint;
    }
    

    pub fn getPossibleTargetList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.possibleTargetList);
    }
    

    pub fn setLastPathGeographicMapCellPosition(self: *Self, lastPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        self.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    pub fn getLastPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, self.lastPathGeographicMapCellPosition);
    }
    

    pub fn setCurrentPathGeographicMapCellPosition(self: *Self, currentPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = Inheritance.call(Inheritance.call(self.associatedAdvancedRTSGameLayer.?, "getWaypointLogHelper", .{  }).?, "setCurrentPathGeographicMapCellPosition", .{ self.associatedAdvancedRTSGameLayer, self.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition });
        self.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    pub fn getCurrentPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, self.currentPathGeographicMapCellPosition);
    }
    

    pub fn setSensorAction(self: *Self, sensorAction: ?*SensorAction) void {
        self.sensorAction = sensorAction;
    }
    

    pub fn getSensorAction(self: *Self) ?*SensorAction {
        return Inheritance.upcast(?*SensorAction, self.sensorAction);
    }
    

    pub fn getTargetList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.targetListP);
    }
    

    // throws Exception
    pub fn setCurrentTargetLayerInterface(self: *Self, currentTargetLayerInterface: ?*CollidableDestroyableDamageableLayer) void {
        self.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (!Object.same(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            self.currentTargetGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.currentTargetGeographicMapCellPosition), Inheritance.call((Inheritance.cast(?*PathFindingLayerInterface, self.currentTargetLayerInterfaceP)).?, "getCurrentGeographicMapCellPosition", .{  }));
        } else {
            self.currentTargetGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.currentTargetGeographicMapCellPosition), (jclinit_N72546: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N72546 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        }
    }
    

    pub fn getCurrentTargetLayerInterface(self: *Self) ?*CollidableDestroyableDamageableLayer {
        return Inheritance.upcast(?*CollidableDestroyableDamageableLayer, self.currentTargetLayerInterfaceP);
    }
    

    pub fn setCurrentTargetDistance(self: *Self, currentTargetDistance: i32) void {
        self.currentTargetDistance = currentTargetDistance;
    }
    

    pub fn getCurrentTargetDistance(self: *Self) i32 {
        return self.currentTargetDistance;
    }
    

    pub fn getCompleteTimeDelayHelper(self: *Self) ?*TimeDelayHelper {
        return Inheritance.upcast(?*TimeDelayHelper, self.completeTimeDelayHelper);
    }
    

    pub fn getCurrentGeographicMapCellHistory(self: *Self) ?*GeographicMapCellHistory {
        return Inheritance.upcast(?*GeographicMapCellHistory, self.currentGeographicMapCellHistoryP);
    }
    

    pub fn setTrackingWaypoint(self: *Self, trackingWaypoint: bool) void {
        self.trackingWaypoint = trackingWaypoint;
    }
};

