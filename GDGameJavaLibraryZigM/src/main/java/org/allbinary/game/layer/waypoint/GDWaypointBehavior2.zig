// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const PathFindingLayerInterface = @import("org/allbinary/game/layer/PathFindingLayerInterface.zig").PathFindingLayerInterface;
const SteeringVisitor = @import("org/allbinary/game/layer/SteeringVisitor.zig").SteeringVisitor;
const WaypointPathRunnable = @import("org/allbinary/game/layer/WaypointPathRunnable.zig").WaypointPathRunnable;
const WaypointPathRunnableBase = @import("org/allbinary/game/layer/WaypointPathRunnableBase.zig").WaypointPathRunnableBase;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const UnitWaypointStrings = @import("org/allbinary/game/layer/unit/UnitWaypointStrings.zig").UnitWaypointStrings;
const TrackingEventHandler = @import("org/allbinary/game/tracking/TrackingEventHandler.zig").TrackingEventHandler;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LayerDistanceUtil = @import("org/allbinary/math/LayerDistanceUtil.zig").LayerDistanceUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const ThreadPool = @import("org/allbinary/thread/ThreadPool.zig").ThreadPool;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const WaypointBase = GDWaypointBehavior.WaypointBase;
const GDWaypointBehavior = @import("org/allbinary/game/layer/waypoint/GDWaypointBehavior.zig").GDWaypointBehavior;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDWaypointBehavior2 = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.waypoint.GDWaypointBehavior2";
    base: GDWaypointBehavior = undefined,
    unitWaypointStrings: ?*UnitWaypointStrings = null,
    layerDistanceUtil: ?*LayerDistanceUtil = null,
    pathFindingThreadPool: ?*ThreadPool = null,
    targetWithoutSensors: bool = false,
    sensorRange: i32 = 0,
    closeRange: i32 = 0,
    progressTimeDelayHelper: ?*TimeDelayHelper = null,
    nextUnvisitedPathGeographicMapCellPositionP: ?*GeographicMapCellPosition = null,
    afterNextUnvisitedPathGeographicMapCellPosition: ?*GeographicMapCellPosition = null,
    wanderPathsList: ?*BasicArrayList = null,
    waypointPathRunnable: ?*WaypointPathRunnableBase = null,
    waitingOnTargetPath: bool = false,
    waitingOnWaypointPath: bool = false,
    targetWithoutCachedPathLayerInterface: ?*CollidableDestroyableDamageableLayer = null,
    buildingSteeringVisitor: ?*BuildingSteeringVisitor = null,
    const TARGET_DISTANCE: ?*String = String.literal("Target Distance");
    const TARGET_LAYER: ?*String = String.literal("Target Layer");
    var runningWaypointPathList: ?*BasicArrayList = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        runningWaypointPathList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        Inheritance.clinit(GDWaypointBehavior);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.unitWaypointStrings = Inheritance.upcast(?*UnitWaypointStrings, UnitWaypointStrings.getInstance());
        this.layerDistanceUtil = Inheritance.upcast(?*LayerDistanceUtil, LayerDistanceUtil.getInstance());
        this.pathFindingThreadPool = Inheritance.upcast(?*ThreadPool, PathFindingThreadPool.getInstance());
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        
        this.nextUnvisitedPathGeographicMapCellPositionP = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66806: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66806 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        this.afterNextUnvisitedPathGeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66852: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66852 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        
        
        this.waitingOnTargetPath = false;
        this.waitingOnWaypointPath = false;
        this.targetWithoutCachedPathLayerInterface = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, CollidableDestroyableDamageableLayer.getNullInstance());
        this.buildingSteeringVisitor = Inheritance.createInner(BuildingSteeringVisitor, "create", .{  }, this);
    }
    

    pub fn create2(ownerAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(ownerAdvancedRTSGameLayer, fakeWaypoint);
        return this;
    }

    pub fn jinit2(this: *Self, ownerAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerAdvancedRTSGameLayer, fakeWaypoint });
        this.initFields();
        this.progressTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 5000 });
        this.wanderPathsList = Inheritance.upcast(@TypeOf(this.wanderPathsList), BasicArrayListD.create());
        this.waypointPathRunnable = Inheritance.upcast(@TypeOf(this.waypointPathRunnable), WaypointPathRunnable.create());
        Inheritance.bindOverrides(this);
    }
    

    pub fn initRange(self: *Self, weaponRange: i32) void {
        _ = Inheritance.callSuper(&self.base, "initRange", .{ weaponRange });
        self.closeRange = weaponRange;
        self.sensorRange = weaponRange * 4;
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "initRange", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self.closeRange, self.sensorRange });
    }
    

    pub fn isRunning(self: *Self) bool {
        if (Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn processTick(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        if (Object.same(Inheritance.fieldPointer(self, "waypointPathsListP").*, (jclinit_N67594: { Inheritance.clinit(GDWaypointBehavior); break :jclinit_N67594 Inheritance.Declaring(GDWaypointBehavior, "DEFAULT").DEFAULT; }))) {
            return;
        }
        if (!Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance()) and Inheritance.arithmetic(.greater, Inheritance.call(Inheritance.call(self, "getCurrentGeographicMapCellHistory", .{  }).?, "getTotalVisited", .{  }), Inheritance.call(Inheritance.call(self, "getCurrentGeographicMapCellHistory", .{  }).?, "getTotalNotVisited", .{  }))) {
            _ = Inheritance.call(self, "updatePathOnTargetMove", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "VISITED_MOST_OF_THE_PATH").* });
        }
        if (Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            if (!Object.same(Inheritance.fieldPointer(self, "waypointPathsListP").*, GDWaypointBehavior2.runningWaypointPathList)) {
                _ = Inheritance.call(self.waypointPathRunnable.?, "setRunning", .{ false });
                if (self.waitingOnTargetPath) {
                    _ = Inheritance.call(self, "setTargetPath", .{  });
                } else if (self.waitingOnWaypointPath) {
                    _ = Inheritance.call(self, "setWaypointPath", .{ Inheritance.call(self.waypointPathRunnable.?, "getTargetLayer", .{  }) });
                } else {
                    { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Should not happen"))}); return; }
                }
            } else {
                _ = Inheritance.call(self, "updatePathOnTargetMove", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "RETURNING_AS_WAYPOINT_PATH_LIST").* });
                return;
            }
        }
        _ = Inheritance.call(self, "processTargetList", .{  });
        if (!Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            _ = Inheritance.call(self, "processWaypoint", .{  });
        } else {
            return;
        }
        if (!Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            _ = Inheritance.call(self, "processTargeting", .{  });
        } else {
            return;
        }
        if (!Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            _ = Inheritance.call(self, "teleportIfNoProgress", .{  });
        } else {
            return;
        }
    }
    

    // throws Exception
    pub fn onEnemyMovement(self: *Self, layerInterface: ?*PathFindingLayerInterface) void {
        const anotherTargetDistance: i32 = Inheritance.call(self.layerDistanceUtil.?, "getDistance", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*), Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface) });
        if (Object.same(layerInterface, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*)) {
            _ = Inheritance.call(self, "setCurrentTargetDistance", .{ anotherTargetDistance });
        } else {
            _ = Inheritance.call(self, "processPossibleTarget", .{ layerInterface, anotherTargetDistance });
        }
    }
    

    // throws Exception
    pub fn processPossibleTarget(self: *Self, layerInterface: ?*PathFindingLayerInterface, anotherTargetDistance: i32) void {
        const isShorterThanCurrentTargetDistance: bool = Inheritance.arithmetic(.greater, Inheritance.call(self, "getCurrentTargetDistance", .{  }), anotherTargetDistance);
        const isCurrentTargetDestroyed: bool = !Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance()) and Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "isDestroyed", .{  });
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processPossibleTarget", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed });
        if (Inheritance.call(self, "isWaypointListEmptyOrOnlyTargets", .{  }) and Inheritance.call(self, "isInSensorRange", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface), anotherTargetDistance }) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)) {
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processSetTarget", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, layerInterface, anotherTargetDistance });
            _ = Inheritance.call(self, "setTargetWithDistance", .{ layerInterface, anotherTargetDistance });
        } else if (Inheritance.call(self, "isCloseRange", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface), anotherTargetDistance }) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)) {
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processPossibleTargetCloser", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, layerInterface, anotherTargetDistance });
            _ = Inheritance.call(self, "setTargetWithDistance", .{ layerInterface, anotherTargetDistance });
        }
    }
    

    // throws Exception
    pub fn teleportIfNoProgress(self: *Self) void {
        if (Inheritance.call(self, "isTrackingWaypoint", .{  })) {
            if (Inheritance.call(self.progressTimeDelayHelper.?, "isTimeTNT", .{  }) and !Object.same(self.nextUnvisitedPathGeographicMapCellPositionP, (jclinit_N69346: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69346 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "teleportTo", .{ self.nextUnvisitedPathGeographicMapCellPositionP });
            }
            if (Inheritance.call(Inheritance.call(self, "getCompleteTimeDelayHelper", .{  }).?, "isTimeTNT", .{  })) {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "getTracked", .{  }).?, "get", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "getSize", .{  }), 1) })));
                _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "teleportTo", .{ geographicMapCellPosition });
            }
        }
    }
    

    // throws Exception
    pub fn updatePathOnTargetMove(self: *Self, reason: ?*String) void {
        _ = reason;
        const currentTargetLayerInterface: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*);
        if (!Object.same(currentTargetLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) {
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call((Inheritance.cast(?*PathFindingLayerInterface, currentTargetLayerInterface)).?, "getCurrentGeographicMapCellPosition", .{  }));
            if (Object.same(geographicMapCellPosition, (jclinit_N69810: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69810 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
                return;
            }
            if (!Object.same(Inheritance.fieldPointer(self, "currentTargetGeographicMapCellPosition").*, geographicMapCellPosition)) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "targetMovedSoRetarget", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
                _ = Inheritance.call(self, "setWaypointPathsList", .{ (jclinit_N69937: { Inheritance.clinit(GDWaypointBehavior); break :jclinit_N69937 Inheritance.Declaring(GDWaypointBehavior, "DEFAULT").DEFAULT; }) });
                _ = Inheritance.call(self, "setTarget", .{ Inheritance.cast(?*PathFindingLayerInterface, currentTargetLayerInterface) });
            } else {
            }
        } else {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
    }
    

    // throws Exception
    pub fn setTarget(self: *Self, layerInterface: ?*PathFindingLayerInterface) void {
        const anotherTargetDistance: i32 = Inheritance.call(self.layerDistanceUtil.?, "getDistance", .{ Inheritance.cast(?*AllBinaryLayer, Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*), Inheritance.cast(?*AllBinaryLayer, layerInterface) });
        _ = Inheritance.call(self, "setTargetWithDistance", .{ layerInterface, anotherTargetDistance });
    }
    

    // throws Exception
    pub fn setTargetWithDistance(self: *Self, layerInterface: ?*PathFindingLayerInterface, anotherTargetDistance: i32) void {
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "setTarget", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, layerInterface, anotherTargetDistance });
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "TARGET").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").* });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "setLoad", .{ 0 });
        _ = Inheritance.call(self, "setCurrentTargetDistance", .{ anotherTargetDistance });
        _ = Inheritance.call(self, "setCurrentTargetLayerInterface", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface) });
        _ = Inheritance.call(self, "setTrackingWaypoint", .{ false });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "clear", .{  });
        if (!Inheritance.call(self, "isCloseRange", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface), anotherTargetDistance }) and Inheritance.call(self, "canInsertWaypoint", .{ 0, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").* })) {
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCurrentGeographicMapCellPosition", .{  }));
            if (Object.same(geographicMapCellPosition, (jclinit_N70730: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70730 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
                return;
            }
            const pathFindingLayerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.cast(?*PathFindingLayerInterface, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*)));
            const waypoint: ?*WaypointBase = Inheritance.upcast(?*WaypointBase, Inheritance.call(Inheritance.call(pathFindingLayerInterface.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }));
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(waypoint.?, "getPathsListFromCacheOnly", .{ geographicMapCellPosition }));
            _ = Inheritance.call(self, "setWaypointPathsList", .{ list });
            if (Object.same(Inheritance.fieldPointer(self, "waypointPathsListP").*, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }))) {
                self.targetWithoutCachedPathLayerInterface = Inheritance.upcast(@TypeOf(self.targetWithoutCachedPathLayerInterface), Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*);
            } else if (Inheritance.call(Inheritance.fieldPointer(self, "waypointPathsListP").*.?, "size", .{  }) != 0) {
                _ = Inheritance.call(self, "setTargetPath", .{  });
            }
        }
    }
    

    // throws Exception
    pub fn setTargetPath(self: *Self) void {
        if (!Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance())) {
            if (Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "isDestroyed", .{  })) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "setTargetPath", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "KILL").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "ORANGE").* });
                _ = Inheritance.call(self, "clearTarget", .{  });
                return;
            }
            if (Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, Inheritance.call(self.waypointPathRunnable.?, "getTargetLayer", .{  }))) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "setTargetPathIgnoreNewPath", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self });
                _ = Inheritance.call(self, "insertWaypoint", .{ 0, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").* });
                _ = Inheritance.call(self, "setRandomGeographicMapCellHistory", .{ Inheritance.fieldPointer(self, "waypointPathsListP").* });
            }
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(self: *Self, geographicMapCellPositionBasicArrayList: ?*BasicArrayList) void {
        _ = Inheritance.call(self, "setCurrentPathGeographicMapCellPosition", .{ (jclinit_N71618: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71618 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }) });
        _ = Inheritance.call(self, "setNextUnvisitedPathGeographicMapCellPosition", .{ (jclinit_N71652: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71652 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }) });
        _ = Inheritance.callSuper(&self.base, "setGeographicMapCellHistoryPath", .{ geographicMapCellPositionBasicArrayList });
    }
    

    // throws Exception
    pub fn processWaypoint(self: *Self) void {
        const size: i32 = Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "size", .{  });
        if (size > 0) {
            const targetLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "get", .{ 0 })));
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processWaypoint", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, targetLayer, size });
            if (Inheritance.call(targetLayer.?, "isDestroyed", .{  })) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "WAYPOINT_DESTROYED_SHORT").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").* });
                _ = Inheritance.call(self, "removeWaypoint", .{ targetLayer, Inheritance.fieldPointer(self.unitWaypointStrings.?, "WAYPOINT_DESTROYED").* });
            } else {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCurrentGeographicMapCellPosition", .{  }));
                if (Object.same(geographicMapCellPosition, (jclinit_N72085: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N72085 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
                    return;
                }
                if (Inheritance.call(self, "isTrackingWaypoint", .{  })) {
                    _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processWaypointTracked", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self });
                    if (Inheritance.call(self, "visitIfAtMidPoint", .{ geographicMapCellPosition })) {
                        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processWaypointTrackedVisit", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, geographicMapCellPosition });
                    }
                    if (Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "isAllVisited2", .{  }) and !Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance())) {
                        const oldWaypointLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*));
                        _ = Inheritance.call(Inheritance.call(Inheritance.call(oldWaypointLayer.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "visit", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
                        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "ALL_VISITED_SHORT").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").* });
                        _ = Inheritance.call(self, "updatePathOnTargetMove", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "_ALL_VISITED_SHORT").* });
                    }
                } else if (Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance()) or Inheritance.fieldPointer(self, "waypointOverridesAttacking").*) {
                    const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(Inheritance.call(Inheritance.call(targetLayer.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "getPathsListFromCacheOnly", .{ geographicMapCellPosition }));
                    _ = Inheritance.call(self, "setWaypointPathsList", .{ list });
                    if (Object.same(Inheritance.fieldPointer(self, "waypointPathsListP").*, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }))) {
                        self.waitingOnWaypointPath = true;
                        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "THINKING").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").* });
                        _ = Inheritance.call(self, "runWaypointPathTask", .{ targetLayer });
                        return;
                    }
                    _ = Inheritance.call(self, "setWaypointPath", .{ targetLayer });
                }
            }
        }
    }
    

    // throws Exception
    pub fn wander(self: *Self) void {
        if (Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "isAllVisited2", .{  })) {
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "wander", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "WANDERING").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").* });
            _ = Inheritance.call(self.wanderPathsList.?, "clear", .{  });
            _ = Inheritance.call(self.wanderPathsList.?, "add", .{ Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getSurroundingGeographicMapCellPositionList", .{  }) });
            _ = Inheritance.call(self, "setRandomGeographicMapCellHistory", .{ self.wanderPathsList });
        }
        _ = Inheritance.call(self, "visitIfAtMidPoint", .{ Inheritance.call(self, "getCurrentPathGeographicMapCellPosition", .{  }) });
        _ = Inheritance.call(self, "updateCurrentPathGeographicMapCellPosition", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "trackTo", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "NEXT_PATH_NODE").* });
    }
    

    pub fn visitIfAtMidPoint(self: *Self, geographicMapCellPosition: ?*GeographicMapCellPosition) bool {
        const unitLayer: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, Inheritance.cast(?*CollidableDestroyableDamageableLayer, Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*));
        if (!Object.same(geographicMapCellPosition, (jclinit_N73575: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N73575 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and Object.same(self.nextUnvisitedPathGeographicMapCellPositionP, geographicMapCellPosition)) {
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(geographicMapCellPosition.?, "getMidPoint", .{  }));
            const afterNextPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(self.afterNextUnvisitedPathGeographicMapCellPosition.?, "getMidPoint", .{  }));
            var beyondMidPoint: bool = true;
            if (Object.same(Inheritance.call(geographicMapCellPosition.?, "getColumn", .{  }), Inheritance.call(self.afterNextUnvisitedPathGeographicMapCellPosition.?, "getColumn", .{  }))) {
            } else if (Inheritance.arithmetic(.less, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(afterNextPoint.?, "getX", .{  }))) {
                if (Inheritance.arithmetic(.less, Inheritance.plus(Inheritance.call(unitLayer.?, "getXP", .{  }), Inheritance.call(unitLayer.?, "getHalfWidth", .{  })), Inheritance.call(point.?, "getX", .{  }))) {
                    beyondMidPoint = false;
                }
            } else {
                if (Inheritance.arithmetic(.greater, Inheritance.plus(Inheritance.call(unitLayer.?, "getXP", .{  }), Inheritance.call(unitLayer.?, "getHalfWidth", .{  })), Inheritance.call(point.?, "getX", .{  }))) {
                    beyondMidPoint = false;
                }
            }
            if (Object.same(Inheritance.call(geographicMapCellPosition.?, "getRow", .{  }), Inheritance.call(self.afterNextUnvisitedPathGeographicMapCellPosition.?, "getRow", .{  }))) {
            } else if (Inheritance.arithmetic(.less, Inheritance.call(point.?, "getY", .{  }), Inheritance.call(afterNextPoint.?, "getY", .{  }))) {
                if (Inheritance.arithmetic(.less, Inheritance.plus(Inheritance.call(unitLayer.?, "getYP", .{  }), Inheritance.call(unitLayer.?, "getHalfHeight", .{  })), Inheritance.call(point.?, "getY", .{  }))) {
                    beyondMidPoint = false;
                }
            } else {
                if (Inheritance.arithmetic(.greater, Inheritance.plus(Inheritance.call(unitLayer.?, "getYP", .{  }), Inheritance.call(unitLayer.?, "getHalfHeight", .{  })), Inheritance.call(point.?, "getY", .{  }))) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "visit", .{ geographicMapCellPosition });
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn processTargetList(self: *Self) void {
        {
            var index: i32 = Inheritance.call(Inheritance.call(self, "getPossibleTargetList", .{  }).?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const layerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, Inheritance.call(Inheritance.call(self, "getPossibleTargetList", .{  }).?, "get", .{ index })));
            if (Inheritance.call(layerInterface.?, "isDestroyed", .{  })) {
                _ = Inheritance.call(Inheritance.call(self, "getPossibleTargetList", .{  }).?, "remove", .{ layerInterface });
            } else {
                _ = Inheritance.call(self, "onEnemyMovement", .{ layerInterface });
            }
            }
        }
        if (!Object.same(self.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) {
            self.waitingOnTargetPath = true;
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "THINKING_ABOUT_TARGET").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").* });
            _ = Inheritance.call(self, "runWaypointPathTask", .{ Inheritance.cast(?*PathFindingLayerInterface, Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*) });
            self.targetWithoutCachedPathLayerInterface = Inheritance.upcast(@TypeOf(self.targetWithoutCachedPathLayerInterface), CollidableDestroyableDamageableLayer.getNullInstance());
        }
        _ = Inheritance.call(Inheritance.call(self, "getPossibleTargetList", .{  }).?, "clear", .{  });
    }
    

    // throws Exception
    pub fn processTargeting(self: *Self) void {
        if (!Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance()) and (Inheritance.call(self, "isInSensorRange", .{ Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, Inheritance.call(self, "getCurrentTargetDistance", .{  }) }) or Inheritance.call(self, "isTrackingWaypoint", .{  }) or self.targetWithoutSensors)) {
            if (Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "isDestroyed", .{  })) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "targetDestroyed", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "KILL").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "ORANGE").* });
                _ = Inheritance.call(self, "clearTarget", .{  });
                return;
            }
            var dx: i32 = 0;
            var dy: i32 = 0;
            const associatedAdvancedRTSGameLayer2: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, Inheritance.cast(?*CollidableDestroyableDamageableLayer, Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*));
            if (Inheritance.call(self, "isTrackingWaypoint", .{  })) {
                _ = Inheritance.call(self, "updateCurrentPathGeographicMapCellPosition", .{  });
                const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(self.nextUnvisitedPathGeographicMapCellPositionP.?, "getMidPoint", .{  }));
                const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.fieldPointer(associatedAdvancedRTSGameLayer2.?, "allBinaryGameLayerManagerP").*));
                const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
                const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }));
                dx = Inheritance.plus(Inheritance.arithmetic(.subtract, Inheritance.plus(Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getXP", .{  }), Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getHalfWidth", .{  })), Inheritance.call(point.?, "getX", .{  })), Inheritance.call(tiledLayer.?, "getXP", .{  }));
                dy = Inheritance.plus(Inheritance.arithmetic(.subtract, Inheritance.plus(Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getYP", .{  }), Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getHalfHeight", .{  })), Inheritance.call(point.?, "getY", .{  })), Inheritance.call(tiledLayer.?, "getYP", .{  }));
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processTargeting", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, dx, dy });
            } else {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "processTargetingNonWayPoint", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, dx, dy });
                dx = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getXP", .{  }), Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getHalfWidth", .{  }))), (Inheritance.plus(Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "getXP", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "getHalfWidth", .{  }))));
                dy = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getYP", .{  }), Inheritance.call(associatedAdvancedRTSGameLayer2.?, "getHalfHeight", .{  }))), (Inheritance.plus(Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "getYP", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "getHalfHeight", .{  }))));
            }
            _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "trackToDXY", .{ dx, dy });
        } else {
            if (Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "isShowMoreCaptionStates", .{  })) {
                _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "STOP").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").* });
            }
            _ = Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "allStop", .{  });
        }
    }
    

    // throws Exception
    pub fn updateCurrentPathGeographicMapCellPosition(self: *Self) void {
        _ = Inheritance.call(self, "setLastPathGeographicMapCellPosition", .{ Inheritance.call(self, "getCurrentPathGeographicMapCellPosition", .{  }) });
        _ = Inheritance.call(self, "setCurrentPathGeographicMapCellPosition", .{ Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCurrentGeographicMapCellPosition", .{  }) });
        _ = Inheritance.call(self, "setNextUnvisitedPathGeographicMapCellPosition", .{ Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "getFirstUnvisited", .{  }) });
        self.afterNextUnvisitedPathGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.afterNextUnvisitedPathGeographicMapCellPosition), Inheritance.call(Inheritance.fieldPointer(self, "currentGeographicMapCellHistoryP").*.?, "getAfterIfNotLast", .{ self.nextUnvisitedPathGeographicMapCellPositionP }));
        if (!Object.same(Inheritance.call(self, "getCurrentPathGeographicMapCellPosition", .{  }), self.nextUnvisitedPathGeographicMapCellPositionP)) {
            _ = Inheritance.call(self.progressTimeDelayHelper.?, "setStartTimeTNT", .{  });
        }
    }
    

    // throws Exception
    pub fn setWaypointPath(self: *Self, waypointLayer: ?*PathFindingLayerInterface) void {
        if (Inheritance.call(Inheritance.fieldPointer(self, "waypointPathsListP").*.?, "size", .{  }) != 0) {
            _ = Inheritance.call(self, "setCurrentTargetLayerInterface", .{ Inheritance.cast(?*CollidableDestroyableDamageableLayer, waypointLayer) });
            _ = Inheritance.call(self, "setCurrentTargetDistance", .{ @as(i32, std.math.maxInt(i32)) });
            _ = Inheritance.call(self, "setRandomGeographicMapCellHistory", .{ Inheritance.fieldPointer(self, "waypointPathsListP").* });
        } else {
            _ = Inheritance.call(Inheritance.call(Inheritance.call(waypointLayer.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "visit", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getCaptionAnimationHelper", .{  }).?, "update", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "ALREADY_THERE_SHORT").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").* });
            _ = Inheritance.call(self, "updatePathOnTargetMove", .{ Inheritance.fieldPointer(self.unitWaypointStrings.?, "_ALREADY_THERE_SHORT").* });
        }
    }
    

    // throws Exception
    pub fn runWaypointPathTask(self: *Self, waypointLayer: ?*PathFindingLayerInterface) void {
        _ = Inheritance.call(self, "setWaypointPathsList", .{ GDWaypointBehavior2.runningWaypointPathList });
        if (Inheritance.call(self.waypointPathRunnable.?, "isRunning", .{  })) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Should never be running here"))}); return; }
        }
        _ = Inheritance.call(self.waypointPathRunnable.?, "setRunning", .{ true });
        _ = Inheritance.call(self.waypointPathRunnable.?, "setUnitLayer", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
        _ = Inheritance.call(self.waypointPathRunnable.?, "setTargetLayer", .{ waypointLayer });
        _ = Inheritance.call(self.pathFindingThreadPool.?, "runTaskWithPriority", .{ self.waypointPathRunnable });
    }
    

    // throws Exception
    pub fn removeWaypoint(self: *Self, waypointLayer: ?*PathFindingLayerInterface, reason: ?*String) void {
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "removeWaypoint", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, waypointLayer, reason });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "remove", .{ waypointLayer });
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "removeWaypointList", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self, Inheritance.fieldPointer(self, "targetListP").* });
        if (Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, waypointLayer)) {
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "removeWaypointClear", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
            _ = Inheritance.call(self, "clearTarget", .{  });
        }
    }
    

    // throws Exception
    pub fn clearTarget(self: *Self) void {
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "clearTarget", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").* });
        _ = Inheritance.call(self, "setCurrentTargetLayerInterface", .{ CollidableDestroyableDamageableLayer.getNullInstance() });
        _ = Inheritance.call(self, "setTrackingWaypoint", .{ false });
        _ = Inheritance.call(self, "setCurrentTargetDistance", .{ @as(i32, std.math.maxInt(i32)) });
        _ = Inheritance.call(TrackingEventHandler.getInstance().?, "fireEvent", .{ Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getTrackingEvent", .{  }) });
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(self: *Self) bool {
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self, "targetListP").*);
        if (Inheritance.call(list.?, "size", .{  }) == 0) {
            return true;
        }
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const layerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, Inheritance.call(list.?, "get", .{ index })));
            if (Inheritance.call(layerInterface.?, "isWaypointListEmptyOrOnlyTargets", .{  })) {
                return false;
            }
            }
        }
        return true;
    }
    

    pub fn isCloseRange(self: *Self, layerInterface: ?*CollidableDestroyableDamageableLayer, targetDistance: i32) bool {
        return Inheritance.arithmetic(.less, targetDistance, self.closeRange + Inheritance.call(layerInterface.?, "getHalfHeight", .{  }));
    }
    

    pub fn isInSensorRange(self: *Self, layerInterface: ?*CollidableDestroyableDamageableLayer, targetDistance: i32) bool {
        return Inheritance.arithmetic(.less, targetDistance, self.sensorRange + Inheritance.call(layerInterface.?, "getHalfHeight", .{  }));
    }
    

    pub fn getCurrentTargetingStateString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        if (!Object.same(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*, CollidableDestroyableDamageableLayer.getNullInstance())) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ GDWaypointBehavior2.TARGET_LAYER });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(Inheritance.fieldPointer(self, "currentTargetLayerInterfaceP").*.?, "getName", .{  }) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" with") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
            _ = Inheritance.call(stringBuffer.?, "append", .{ GDWaypointBehavior2.TARGET_DISTANCE });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.call(self, "getCurrentTargetDistance", .{  })) });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    // throws Exception
    pub fn addWaypointFromUser(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        if (Inheritance.call(advancedRTSGameLayer.?, "isDestroyed", .{  })) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Trying to add a dead: "), advancedRTSGameLayer) }; break :exception error.Exception; }});
        }
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypoint2LogHelper", .{  }).?, "addWaypointFromUser", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, advancedRTSGameLayer });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "targetListP").*.?, "add", .{ advancedRTSGameLayer });
        _ = Inheritance.call(self, "clearTarget", .{  });
    }
    

    // throws Exception
    pub fn addBuildingChase(self: *Self, allbinaryLayer: ?*AllBinaryLayer, cellPosition: ?*GeographicMapCellPosition) void {
        if (!Inheritance.call(Inheritance.call(self.buildingSteeringVisitor.?, "getList", .{  }).?, "contains", .{ allbinaryLayer })) {
            _ = Inheritance.call(Inheritance.call(self.buildingSteeringVisitor.?, "getList", .{  }).?, "add", .{ allbinaryLayer });
            _ = Inheritance.call(Inheritance.call(self.buildingSteeringVisitor.?, "getPositionList", .{  }).?, "add", .{ cellPosition });
        }
        if (!Inheritance.call(Inheritance.call(self, "getSteeringVisitorList", .{  }).?, "contains", .{ self.buildingSteeringVisitor })) {
            _ = Inheritance.call(Inheritance.call(self, "getSteeringVisitorList", .{  }).?, "add", .{ self.buildingSteeringVisitor });
        }
    }
    

    // throws Exception
    pub fn buildingChase(self: *Self, allbinaryLayer: ?*AllBinaryLayer, cellPosition: ?*GeographicMapCellPosition) bool {
        return Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "buildingChase", .{ allbinaryLayer, cellPosition });
    }
    

    pub fn getNextUnvisitedPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, self.nextUnvisitedPathGeographicMapCellPositionP);
    }
    

    pub fn setNextUnvisitedPathGeographicMapCellPosition(self: *Self, nextUnvisitedPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*.?, "getWaypointLogHelper", .{  }).?, "setNextUnvisitedPathGeographicMapCellPosition", .{ Inheritance.fieldPointer(self, "associatedAdvancedRTSGameLayer").*, self.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition });
        self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
    pub const BuildingSteeringVisitor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.waypoint.BuildingSteeringVisitor";
        base: SteeringVisitor = undefined,
        jouter: ?*Self = null,
        positionList: ?*BasicArrayList = null,

    fn initFields(this: *Self1) void {
            this.positionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
        

        pub fn visit(self: *Self1, anyType: ?Object) ?Object {
            _ = anyType;
            { // try
                if (Inheritance.call(Inheritance.call(self, "getList", .{  }).?, "size", .{  }) > 0) {
                    const allbinaryLayer: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.cast(?*AllBinaryLayer, Inheritance.call(Inheritance.call(self, "getList", .{  }).?, "get", .{ 0 })));
                    const cellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.call(self, "getPositionList", .{  }).?, "get", .{ 0 })));
                    const clear: bool = Inheritance.call(self.jouter.?, "buildingChase", .{ allbinaryLayer, cellPosition });
                    if (clear) {
                        _ = Inheritance.call(Inheritance.call(self, "getList", .{  }).?, "clear", .{  });
                        _ = Inheritance.call(self.positionList.?, "clear", .{  });
                        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*));
                    }
                    return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (jclinit_N79752: { Inheritance.clinit(Boolean); break :jclinit_N79752 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*));
            }
            // catch (Exception e):
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
//                 _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("visit"), e });
//                 return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*));
        }
        

        pub fn getPositionList(self: *Self1) ?*BasicArrayList {
            return Inheritance.upcast(?*BasicArrayList, self.positionList);
        }
    };
};

