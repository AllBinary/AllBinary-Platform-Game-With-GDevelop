// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    pub const TARGET_DISTANCE: ?*String = String.literal("Target Distance");
    pub const TARGET_LAYER: ?*String = String.literal("Target Layer");
    pub var runningWaypointPathList: ?*BasicArrayList = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&runningWaypointPathList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.waypoint.GDWaypointBehavior2");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.waypoint.GDWaypointBehavior2");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDWaypointBehavior)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.unitWaypointStrings, Inheritance.upcast(?*UnitWaypointStrings, (Inheritance.jx(UnitWaypointStrings.getInstance()) orelse return)));
        JavaRc.store(&this.layerDistanceUtil, Inheritance.upcast(?*LayerDistanceUtil, (Inheritance.jx(LayerDistanceUtil.getInstance()) orelse return)));
        JavaRc.store(&this.pathFindingThreadPool, Inheritance.upcast(?*ThreadPool, (Inheritance.jx(PathFindingThreadPool.getInstance()) orelse return)));
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        
        JavaRc.store(&this.nextUnvisitedPathGeographicMapCellPositionP, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66843: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N66843 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        JavaRc.store(&this.afterNextUnvisitedPathGeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66893: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N66893 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        
        
        
        
        JavaRc.store(&this.targetWithoutCachedPathLayerInterface, Inheritance.upcast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)));
        JavaRc.store(&this.buildingSteeringVisitor, (Inheritance.jx(Inheritance.createInner(BuildingSteeringVisitor, "create", .{  }, this)) orelse return));
    }
    

    pub fn create2(ownerAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(ownerAdvancedRTSGameLayer, fakeWaypoint);
        return this;
    }

    pub fn jinit2(this: *Self, ownerAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerAdvancedRTSGameLayer, fakeWaypoint }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.progressTimeDelayHelper, (Inheritance.jx(TimeDelayHelper.create1(5000)) orelse return));
        JavaRc.store(&this.wanderPathsList, Inheritance.upcast(@TypeOf(this.wanderPathsList), (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.waypointPathRunnable, Inheritance.upcast(@TypeOf(this.waypointPathRunnable), (Inheritance.jx(WaypointPathRunnable.create()) orelse return)));
        Inheritance.bindOverrides(this);
    }
    

    pub fn initRange(self: *Self, weaponRange: i32) void {
        _ = (Inheritance.jx(self.base.initRange(weaponRange)) orelse return);
        self.closeRange = weaponRange;
        self.sensorRange = (weaponRange *% @as(i32, 4));
        _ = Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "initRange", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self.closeRange, self.sensorRange });
    }
    

    pub fn isRunning(self: *Self) bool {
        const JReturn_3 = bool;
        if ((Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).isRunning()) orelse return Inheritance.none(JReturn_3))) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn processTick(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        if (Object.same(JavaRc.rd(self.base.waypointPathsListP), JavaRc.rd(Inheritance.Declaring(GDWaypointBehavior, "DEFAULT").DEFAULT))) {
            return;
        }
        if ((!Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)) and ((Inheritance.jx(((Inheritance.jx(self.base.getCurrentGeographicMapCellHistory()) orelse return) orelse { Inheritance.raiseNull(); return; }).getTotalVisited()) orelse return) > (Inheritance.jx(((Inheritance.jx(self.base.getCurrentGeographicMapCellHistory()) orelse return) orelse { Inheritance.raiseNull(); return; }).getTotalNotVisited()) orelse return)))) {
            _ = (Inheritance.jx(self.updatePathOnTargetMove(JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "VISITED_MOST_OF_THE_PATH").*))) orelse return);
        }
        if ((Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).isRunning()) orelse return)) {
            if (!Object.same(JavaRc.rd(self.base.waypointPathsListP), JavaRc.rd(GDWaypointBehavior2.runningWaypointPathList))) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }), "setRunning", .{ false })) orelse return);
                if (self.waitingOnTargetPath) {
                    _ = (Inheritance.jx(self.setTargetPath()) orelse return);
                } else if (self.waitingOnWaypointPath) {
                    _ = (Inheritance.jx(self.setWaypointPath((Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).getTargetLayer()) orelse return))) orelse return);
                } else {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(Exception, "create1", .{ String.literal("Should not happen") })) orelse return)); return; }
                }
            } else {
                _ = (Inheritance.jx(self.updatePathOnTargetMove(JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "RETURNING_AS_WAYPOINT_PATH_LIST").*))) orelse return);
                return;
            }
        }
        _ = (Inheritance.jx(self.processTargetList()) orelse return);
        if (!(Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).isRunning()) orelse return)) {
            _ = (Inheritance.jx(self.processWaypoint()) orelse return);
        } else {
            return;
        }
        if (!(Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).isRunning()) orelse return)) {
            _ = (Inheritance.jx(self.processTargeting()) orelse return);
        } else {
            return;
        }
        if (!(Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).isRunning()) orelse return)) {
            _ = (Inheritance.jx(self.teleportIfNoProgress()) orelse return);
        } else {
            return;
        }
    }
    

    // throws Exception
    pub fn onEnemyMovement(self: *Self, layerInterface: ?*PathFindingLayerInterface) void {
        const anotherTargetDistance: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerDistanceUtil) orelse { Inheritance.raiseNull(); return; }), "getDistance", .{ (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.base.associatedAdvancedRTSGameLayer))) orelse return), (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface)) orelse return) })) orelse return);
        if (Object.same(layerInterface, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) {
            _ = (Inheritance.jx(self.base.setCurrentTargetDistance(anotherTargetDistance)) orelse return);
        } else {
            _ = (Inheritance.jx(self.processPossibleTarget(layerInterface, anotherTargetDistance)) orelse return);
        }
    }
    

    // throws Exception
    pub fn processPossibleTarget(self: *Self, layerInterface: ?*PathFindingLayerInterface, anotherTargetDistance: i32) void {
        const isShorterThanCurrentTargetDistance: bool = ((Inheritance.jx(self.base.getCurrentTargetDistance()) orelse return) > anotherTargetDistance);
        const isCurrentTargetDestroyed: bool = (!Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return));
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processPossibleTarget", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed })) orelse return);
        if ((((Inheritance.jx(self.isWaypointListEmptyOrOnlyTargets()) orelse return) and (Inheritance.jx(self.isInSensorRange((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface)) orelse return), anotherTargetDistance)) orelse return)) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)))) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processSetTarget", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, layerInterface, anotherTargetDistance })) orelse return);
            _ = (Inheritance.jx(self.setTargetWithDistance(layerInterface, anotherTargetDistance)) orelse return);
        } else if (((Inheritance.jx(self.isCloseRange((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface)) orelse return), anotherTargetDistance)) orelse return) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)))) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processPossibleTargetCloser", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, layerInterface, anotherTargetDistance })) orelse return);
            _ = (Inheritance.jx(self.setTargetWithDistance(layerInterface, anotherTargetDistance)) orelse return);
        }
    }
    

    // throws Exception
    pub fn teleportIfNoProgress(self: *Self) void {
        if ((Inheritance.jx(self.base.isTrackingWaypoint()) orelse return)) {
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.progressTimeDelayHelper) orelse { Inheritance.raiseNull(); return; }), "isTimeTNT", .{  })) orelse return) and !Object.same(JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP), JavaRc.rd((jclinit_N70102: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N70102 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))))) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "teleportTo", .{ JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP) })) orelse return);
            }
            if ((Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.getCompleteTimeDelayHelper()) orelse return) orelse { Inheritance.raiseNull(); return; }), "isTimeTNT", .{  })) orelse return)) {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.cast(?*GeographicMapCellPosition, (Inheritance.jx(jcall_N70254: { const jcall_N70254_jo = (Inheritance.jx((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }).getTracked()) orelse return); const jcall_N70254_ja = .{ ((Inheritance.jx((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }).getSize()) orelse return) -% @as(i32, 1)) }; break :jcall_N70254 (jcall_N70254_jo orelse { Inheritance.raiseNull(); return; }).get(jcall_N70254_ja[0]); }) orelse return))) orelse return));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "teleportTo", .{ geographicMapCellPosition })) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn updatePathOnTargetMove(self: *Self, reason: ?*String) void {
        _ = reason;
        const currentTargetLayerInterface: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.base.currentTargetLayerInterfaceP));
        if (!Object.same(currentTargetLayerInterface, (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return))) {
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, currentTargetLayerInterface)) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return));
            if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N70697: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N70697 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
                return;
            }
            if (!Object.same(JavaRc.rd(self.base.currentTargetGeographicMapCellPosition), geographicMapCellPosition)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "targetMovedSoRetarget", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
                _ = (Inheritance.jx(self.base.setWaypointPathsList(JavaRc.rd(Inheritance.Declaring(GDWaypointBehavior, "DEFAULT").DEFAULT))) orelse return);
                _ = (Inheritance.jx(self.setTarget((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, currentTargetLayerInterface)) orelse return))) orelse return);
            } else {
            }
        } else {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
        }
    }
    

    // throws Exception
    pub fn setTarget(self: *Self, layerInterface: ?*PathFindingLayerInterface) void {
        const anotherTargetDistance: i32 = (Inheritance.jx((JavaRc.rd(self.layerDistanceUtil) orelse { Inheritance.raiseNull(); return; }).getDistance((Inheritance.jx(Inheritance.cast(?*AllBinaryLayer, JavaRc.rd(self.base.associatedAdvancedRTSGameLayer))) orelse return), (Inheritance.jx(Inheritance.cast(?*AllBinaryLayer, layerInterface)) orelse return))) orelse return);
        _ = self.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }
    

    // throws Exception
    pub fn setTargetWithDistance(self: *Self, layerInterface: ?*PathFindingLayerInterface, anotherTargetDistance: i32) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setTarget", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, layerInterface, anotherTargetDistance })) orelse return);
        _ = (Inheritance.jx(jcall_N71368: { const jcall_N71368_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N71368_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "TARGET").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").*) }; break :jcall_N71368 Inheritance.call((jcall_N71368_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N71368_ja); }) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "setLoad", .{ 0 })) orelse return);
        _ = (Inheritance.jx(self.base.setCurrentTargetDistance(anotherTargetDistance)) orelse return);
        _ = (Inheritance.jx(self.base.setCurrentTargetLayerInterface((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface)) orelse return))) orelse return);
        _ = (Inheritance.jx(self.base.setTrackingWaypoint(false)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        if ((!(Inheritance.jx(self.isCloseRange((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, layerInterface)) orelse return), anotherTargetDistance)) orelse return) and (Inheritance.jx(self.base.canInsertWaypoint(0, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) orelse return))) {
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return));
            if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N71900: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N71900 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
                return;
            }
            const pathFindingLayerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, ((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) orelse return)));
            const waypoint: ?*WaypointBase = Inheritance.upcast(?*WaypointBase, (Inheritance.jx(((Inheritance.jx(Inheritance.call((pathFindingLayerInterface orelse { Inheritance.raiseNull(); return; }), "getWaypointBehavior", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getWaypoint()) orelse return));
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.call((waypoint orelse { Inheritance.raiseNull(); return; }), "getPathsListFromCacheOnly", .{ geographicMapCellPosition })) orelse return));
            _ = (Inheritance.jx(self.base.setWaypointPathsList(list)) orelse return);
            if (Object.same(JavaRc.rd(self.base.waypointPathsListP), (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return))) {
                JavaRc.store(&self.targetWithoutCachedPathLayerInterface, Inheritance.upcast(@TypeOf(self.targetWithoutCachedPathLayerInterface), self.base.currentTargetLayerInterfaceP));
            } else if (((Inheritance.jx((JavaRc.rd(self.base.waypointPathsListP) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) != @as(i32, 0))) {
                _ = (Inheritance.jx(self.setTargetPath()) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn setTargetPath(self: *Self) void {
        if (!Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return))) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setTargetPath", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
                _ = (Inheritance.jx(jcall_N72641: { const jcall_N72641_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N72641_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "KILL").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ORANGE").*) }; break :jcall_N72641 Inheritance.call((jcall_N72641_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N72641_ja); }) orelse return);
                _ = (Inheritance.jx(self.clearTarget()) orelse return);
                return;
            }
            if (Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).getTargetLayer()) orelse return))) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setTargetPathIgnoreNewPath", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self })) orelse return);
                _ = (Inheritance.jx(self.base.insertWaypoint(0, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) orelse return);
                _ = (Inheritance.jx(self.base.setRandomGeographicMapCellHistory(JavaRc.rd(self.base.waypointPathsListP))) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(self: *Self, geographicMapCellPositionBasicArrayList: ?*BasicArrayList) void {
        _ = (Inheritance.jx(self.base.setCurrentPathGeographicMapCellPosition(JavaRc.rd((jclinit_N73078: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N73078 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) orelse return);
        _ = (Inheritance.jx(self.setNextUnvisitedPathGeographicMapCellPosition(JavaRc.rd((jclinit_N73125: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N73125 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) orelse return);
        _ = self.base.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    // throws Exception
    pub fn processWaypoint(self: *Self) void {
        const size: i32 = (Inheritance.jx((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        if ((size > @as(i32, 0))) {
            const targetLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, (Inheritance.jx((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }).get(0)) orelse return))) orelse return));
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processWaypoint", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, targetLayer, size })) orelse return);
            if ((Inheritance.jx(Inheritance.call((targetLayer orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
                _ = (Inheritance.jx(jcall_N74864: { const jcall_N74864_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N74864_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "WAYPOINT_DESTROYED_SHORT").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").*) }; break :jcall_N74864 Inheritance.call((jcall_N74864_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N74864_ja); }) orelse return);
                _ = (Inheritance.jx(self.removeWaypoint(targetLayer, JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "WAYPOINT_DESTROYED").*))) orelse return);
            } else {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return));
                if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N73667: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N73667 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
                    return;
                }
                if ((Inheritance.jx(self.base.isTrackingWaypoint()) orelse return)) {
                    _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processWaypointTracked", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self })) orelse return);
                    if ((Inheritance.jx(self.visitIfAtMidPoint(geographicMapCellPosition)) orelse return)) {
                        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processWaypointTrackedVisit", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), geographicMapCellPosition })) orelse return);
                    }
                    if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }), "isAllVisited2", .{  })) orelse return) and !Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)))) {
                        const oldWaypointLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) orelse return));
                        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(((Inheritance.jx(Inheritance.call((oldWaypointLayer orelse { Inheritance.raiseNull(); return; }), "getWaypointBehavior", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getWaypoint()) orelse return) orelse { Inheritance.raiseNull(); return; }), "visit", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
                        _ = (Inheritance.jx(jcall_N74688: { const jcall_N74688_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N74688_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "ALL_VISITED_SHORT").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").*) }; break :jcall_N74688 Inheritance.call((jcall_N74688_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N74688_ja); }) orelse return);
                        _ = (Inheritance.jx(self.updatePathOnTargetMove(JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "_ALL_VISITED_SHORT").*))) orelse return);
                    }
                } else if ((Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)) or self.base.base.waypointOverridesAttacking)) {
                    const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.call(((Inheritance.jx(((Inheritance.jx(Inheritance.call((targetLayer orelse { Inheritance.raiseNull(); return; }), "getWaypointBehavior", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getWaypoint()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getPathsListFromCacheOnly", .{ geographicMapCellPosition })) orelse return));
                    _ = (Inheritance.jx(self.base.setWaypointPathsList(list)) orelse return);
                    if (Object.same(JavaRc.rd(self.base.waypointPathsListP), (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return))) {
                        self.waitingOnWaypointPath = true;
                        _ = (Inheritance.jx(jcall_N74051: { const jcall_N74051_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N74051_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "THINKING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").*) }; break :jcall_N74051 Inheritance.call((jcall_N74051_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N74051_ja); }) orelse return);
                        _ = (Inheritance.jx(self.runWaypointPathTask(targetLayer)) orelse return);
                        return;
                    }
                    _ = (Inheritance.jx(self.setWaypointPath(targetLayer)) orelse return);
                }
            }
        }
    }
    

    // throws Exception
    pub fn wander(self: *Self) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }), "isAllVisited2", .{  })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "wander", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
            _ = (Inheritance.jx(jcall_N75188: { const jcall_N75188_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N75188_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "WANDERING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "RED").*) }; break :jcall_N75188 Inheritance.call((jcall_N75188_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N75188_ja); }) orelse return);
            _ = (Inheritance.jx((JavaRc.rd(self.wanderPathsList) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
            _ = (Inheritance.jx(jcall_N75332: { const jcall_N75332_jo = JavaRc.rd(self.wanderPathsList); const jcall_N75332_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getSurroundingGeographicMapCellPositionList", .{  })) orelse return) }; break :jcall_N75332 Inheritance.call((jcall_N75332_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N75332_ja); }) orelse return);
            _ = (Inheritance.jx(self.base.setRandomGeographicMapCellHistory(JavaRc.rd(self.wanderPathsList))) orelse return);
        }
        _ = (Inheritance.jx(self.visitIfAtMidPoint((Inheritance.jx(self.base.getCurrentPathGeographicMapCellPosition()) orelse return))) orelse return);
        _ = (Inheritance.jx(self.updateCurrentPathGeographicMapCellPosition()) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "trackTo", .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "NEXT_PATH_NODE").*) });
    }
    

    pub fn visitIfAtMidPoint(self: *Self, geographicMapCellPosition: ?*GeographicMapCellPosition) bool {
        const JReturn_15 = bool;
        const unitLayer: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.base.associatedAdvancedRTSGameLayer))) orelse return Inheritance.none(JReturn_15)));
        if ((!Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N75707: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_15); break :jclinit_N75707 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) and Object.same(JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP), geographicMapCellPosition))) {
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).getMidPoint()) orelse return Inheritance.none(JReturn_15)));
            const afterNextPoint: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((JavaRc.rd(self.afterNextUnvisitedPathGeographicMapCellPosition) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).getMidPoint()) orelse return Inheritance.none(JReturn_15)));
            var beyondMidPoint: bool = true;
            if (((Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.getColumn()) orelse return Inheritance.none(JReturn_15)) == (Inheritance.jx((JavaRc.rd(self.afterNextUnvisitedPathGeographicMapCellPosition) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.getColumn()) orelse return Inheritance.none(JReturn_15)))) {
            } else if (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getX", .{  })) orelse return Inheritance.none(JReturn_15)) < (Inheritance.jx(Inheritance.call((afterNextPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getX", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                if ((((Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getXP()) orelse return Inheritance.none(JReturn_15)) +% (Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getHalfWidth()) orelse return Inheritance.none(JReturn_15))) < (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getX", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                    beyondMidPoint = false;
                }
            } else {
                if ((((Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getXP()) orelse return Inheritance.none(JReturn_15)) +% (Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getHalfWidth()) orelse return Inheritance.none(JReturn_15))) > (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getX", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                    beyondMidPoint = false;
                }
            }
            if (((Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.getRow()) orelse return Inheritance.none(JReturn_15)) == (Inheritance.jx((JavaRc.rd(self.afterNextUnvisitedPathGeographicMapCellPosition) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.getRow()) orelse return Inheritance.none(JReturn_15)))) {
            } else if (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getY", .{  })) orelse return Inheritance.none(JReturn_15)) < (Inheritance.jx(Inheritance.call((afterNextPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getY", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                if ((((Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getYP()) orelse return Inheritance.none(JReturn_15)) +% (Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_15))) < (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getY", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                    beyondMidPoint = false;
                }
            } else {
                if ((((Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getYP()) orelse return Inheritance.none(JReturn_15)) +% (Inheritance.jx((unitLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_15))) > (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getY", .{  })) orelse return Inheritance.none(JReturn_15)))) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return (JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn processTargetList(self: *Self) void {
        {
            var index: i32 = ((Inheritance.jx(((Inheritance.jx(self.base.getPossibleTargetList()) orelse return) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) -% @as(i32, 1));
            while ((index >= @as(i32, 0))) : (index -%= 1) {
            const jrcl_N76857 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76857);
            const layerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, (Inheritance.jx(((Inheritance.jx(self.base.getPossibleTargetList()) orelse return) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return));
            if ((Inheritance.jx(Inheritance.call((layerInterface orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.getPossibleTargetList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layerInterface })) orelse return);
            } else {
                _ = (Inheritance.jx(self.onEnemyMovement(layerInterface)) orelse return);
            }
            }
        }
        if (!Object.same(JavaRc.rd(self.targetWithoutCachedPathLayerInterface), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return))) {
            self.waitingOnTargetPath = true;
            _ = (Inheritance.jx(jcall_N77317: { const jcall_N77317_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N77317_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "THINKING_ABOUT_TARGET").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").*) }; break :jcall_N77317 Inheritance.call((jcall_N77317_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N77317_ja); }) orelse return);
            _ = (Inheritance.jx(self.runWaypointPathTask((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, JavaRc.rd(self.base.currentTargetLayerInterfaceP))) orelse return))) orelse return);
            JavaRc.store(&self.targetWithoutCachedPathLayerInterface, Inheritance.upcast(@TypeOf(self.targetWithoutCachedPathLayerInterface), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)));
        }
        _ = ((Inheritance.jx(self.base.getPossibleTargetList()) orelse return) orelse { Inheritance.raiseNull(); return; }).clear();
    }
    

    // throws Exception
    pub fn processTargeting(self: *Self) void {
        if ((!Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)) and ((((Inheritance.jx(self.isInSensorRange(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(self.base.getCurrentTargetDistance()) orelse return))) orelse return) or (Inheritance.jx(self.base.isTrackingWaypoint()) orelse return)) or self.targetWithoutSensors)))) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "targetDestroyed", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
                _ = (Inheritance.jx(jcall_N78103: { const jcall_N78103_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N78103_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "KILL").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ORANGE").*) }; break :jcall_N78103 Inheritance.call((jcall_N78103_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N78103_ja); }) orelse return);
                _ = (Inheritance.jx(self.clearTarget()) orelse return);
                return;
            }
            var dx: i32 = 0;
            var dy: i32 = 0;
            const associatedAdvancedRTSGameLayer2: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.base.associatedAdvancedRTSGameLayer))) orelse return));
            if ((Inheritance.jx(self.base.isTrackingWaypoint()) orelse return)) {
                _ = (Inheritance.jx(self.updateCurrentPathGeographicMapCellPosition()) orelse return);
                const point: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP) orelse { Inheritance.raiseNull(); return; }).getMidPoint()) orelse return));
                const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, (Inheritance.jx(Inheritance.cast(?*GeographicMapCompositeInterface, JavaRc.rd(Inheritance.fieldPointer((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }), "allBinaryGameLayerManagerP").*))) orelse return));
                const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, JavaRc.rd((Inheritance.at((Inheritance.jx(Inheritance.call((geographicMapCompositeInterface orelse { Inheritance.raiseNull(); return; }), "getGeographicMapInterface", .{  })) orelse return), 0) orelse return).*));
                const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, (Inheritance.jx(Inheritance.call((geographicMapInterface orelse { Inheritance.raiseNull(); return; }), "getAllBinaryTiledLayer", .{  })) orelse return));
                dx = ((((Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getXP()) orelse return) +% (Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfWidth()) orelse return)) -% (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return)) +% (Inheritance.jx((tiledLayer orelse { Inheritance.raiseNull(); return; }).base.getXP()) orelse return));
                dy = ((((Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getYP()) orelse return) +% (Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfHeight()) orelse return)) -% (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return)) +% (Inheritance.jx((tiledLayer orelse { Inheritance.raiseNull(); return; }).base.getYP()) orelse return));
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processTargeting", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), dx, dy })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "processTargetingNonWayPoint", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), dx, dy })) orelse return);
                dx = ((((Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getXP()) orelse return) +% (Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfWidth()) orelse return))) -% (((Inheritance.jx((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }).base.base.base.getXP()) orelse return) +% (Inheritance.jx((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfWidth()) orelse return))));
                dy = ((((Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getYP()) orelse return) +% (Inheritance.jx((associatedAdvancedRTSGameLayer2 orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfHeight()) orelse return))) -% (((Inheritance.jx((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }).base.base.base.getYP()) orelse return) +% (Inheritance.jx((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return; }).base.base.base.getHalfHeight()) orelse return))));
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "trackToDXY", .{ dx, dy })) orelse return);
        } else {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "isShowMoreCaptionStates", .{  })) orelse return)) {
                _ = (Inheritance.jx(jcall_N77845: { const jcall_N77845_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N77845_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "STOP").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").*) }; break :jcall_N77845 Inheritance.call((jcall_N77845_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N77845_ja); }) orelse return);
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "allStop", .{  })) orelse return);
        }
    }
    

    // throws Exception
    pub fn updateCurrentPathGeographicMapCellPosition(self: *Self) void {
        _ = (Inheritance.jx(self.base.setLastPathGeographicMapCellPosition((Inheritance.jx(self.base.getCurrentPathGeographicMapCellPosition()) orelse return))) orelse return);
        _ = (Inheritance.jx(self.base.setCurrentPathGeographicMapCellPosition((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return))) orelse return);
        _ = (Inheritance.jx(self.setNextUnvisitedPathGeographicMapCellPosition((Inheritance.jx((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }).getFirstUnvisited()) orelse return))) orelse return);
        JavaRc.store(&self.afterNextUnvisitedPathGeographicMapCellPosition, Inheritance.upcast(@TypeOf(self.afterNextUnvisitedPathGeographicMapCellPosition), (Inheritance.jx((JavaRc.rd(self.base.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }).getAfterIfNotLast(JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP))) orelse return)));
        if (!Object.same((Inheritance.jx(self.base.getCurrentPathGeographicMapCellPosition()) orelse return), JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP))) {
            _ = (Inheritance.jx((JavaRc.rd(self.progressTimeDelayHelper) orelse { Inheritance.raiseNull(); return; }).setStartTimeTNT()) orelse return);
        }
    }
    

    // throws Exception
    pub fn setWaypointPath(self: *Self, waypointLayer: ?*PathFindingLayerInterface) void {
        if (((Inheritance.jx((JavaRc.rd(self.base.waypointPathsListP) orelse { Inheritance.raiseNull(); return; }).size()) orelse return) != @as(i32, 0))) {
            _ = (Inheritance.jx(self.base.setCurrentTargetLayerInterface((Inheritance.jx(Inheritance.cast(?*CollidableDestroyableDamageableLayer, waypointLayer)) orelse return))) orelse return);
            _ = (Inheritance.jx(self.base.setCurrentTargetDistance(@as(i32, std.math.maxInt(i32)))) orelse return);
            _ = (Inheritance.jx(self.base.setRandomGeographicMapCellHistory(JavaRc.rd(self.base.waypointPathsListP))) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(((Inheritance.jx(Inheritance.call((waypointLayer orelse { Inheritance.raiseNull(); return; }), "getWaypointBehavior", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }).getWaypoint()) orelse return) orelse { Inheritance.raiseNull(); return; }), "visit", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
            _ = (Inheritance.jx(jcall_N80118: { const jcall_N80118_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N80118_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "ALREADY_THERE_SHORT").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").*) }; break :jcall_N80118 Inheritance.call((jcall_N80118_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N80118_ja); }) orelse return);
            _ = (Inheritance.jx(self.updatePathOnTargetMove(JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "_ALREADY_THERE_SHORT").*))) orelse return);
        }
    }
    

    // throws Exception
    pub fn runWaypointPathTask(self: *Self, waypointLayer: ?*PathFindingLayerInterface) void {
        _ = (Inheritance.jx(self.base.setWaypointPathsList(JavaRc.rd(GDWaypointBehavior2.runningWaypointPathList))) orelse return);
        if ((Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).isRunning()) orelse return)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(Exception, "create1", .{ String.literal("Should never be running here") })) orelse return)); return; }
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }), "setRunning", .{ true })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).setUnitLayer(JavaRc.rd(self.base.associatedAdvancedRTSGameLayer))) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.waypointPathRunnable) orelse { Inheritance.raiseNull(); return; }).setTargetLayer(waypointLayer)) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.pathFindingThreadPool) orelse { Inheritance.raiseNull(); return; }), "runTaskWithPriority", .{ JavaRc.rd(self.waypointPathRunnable) });
    }
    

    // throws Exception
    pub fn removeWaypoint(self: *Self, waypointLayer: ?*PathFindingLayerInterface, reason: ?*String) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "removeWaypoint", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, waypointLayer, reason })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }), "remove", .{ waypointLayer })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "removeWaypointList", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), self, JavaRc.rd(self.base.targetListP) })) orelse return);
        if (Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), waypointLayer)) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "removeWaypointClear", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
            _ = (Inheritance.jx(self.clearTarget()) orelse return);
        }
    }
    

    // throws Exception
    pub fn clearTarget(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "clearTarget", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) })) orelse return);
        _ = (Inheritance.jx(self.base.setCurrentTargetLayerInterface((Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return))) orelse return);
        _ = (Inheritance.jx(self.base.setTrackingWaypoint(false)) orelse return);
        _ = (Inheritance.jx(self.base.setCurrentTargetDistance(@as(i32, std.math.maxInt(i32)))) orelse return);
        _ = jcall_N81588: { const jcall_N81588_jo = (Inheritance.jx(TrackingEventHandler.getInstance()) orelse return); const jcall_N81588_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getTrackingEvent", .{  })) orelse return) }; break :jcall_N81588 Inheritance.call((jcall_N81588_jo orelse { Inheritance.raiseNull(); return; }), "fireEvent", jcall_N81588_ja); };
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(self: *Self) bool {
        const JReturn_24 = bool;
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.base.targetListP));
        if (((Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).size()) orelse return Inheritance.none(JReturn_24)) == @as(i32, 0))) {
            return true;
        }
        {
            var index: i32 = ((Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).size()) orelse return Inheritance.none(JReturn_24)) -% @as(i32, 1));
            while ((index >= @as(i32, 0))) : (index -%= 1) {
            const jrcl_N81824 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81824);
            const layerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).get(index)) orelse return Inheritance.none(JReturn_24)))) orelse return Inheritance.none(JReturn_24)));
            if ((Inheritance.jx(Inheritance.call((layerInterface orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "isWaypointListEmptyOrOnlyTargets", .{  })) orelse return Inheritance.none(JReturn_24))) {
                return false;
            }
            }
        }
        return true;
    }
    

    pub fn isCloseRange(self: *Self, layerInterface: ?*CollidableDestroyableDamageableLayer, targetDistance: i32) bool {
        const JReturn_26 = bool;
        return (targetDistance < (self.closeRange +% (Inheritance.jx((layerInterface orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_26))));
    }
    

    pub fn isInSensorRange(self: *Self, layerInterface: ?*CollidableDestroyableDamageableLayer, targetDistance: i32) bool {
        const JReturn_27 = bool;
        return (targetDistance < (self.sensorRange +% (Inheritance.jx((layerInterface orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_27))));
    }
    

    pub fn getCurrentTargetingStateString(self: *Self) ?*String {
        const JReturn_28 = ?*String;
        const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_28));
        if (!Object.same(JavaRc.rd(self.base.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return Inheritance.none(JReturn_28)))) {
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(JavaRc.rd(GDWaypointBehavior2.TARGET_LAYER))) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx(jcall_N82596: { const jcall_N82596_jo = stringBuffer; const jcall_N82596_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_28)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "SPACE").*) }; break :jcall_N82596 (jcall_N82596_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(jcall_N82596_ja[0]); }) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx(jcall_N82663: { const jcall_N82663_jo = stringBuffer; const jcall_N82663_ja = .{ (Inheritance.jx((JavaRc.rd(self.base.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).base.base.base.getName()) orelse return Inheritance.none(JReturn_28)) }; break :jcall_N82663 (jcall_N82663_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(jcall_N82663_ja[0]); }) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(String.literal(" with"))) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx(jcall_N82767: { const jcall_N82767_jo = stringBuffer; const jcall_N82767_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_28)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "SPACE").*) }; break :jcall_N82767 (jcall_N82767_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(jcall_N82767_ja[0]); }) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(JavaRc.rd(GDWaypointBehavior2.TARGET_DISTANCE))) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx(jcall_N82885: { const jcall_N82885_jo = stringBuffer; const jcall_N82885_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_28)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "SPACE").*) }; break :jcall_N82885 (jcall_N82885_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).append(jcall_N82885_ja[0]); }) orelse return Inheritance.none(JReturn_28));
            _ = (Inheritance.jx(jcall_N82952: { const jcall_N82952_jo = stringBuffer; const jcall_N82952_ja = .{ (Inheritance.jx(self.base.getCurrentTargetDistance()) orelse return Inheritance.none(JReturn_28)) }; break :jcall_N82952 (jcall_N82952_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).appendint(jcall_N82952_ja[0]); }) orelse return Inheritance.none(JReturn_28));
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    // throws Exception
    pub fn addWaypointFromUser(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        if ((Inheritance.jx(Inheritance.call((advancedRTSGameLayer orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(Exception, "create1", .{ (Inheritance.jx(String.plus(String.literal("Trying to add a dead: "), advancedRTSGameLayer)) orelse return) })) orelse return)); return; }
        }
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypoint2LogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "addWaypointFromUser", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), advancedRTSGameLayer })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.targetListP) orelse { Inheritance.raiseNull(); return; }), "add", .{ advancedRTSGameLayer })) orelse return);
        _ = self.clearTarget();
    }
    

    // throws Exception
    pub fn addBuildingChase(self: *Self, allbinaryLayer: ?*AllBinaryLayer, cellPosition: ?*GeographicMapCellPosition) void {
        if (!(Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.buildingSteeringVisitor) orelse { Inheritance.raiseNull(); return; }).base.getList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "contains", .{ allbinaryLayer })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.buildingSteeringVisitor) orelse { Inheritance.raiseNull(); return; }).base.getList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "add", .{ allbinaryLayer })) orelse return);
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.buildingSteeringVisitor) orelse { Inheritance.raiseNull(); return; }).getPositionList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "add", .{ cellPosition })) orelse return);
        }
        if (!(Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.base.getSteeringVisitorList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "contains", .{ JavaRc.rd(self.buildingSteeringVisitor) })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.base.base.getSteeringVisitorList()) orelse return) orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd(self.buildingSteeringVisitor) })) orelse return);
        }
    }
    

    // throws Exception
    pub fn buildingChase(self: *Self, allbinaryLayer: ?*AllBinaryLayer, cellPosition: ?*GeographicMapCellPosition) bool {
        const JReturn_34 = bool;
        return Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "buildingChase", .{ allbinaryLayer, cellPosition });
    }
    

    pub fn getNextUnvisitedPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP));
    }
    

    pub fn setNextUnvisitedPathGeographicMapCellPosition(self: *Self, nextUnvisitedPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setNextUnvisitedPathGeographicMapCellPosition", .{ JavaRc.rd(self.base.associatedAdvancedRTSGameLayer), JavaRc.rd(self.nextUnvisitedPathGeographicMapCellPositionP), nextUnvisitedPathGeographicMapCellPosition })) orelse return);
        JavaRc.store(&self.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
    }
    pub const BuildingSteeringVisitor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.waypoint.BuildingSteeringVisitor";
        base: SteeringVisitor = undefined,
        jouter: ?*Self = null,
        positionList: ?*BasicArrayList = null,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.positionList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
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
            const JReturn_30 = ?Object;
            { // try
                jtry_31: {
                if (((Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "getList", .{  })) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }).size()) orelse break :jtry_31) > @as(i32, 0))) {
                    const allbinaryLayer: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, (Inheritance.jx(Inheritance.cast(?*AllBinaryLayer, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "getList", .{  })) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }).get(0)) orelse break :jtry_31))) orelse break :jtry_31));
                    const cellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.cast(?*GeographicMapCellPosition, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "getPositionList", .{  })) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }).get(0)) orelse break :jtry_31))) orelse break :jtry_31));
                    const clear: bool = (Inheritance.jx(Inheritance.call(self.jouter.?, "buildingChase", .{ allbinaryLayer, cellPosition })) orelse break :jtry_31);
                    if (clear) {
                        _ = (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "getList", .{  })) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }).clear()) orelse break :jtry_31);
                        _ = (Inheritance.jx((JavaRc.rd(self.positionList) orelse { Inheritance.raiseNull(); break :jtry_31; }).clear()) orelse break :jtry_31);
                        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }), "NULL_OBJECT").*)));
                    }
                    return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(Inheritance.Declaring(Boolean, "FALSE").FALSE)));
                }
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse break :jtry_31) orelse { Inheritance.raiseNull(); break :jtry_31; }), "NULL_OBJECT").*)));
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |e| {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_30)));
                const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return Inheritance.none(JReturn_30)));
                _ = (Inheritance.jx(Inheritance.call((logUtil orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "EXCEPTION").*), self, String.literal("visit"), e })) orelse return Inheritance.none(JReturn_30));
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse return Inheritance.none(JReturn_30)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "NULL_OBJECT").*)));
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_30);
                unreachable;
            }
        }
        

        pub fn getPositionList(self: *Self1) ?*BasicArrayList {
            return Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.positionList));
        }
    };
};

