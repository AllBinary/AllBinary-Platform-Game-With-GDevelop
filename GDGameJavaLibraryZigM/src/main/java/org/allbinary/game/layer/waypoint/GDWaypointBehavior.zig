// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.store(&DEFAULT, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(ImmutableBasicArrayList.create2(String.literal("DefaultAndImmutable"), 0)) orelse return)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.waypoint.GDWaypointBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.waypoint.GDWaypointBehavior");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(WaypointBehaviorBase)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.unitWaypointStrings, Inheritance.upcast(?*UnitWaypointStrings, (Inheritance.jx(UnitWaypointStrings.getInstance()) orelse return)));
        this.longWeaponRange = 0;
        JavaRc.store(&this.sensorAction, Inheritance.upcast(?*SensorAction, Inheritance.fieldPointer(((Inheritance.jx(SensorActionFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ATTACK").*));
        
        
        JavaRc.store(&this.lastPathGeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66768: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N66768 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        JavaRc.store(&this.currentPathGeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66818: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N66818 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        
        
        this.moving = false;
        this.movingFromStopped = false;
        JavaRc.store(&this.waypointPathsListP, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return)));
        
        this.currentTargetDistance = @as(i32, std.math.maxInt(i32));
        JavaRc.store(&this.currentTargetLayerInterfaceP, Inheritance.upcast(?*CollidableDestroyableDamageableLayer, (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return)));
        JavaRc.store(&this.currentTargetGeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67202: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N67202 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        
        
        JavaRc.store(&this.repeatedToLong, (Inheritance.jx(TimeDelayHelper.create1(22000)) orelse return));
    }
    

    pub fn create2(associatedAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(associatedAdvancedRTSGameLayer, fakeWaypoint);
        return this;
    }

    pub fn jinit2(this: *Self, associatedAdvancedRTSGameLayer: ?*PathFindingLayerInterface, fakeWaypoint: ?*CollidableDestroyableDamageableLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.associatedAdvancedRTSGameLayer, associatedAdvancedRTSGameLayer);
        JavaRc.store(&this.completeTimeDelayHelper, (Inheritance.jx(TimeDelayHelper.create1(30000)) orelse return));
        JavaRc.store(&this.targetListP, Inheritance.upcast(@TypeOf(this.targetListP), (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.possibleTargetList, Inheritance.upcast(@TypeOf(this.possibleTargetList), (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        _ = (Inheritance.jx(this.setWaypointPathsList(JavaRc.rd(GDWaypointBehavior.DEFAULT))) orelse return);
        JavaRc.store(&this.currentGeographicMapCellHistoryP, (Inheritance.jx(GeographicMapCellHistory.create()) orelse return));
        JavaRc.store(&this.FAKE_WAYPOINT_LAYER, fakeWaypoint);
        Inheritance.bindOverrides(this);
    }
    

    pub fn initRange(self: *Self, weaponRange: i32) void {
        self.longWeaponRange = @divTrunc(weaponRange, @as(i32, 2));
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(EventStrings.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "PERFORMANCE_MESSAGE").*), self });
    }
    

    // throws Exception
    pub fn onWaypointEvent(self: *Self, event: ?*RTSLayerEvent) void {
        const advancedRTSGameLayer: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, Inheritance.cast(?*PathFindingLayerInterface, (Inheritance.jx((event orelse { Inheritance.raiseNull(); return; }).getRtsLayer()) orelse return)));
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "onWaypointEvent", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), advancedRTSGameLayer })) orelse return);
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "isSelected", .{  })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call(self, "addWaypointFromUser", .{ advancedRTSGameLayer })) orelse return);
        } else if ((Inheritance.jx(Inheritance.call((advancedRTSGameLayer orelse { Inheritance.raiseNull(); return; }), "shouldAddWaypointFromBuilding", .{  })) orelse return)) {
            _ = (Inheritance.jx(self.addWaypointFromBuilding(advancedRTSGameLayer)) orelse return);
        }
    }
    

    // throws Exception
    pub fn addWaypointFromUser(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        _ = advancedRTSGameLayer;
        _ = &self;
    }
    

    // throws Exception
    pub fn addWaypointFromBuilding(self: *Self, advancedRTSGameLayer: ?*PathFindingLayerInterface) void {
        if ((Object.same(advancedRTSGameLayer, (Inheritance.jx(((Inheritance.jx(PrimaryWaypointHelper.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getWaypointLayer()) orelse return)) or Object.same((Inheritance.jx(Inheritance.call((advancedRTSGameLayer orelse { Inheritance.raiseNull(); return; }), "getParentLayer", .{  })) orelse return), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getParentLayer", .{  })) orelse return)))) {
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.targetListP) orelse { Inheritance.raiseNull(); return; }), "contains", .{ advancedRTSGameLayer })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "addWaypointFromBuilding", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), advancedRTSGameLayer })) orelse return);
                if ((Inheritance.jx(Inheritance.call((advancedRTSGameLayer orelse { Inheritance.raiseNull(); return; }), "isDestroyed", .{  })) orelse return)) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(Exception, "create1", .{ (Inheritance.jx(String.plus(String.literal("Trying to add a dead: "), advancedRTSGameLayer)) orelse return) })) orelse return)); return; }
                }
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.targetListP) orelse { Inheritance.raiseNull(); return; }), "add", .{ advancedRTSGameLayer })) orelse return);
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "addWaypointFromBuildingList", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), advancedRTSGameLayer, JavaRc.rd(self.targetListP) })) orelse return);
            }
        }
    }
    

    pub fn isWaypointListEmptyOrOnlyTargets(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    // throws Exception
    pub fn insertWaypoint(self: *Self, index: i32, rtsLayer: ?*CollidableDestroyableDamageableLayer) bool {
        const JReturn_8 = bool;
        if ((Inheritance.jx(self.canInsertWaypoint(index, rtsLayer)) orelse return Inheritance.none(JReturn_8))) {
            _ = (Inheritance.jx(jcall_N69016: { const jcall_N69016_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "getWaypointLogHelper", .{  })) orelse return Inheritance.none(JReturn_8)); const jcall_N69016_ja = .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), index, rtsLayer, (Inheritance.jx(self.base.getName()) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N69016 Inheritance.call((jcall_N69016_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "insertWaypoint", jcall_N69016_ja); }) orelse return Inheritance.none(JReturn_8));
            if ((Inheritance.jx(Inheritance.call((rtsLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "isDestroyed", .{  })) orelse return Inheritance.none(JReturn_8))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(Exception, "create1", .{ (Inheritance.jx(String.plus(String.literal("Trying to add a dead: "), rtsLayer)) orelse return Inheritance.none(JReturn_8)) })) orelse return Inheritance.none(JReturn_8))); return Inheritance.none(JReturn_8); }
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.targetListP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "addAt", .{ index, rtsLayer })) orelse return Inheritance.none(JReturn_8));
            _ = (Inheritance.jx(jcall_N69257: { const jcall_N69257_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "getWaypointLogHelper", .{  })) orelse return Inheritance.none(JReturn_8)); const jcall_N69257_ja = .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), index, rtsLayer, (Inheritance.jx(self.base.getName()) orelse return Inheritance.none(JReturn_8)), JavaRc.rd(self.targetListP) }; break :jcall_N69257 Inheritance.call((jcall_N69257_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "insertWaypointList", jcall_N69257_ja); }) orelse return Inheritance.none(JReturn_8));
            return true;
        }
        return false;
    }
    

    pub fn move(self: *Self) void {
        if ((Inheritance.jx(self.isMoving()) orelse return)) {
            _ = (Inheritance.jx(self.setMovingFromStopped(false)) orelse return);
        } else {
            _ = (Inheritance.jx(self.setMovingFromStopped(true)) orelse return);
        }
        _ = self.setMoving(false);
    }
    

    // throws Exception
    pub fn setRandomGeographicMapCellHistory(self: *Self, pathsList: ?*BasicArrayList) void {
        if (Object.same(pathsList, (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return))) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setRandomGeographicMapCellHistory", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer) })) orelse return);
            return;
        }
        const size: i32 = (Inheritance.jx((pathsList orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setRandomGeographicMapCellHistoryList", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), pathsList })) orelse return);
        if ((size > @as(i32, 0))) {
            const geographicMapCellPositionBasicArrayList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.cast(?*BasicArrayList, (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getRandom(pathsList)) orelse return))) orelse return));
            _ = (Inheritance.jx(Inheritance.call(self, "setGeographicMapCellHistoryPath", .{ geographicMapCellPositionBasicArrayList })) orelse return);
        }
    }
    

    // throws Exception
    pub fn setGeographicMapCellHistoryPath(self: *Self, geographicMapCellPositionBasicArrayList: ?*BasicArrayList) void {
        JavaRc.store(&self.lastPathGeographicMapCellPosition, Inheritance.upcast(@TypeOf(self.lastPathGeographicMapCellPosition), (jclinit_N70179: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N70179 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "isShowMoreCaptionStates", .{  })) orelse return)) {
            _ = (Inheritance.jx(jcall_N70239: { const jcall_N70239_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCaptionAnimationHelper", .{  })) orelse return); const jcall_N70239_ja = .{ JavaRc.rd(Inheritance.fieldPointer((self.unitWaypointStrings orelse { Inheritance.raiseNull(); return; }), "PATHING").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").*) }; break :jcall_N70239 Inheritance.call((jcall_N70239_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N70239_ja); }) orelse return);
        }
        _ = (Inheritance.jx((JavaRc.rd(self.currentGeographicMapCellHistoryP) orelse { Inheritance.raiseNull(); return; }).init()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "init", .{ JavaRc.rd(self.currentGeographicMapCellHistoryP), geographicMapCellPositionBasicArrayList })) orelse return);
        _ = (Inheritance.jx(self.setTrackingWaypoint(true)) orelse return);
        _ = ((Inheritance.jx(self.getCompleteTimeDelayHelper()) orelse return) orelse { Inheritance.raiseNull(); return; }).setStartTimeTNT();
    }
    

    pub fn canInsertWaypoint(self: *Self, index: i32, rtsLayer: ?*CollidableDestroyableDamageableLayer) bool {
        _ = index;
        const JReturn_12 = bool;
        if (((Inheritance.jx((JavaRc.rd(self.targetListP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).size()) orelse return Inheritance.none(JReturn_12)) > @as(i32, 4))) {
        } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.targetListP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "contains", .{ rtsLayer })) orelse return Inheritance.none(JReturn_12))) {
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
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return));
        if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N70958: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N70958 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            return;
        }
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((buildingLayer orelse { Inheritance.raiseNull(); return; }), "getGeographicMapCellPositionArea", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "getOccupyingGeographicMapCellPositionList", .{  })) orelse return));
        if ((Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "contains", .{ geographicMapCellPosition })) orelse return)) {
            if ((Inheritance.jx(self.insertWaypoint(0, JavaRc.rd(self.FAKE_WAYPOINT_LAYER))) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "moveAwayFromBuilding", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer) })) orelse return);
                _ = (Inheritance.jx(self.setCurrentTargetLayerInterface(Inheritance.cast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.FAKE_WAYPOINT_LAYER)))) orelse return);
                const pathsList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(Inheritance.call((buildingLayer orelse { Inheritance.raiseNull(); return; }), "getMoveOutOfBuildAreaPath", .{ geographicMapCellPosition })) orelse return));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "setClosestGeographicMapCellHistory", .{ pathsList })) orelse return);
            }
        }
    }
    

    pub fn needToMove(self: *Self) bool {
        const JReturn_15 = bool;
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getWaypointLogHelper", .{  })) orelse return Inheritance.none(JReturn_15)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "needToMove", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), self })) orelse return Inheritance.none(JReturn_15));
        if ((((Inheritance.jx(self.isTrackingWaypoint()) orelse return Inheritance.none(JReturn_15)) or Object.same(JavaRc.rd(self.sensorAction), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(SensorActionFactory.getInstance()) orelse return Inheritance.none(JReturn_15)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "EVADE").*))) or ((!Object.same(JavaRc.rd(self.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return Inheritance.none(JReturn_15))) and ((Inheritance.jx(self.getCurrentTargetDistance()) orelse return Inheritance.none(JReturn_15)) >= (self.longWeaponRange +% (Inheritance.jx((JavaRc.rd(self.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_15)))))))) {
            _ = (Inheritance.jx((JavaRc.rd(self.repeatedToLong) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).setStartTimeTNT()) orelse return Inheritance.none(JReturn_15));
            return true;
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.repeatedToLong) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "isTimeTNT", .{  })) orelse return Inheritance.none(JReturn_15))) {
            const message: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Repeating too long: "), (Inheritance.jx(self.getMovementLogicAsString()) orelse return Inheritance.none(JReturn_15))));
            _ = (Inheritance.jx(Inheritance.callStatic(ForcedLogUtil, "log", .{ message, JavaRc.rd(self.associatedAdvancedRTSGameLayer) })) orelse return Inheritance.none(JReturn_15));
        }
        return false;
    }
    

    pub fn getMovementLogicAsString(self: *Self) ?*String {
        const JReturn_16 = ?*String;
        const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(String.literal("isTrackingWaypoint: "))) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx(jcall_N72194: { const jcall_N72194_jo = stringBuffer; const jcall_N72194_ja = .{ (Inheritance.jx(self.isTrackingWaypoint()) orelse return Inheritance.none(JReturn_16)) }; break :jcall_N72194 (jcall_N72194_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).appendboolean(jcall_N72194_ja[0]); }) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(String.literal(" sensorAction: "))) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(JavaRc.rd(Inheritance.fieldPointer((self.sensorAction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "name").*))) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(String.literal(" getCurrentTargetLayerInterface: "))) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx(jcall_N72385: { const jcall_N72385_jo = stringBuffer; const jcall_N72385_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_16)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "toString", .{ JavaRc.rd(self.currentTargetLayerInterfaceP) })) orelse return Inheritance.none(JReturn_16)) }; break :jcall_N72385 (jcall_N72385_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(jcall_N72385_ja[0]); }) orelse return Inheritance.none(JReturn_16));
        if (!Object.same(JavaRc.rd(self.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return Inheritance.none(JReturn_16)))) {
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(String.literal(" Target Range: "))) orelse return Inheritance.none(JReturn_16));
            _ = (Inheritance.jx(jcall_N72564: { const jcall_N72564_jo = stringBuffer; const jcall_N72564_ja = .{ (Inheritance.jx(self.getCurrentTargetDistance()) orelse return Inheritance.none(JReturn_16)) }; break :jcall_N72564 (jcall_N72564_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).appendint(jcall_N72564_ja[0]); }) orelse return Inheritance.none(JReturn_16));
            _ = (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).append(String.literal(" >= "))) orelse return Inheritance.none(JReturn_16));
            _ = (Inheritance.jx(jcall_N72657: { const jcall_N72657_jo = stringBuffer; const jcall_N72657_ja = .{ (self.longWeaponRange +% (Inheritance.jx((JavaRc.rd(self.currentTargetLayerInterfaceP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.base.base.getHalfHeight()) orelse return Inheritance.none(JReturn_16))) }; break :jcall_N72657 (jcall_N72657_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).appendint(jcall_N72657_ja[0]); }) orelse return Inheritance.none(JReturn_16));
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
        JavaRc.store(&self.waypointPathsListP, waypointPathsList);
    }
    

    pub fn getWaypointPathsList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.waypointPathsListP));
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
        return Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.possibleTargetList));
    }
    

    pub fn setLastPathGeographicMapCellPosition(self: *Self, lastPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        JavaRc.store(&self.lastPathGeographicMapCellPosition, lastPathGeographicMapCellPosition);
    }
    

    pub fn getLastPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd(self.lastPathGeographicMapCellPosition));
    }
    

    pub fn setCurrentPathGeographicMapCellPosition(self: *Self, currentPathGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.associatedAdvancedRTSGameLayer) orelse { Inheritance.raiseNull(); return; }), "getWaypointLogHelper", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "setCurrentPathGeographicMapCellPosition", .{ JavaRc.rd(self.associatedAdvancedRTSGameLayer), JavaRc.rd(self.currentPathGeographicMapCellPosition), currentPathGeographicMapCellPosition })) orelse return);
        JavaRc.store(&self.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition);
    }
    

    pub fn getCurrentPathGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        return Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd(self.currentPathGeographicMapCellPosition));
    }
    

    pub fn setSensorAction(self: *Self, sensorAction: ?*SensorAction) void {
        JavaRc.store(&self.sensorAction, sensorAction);
    }
    

    pub fn getSensorAction(self: *Self) ?*SensorAction {
        return Inheritance.upcast(?*SensorAction, JavaRc.rd(self.sensorAction));
    }
    

    pub fn getTargetList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, JavaRc.rd(self.targetListP));
    }
    

    // throws Exception
    pub fn setCurrentTargetLayerInterface(self: *Self, currentTargetLayerInterface: ?*CollidableDestroyableDamageableLayer) void {
        JavaRc.store(&self.currentTargetLayerInterfaceP, currentTargetLayerInterface);
        if (!Object.same(JavaRc.rd(self.currentTargetLayerInterfaceP), (Inheritance.jx(CollidableDestroyableDamageableLayer.getNullInstance()) orelse return))) {
            JavaRc.store(&self.currentTargetGeographicMapCellPosition, Inheritance.upcast(@TypeOf(self.currentTargetGeographicMapCellPosition), (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, JavaRc.rd(self.currentTargetLayerInterfaceP))) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getCurrentGeographicMapCellPosition", .{  })) orelse return)));
        } else {
            JavaRc.store(&self.currentTargetGeographicMapCellPosition, Inheritance.upcast(@TypeOf(self.currentTargetGeographicMapCellPosition), (jclinit_N74025: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N74025 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        }
    }
    

    pub fn getCurrentTargetLayerInterface(self: *Self) ?*CollidableDestroyableDamageableLayer {
        return Inheritance.upcast(?*CollidableDestroyableDamageableLayer, JavaRc.rd(self.currentTargetLayerInterfaceP));
    }
    

    pub fn setCurrentTargetDistance(self: *Self, currentTargetDistance: i32) void {
        self.currentTargetDistance = currentTargetDistance;
    }
    

    pub fn getCurrentTargetDistance(self: *Self) i32 {
        return self.currentTargetDistance;
    }
    

    pub fn getCompleteTimeDelayHelper(self: *Self) ?*TimeDelayHelper {
        return Inheritance.upcast(?*TimeDelayHelper, JavaRc.rd(self.completeTimeDelayHelper));
    }
    

    pub fn getCurrentGeographicMapCellHistory(self: *Self) ?*GeographicMapCellHistory {
        return Inheritance.upcast(?*GeographicMapCellHistory, JavaRc.rd(self.currentGeographicMapCellHistoryP));
    }
    

    pub fn setTrackingWaypoint(self: *Self, trackingWaypoint: bool) void {
        self.trackingWaypoint = trackingWaypoint;
    }
};

