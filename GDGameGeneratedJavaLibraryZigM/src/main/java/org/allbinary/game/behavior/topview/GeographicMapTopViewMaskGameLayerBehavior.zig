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
// package org.allbinary.game.behavior.topview

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const MultiGeographicMapBehavior = @import("org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.zig").MultiGeographicMapBehavior;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const GravityUtil = @import("org/allbinary/game/physics/acceleration/GravityUtil.zig").GravityUtil;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GeographicMapTopViewMaskGameLayerBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior";
    base: GeographicMapTopViewLayerBehavior = undefined,
    logUtil: ?*LogUtil = null,
    gravityUtil: ?*GravityUtil = null,
    geographicMapBehavior: ?*MultiGeographicMapBehavior = null,
    unsafeGeographicMapCellPositionList: ?*BasicArrayList = null,
    unsafePossibleGeographicMapCellPositionList: ?*BasicArrayList = null,
    autoStepBlocks: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.gravityUtil, Inheritance.upcast(?*GravityUtil, (Inheritance.jx(GravityUtil.getInstance()) orelse return)));
        JavaRc.store(&this.geographicMapBehavior, (Inheritance.jx(MultiGeographicMapBehavior.create()) orelse return));
        JavaRc.store(&this.unsafeGeographicMapCellPositionList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.unsafePossibleGeographicMapCellPositionList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        
    }
    

    pub fn create3(maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(maxGravityActionIndex, autoStepBlocks, offsetY);
        return this;
    }

    pub fn jinit3(this: *Self, maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) void {
        _ = &this;
        _ = offsetY;
        Inheritance.construct(&this.base, "create1", .{ maxGravityActionIndex }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        this.autoStepBlocks = autoStepBlocks;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn gravity(self: *Self, velocityProperties: ?*VelocityProperties, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        if (!Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N66598: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N66598 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.geographicMapBehavior) orelse { Inheritance.raiseNull(); return; }).getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)) orelse return);
            const hasSolidBlock: bool = (Inheritance.jx(self.base.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)) orelse return);
            if (!hasSolidBlock) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gravityUtil) orelse { Inheritance.raiseNull(); return; }), "process", .{ velocityProperties, Inheritance.fieldPointer((self.gravityUtil orelse { Inheritance.raiseNull(); return; }), "GAME_GRAVITY_VELOCITY").* })) orelse return);
                _ = (Inheritance.jx((velocityProperties orelse { Inheritance.raiseNull(); return; }).limitXYToForwardAndReverseMaxVelocity()) orelse return);
                _ = (Inheritance.jx(self.base.base.gravity()) orelse return);
            } else {
            }
        }
    }
    

    // throws Exception
    pub fn get(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellPositionList: ?*BasicArrayList, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*BasicArrayList {
        _ = &self;
        const JReturn_3 = ?*BasicArrayList;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, (Inheritance.jx(Inheritance.cast(?*GDCustomGameLayer, layer)) orelse return Inheritance.none(JReturn_3)));
        const frame: i32 = (Inheritance.jx(Inheritance.call(((Inheritance.jx((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).base.getIndexedAnimationInterface()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getFrame", .{  })) orelse return Inheritance.none(JReturn_3));
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, JavaRc.rd((Inheritance.at((Inheritance.at(JavaRc.rd((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).base.rectangleArrayOfArrays), Inheritance.fieldPointer(((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).base.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "animation").*) orelse return Inheritance.none(JReturn_3)).*, frame) orelse return Inheritance.none(JReturn_3)).*));
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).getPoint()) orelse return Inheritance.none(JReturn_3)));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, (Inheritance.jx(Inheritance.call((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getViewPosition", .{  })) orelse return Inheritance.none(JReturn_3)));
        const viewX: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getX", .{  })) orelse return Inheritance.none(JReturn_3));
        const viewY: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getY", .{  })) orelse return Inheritance.none(JReturn_3));
        const xCellPosition: i32 = ((viewX +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getX", .{  })) orelse return Inheritance.none(JReturn_3))) +% (-%x));
        const yCellPosition: i32 = ((viewY +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getY", .{  })) orelse return Inheritance.none(JReturn_3))) +% (-%y));
        const x2CellPosition: i32 = (((viewX +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getX", .{  })) orelse return Inheritance.none(JReturn_3))) +% (-%x)) +% (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).getWidth()) orelse return Inheritance.none(JReturn_3)));
        const y2CellPosition: i32 = (((viewY +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getY", .{  })) orelse return Inheritance.none(JReturn_3))) +% (-%y)) +% (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).getHeight()) orelse return Inheritance.none(JReturn_3)));
        return Inheritance.upcast(?*BasicArrayList, (JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return Inheritance.none(JReturn_3)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList));
    }
    

    // throws Exception
    pub fn getLeftPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const JReturn_4 = ?*GeographicMapCellPosition;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, (Inheritance.jx(Inheritance.cast(?*GDCustomGameLayer, layer)) orelse return Inheritance.none(JReturn_4)));
        const frame: i32 = (Inheritance.jx(Inheritance.call(((Inheritance.jx((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.getIndexedAnimationInterface()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getFrame", .{  })) orelse return Inheritance.none(JReturn_4));
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, JavaRc.rd((Inheritance.at((Inheritance.at(JavaRc.rd((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.rectangleArrayOfArrays), Inheritance.fieldPointer(((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "animation").*) orelse return Inheritance.none(JReturn_4)).*, frame) orelse return Inheritance.none(JReturn_4)).*));
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getPoint()) orelse return Inheritance.none(JReturn_4)));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, (Inheritance.jx(Inheritance.call((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getViewPosition", .{  })) orelse return Inheritance.none(JReturn_4)));
        const viewX: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getX", .{  })) orelse return Inheritance.none(JReturn_4));
        const viewY: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getY", .{  })) orelse return Inheritance.none(JReturn_4));
        const xCellPosition: i32 = (viewX +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getX", .{  })) orelse return Inheritance.none(JReturn_4)));
        const yCellPosition: i32 = ((viewY +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getY", .{  })) orelse return Inheritance.none(JReturn_4))) +% (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getHeight()) orelse return Inheritance.none(JReturn_4)));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call((JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return Inheritance.none(JReturn_4)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getRightPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const JReturn_5 = ?*GeographicMapCellPosition;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, (Inheritance.jx(Inheritance.cast(?*GDCustomGameLayer, layer)) orelse return Inheritance.none(JReturn_5)));
        const frame: i32 = (Inheritance.jx(Inheritance.call(((Inheritance.jx((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).base.getIndexedAnimationInterface()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getFrame", .{  })) orelse return Inheritance.none(JReturn_5));
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, JavaRc.rd((Inheritance.at((Inheritance.at(JavaRc.rd((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).base.rectangleArrayOfArrays), Inheritance.fieldPointer(((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).base.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "animation").*) orelse return Inheritance.none(JReturn_5)).*, frame) orelse return Inheritance.none(JReturn_5)).*));
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).getPoint()) orelse return Inheritance.none(JReturn_5)));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, (Inheritance.jx(Inheritance.call((customGameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getViewPosition", .{  })) orelse return Inheritance.none(JReturn_5)));
        const viewX: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getX", .{  })) orelse return Inheritance.none(JReturn_5));
        const viewY: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getY", .{  })) orelse return Inheritance.none(JReturn_5));
        const xCellPosition: i32 = ((viewX +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getX", .{  })) orelse return Inheritance.none(JReturn_5))) +% (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).getWidth()) orelse return Inheritance.none(JReturn_5)));
        const yCellPosition: i32 = ((viewY +% (Inheritance.jx(Inheritance.call((maskPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getY", .{  })) orelse return Inheritance.none(JReturn_5))) +% (Inheritance.jx((maskRectangle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).getHeight()) orelse return Inheritance.none(JReturn_5)));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call((JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return Inheritance.none(JReturn_5)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        const JReturn_6 = ?*GeographicMapCellPosition;
        const geographicMapCellPositionList: ?*BasicArrayList = JavaRc.rd(self.unsafeGeographicMapCellPositionList);
        _ = (Inheritance.jx(self.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)) orelse return Inheritance.none(JReturn_6));
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(self.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)) orelse return Inheritance.none(JReturn_6)));
        if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N70216: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_6); break :jclinit_N70216 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd((jclinit_N70247: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_6); break :jclinit_N70247 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))));
        } else {
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, geographicMapCellPosition);
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPositionList: ?*BasicArrayList, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = velocityProperties;
        _ = layer;
        const JReturn_7 = ?*GeographicMapCellPosition;
        _ = (Inheritance.jx((JavaRc.rd(self.unsafePossibleGeographicMapCellPositionList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).clear()) orelse return Inheritance.none(JReturn_7));
        if (((Inheritance.jx((geographicMapCellPositionList orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).size()) orelse return Inheritance.none(JReturn_7)) > @as(i32, 0))) {
            const size: i32 = (Inheritance.jx((geographicMapCellPositionList orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).size()) orelse return Inheritance.none(JReturn_7));
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N70632 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70632);
                const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.cast(?*GeographicMapCellPosition, (Inheritance.jx((geographicMapCellPositionList orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).get(index)) orelse return Inheritance.none(JReturn_7)))) orelse return Inheritance.none(JReturn_7)));
                const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return Inheritance.none(JReturn_7)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getAllBinaryTiledLayer", .{  })) orelse return Inheritance.none(JReturn_7)));
                if ((((((Inheritance.jx((possibleStepGeographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).base.getColumn()) orelse return Inheritance.none(JReturn_7)) > @as(i32, 0)) and ((Inheritance.jx((possibleStepGeographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).base.getRow()) orelse return Inheritance.none(JReturn_7)) > @as(i32, 0))) and ((Inheritance.jx((possibleStepGeographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).base.getColumn()) orelse return Inheritance.none(JReturn_7)) < (Inheritance.jx(Inheritance.call((tiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getColumns", .{  })) orelse return Inheritance.none(JReturn_7)))) and ((Inheritance.jx((possibleStepGeographicMapCellPosition orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).base.getRow()) orelse return Inheritance.none(JReturn_7)) < (Inheritance.jx(Inheritance.call((tiledLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "getRows", .{  })) orelse return Inheritance.none(JReturn_7))))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.geographicMapBehavior) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)) orelse return Inheritance.none(JReturn_7));
                    const hasSolidBlock: bool = (Inheritance.jx(self.base.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)) orelse return Inheritance.none(JReturn_7));
                    const hasOffMap: bool = (Inheritance.jx(self.base.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)) orelse return Inheritance.none(JReturn_7));
                    if ((hasSolidBlock or hasOffMap)) {
                        return JavaRc.hold(jrcl_N70632 - 1, Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd((jclinit_N71340: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_7); break :jclinit_N71340 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))));
                    } else {
                        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.unsafePossibleGeographicMapCellPositionList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "add", .{ possibleStepGeographicMapCellPosition })) orelse return Inheritance.none(JReturn_7));
                    }
                }
                }
            }
            if (((Inheritance.jx((JavaRc.rd(self.unsafePossibleGeographicMapCellPositionList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).size()) orelse return Inheritance.none(JReturn_7)) > @as(i32, 0))) {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(Inheritance.cast(?*GeographicMapCellPosition, (Inheritance.jx((JavaRc.rd(self.unsafePossibleGeographicMapCellPositionList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).get(0)) orelse return Inheritance.none(JReturn_7)))) orelse return Inheritance.none(JReturn_7))));
            }
        } else {
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, JavaRc.rd((jclinit_N71586: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_7); break :jclinit_N71586 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))));
    }
    

    // throws Exception
    pub fn moveAndLand(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) void {
        _ = velocityProperties;
        _ = &self;
        if (!Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N71817: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N71817 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, ((Inheritance.jx(Inheritance.cast(?*TopViewCharacterInterface, layer)) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((topViewCharacterInterface orelse { Inheritance.raiseNull(); return; }), "terrainMove", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, x, y })) orelse return);
        } else {
        }
    }
    

    // throws Exception
    pub fn move(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) bool {
        const JReturn_10 = bool;
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)) orelse return Inheritance.none(JReturn_10)));
        _ = (Inheritance.jx(self.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)) orelse return Inheritance.none(JReturn_10));
        if (Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N72453: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return Inheritance.none(JReturn_10); break :jclinit_N72453 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            return false;
        } else {
            return true;
        }
    }
    

    // throws Exception
    pub fn left(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(self.getLeftPosition(geographicMapInterfaceArray, layer)) orelse return));
        if (!Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N72807: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N72807 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(jcall_N72852: { const jcall_N72852_jo = (Inheritance.jx((JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).getGeographicMapCellPositionFactory()) orelse return); const jcall_N72852_ja = .{ (Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return; }).base.getColumn()) orelse return), ((Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return; }).base.getRow()) orelse return) -% @as(i32, 1)) }; break :jcall_N72852 (jcall_N72852_jo orelse { Inheritance.raiseNull(); return; }).getAt(jcall_N72852_ja[0], jcall_N72852_ja[1]); }) orelse return));
            _ = (Inheritance.jx((JavaRc.rd(self.geographicMapBehavior) orelse { Inheritance.raiseNull(); return; }).getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)) orelse return);
            const hasSolidBlock: bool = (Inheritance.jx(self.base.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)) orelse return);
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, ((Inheritance.jx(Inheritance.cast(?*TopViewCharacterInterface, layer)) orelse return)));
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    _ = (Inheritance.jx(Inheritance.call((topViewCharacterInterface orelse { Inheritance.raiseNull(); return; }), "leftp", .{  })) orelse return);
                } else {
                    _ = (Inheritance.jx(((Inheritance.jx((velocityProperties orelse { Inheritance.raiseNull(); return; }).base.getVelocityXBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).setint(0)) orelse return);
                }
            } else {
                _ = (Inheritance.jx(Inheritance.call((topViewCharacterInterface orelse { Inheritance.raiseNull(); return; }), "leftp", .{  })) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn right(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(self.getRightPosition(geographicMapInterfaceArray, layer)) orelse return));
        if (!Object.same(geographicMapCellPosition, JavaRc.rd((jclinit_N73633: { if (Inheritance.initialize(SimpleGeographicMapCellPositionFactory)) return; break :jclinit_N73633 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (Inheritance.jx(jcall_N73678: { const jcall_N73678_jo = (Inheritance.jx((JavaRc.rd((Inheritance.at(geographicMapInterfaceArray, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).getGeographicMapCellPositionFactory()) orelse return); const jcall_N73678_ja = .{ (Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return; }).base.getColumn()) orelse return), ((Inheritance.jx((geographicMapCellPosition orelse { Inheritance.raiseNull(); return; }).base.getRow()) orelse return) -% @as(i32, 1)) }; break :jcall_N73678 (jcall_N73678_jo orelse { Inheritance.raiseNull(); return; }).getAt(jcall_N73678_ja[0], jcall_N73678_ja[1]); }) orelse return));
            _ = (Inheritance.jx((JavaRc.rd(self.geographicMapBehavior) orelse { Inheritance.raiseNull(); return; }).getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)) orelse return);
            const hasSolidBlock: bool = (Inheritance.jx(self.base.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)) orelse return);
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, ((Inheritance.jx(Inheritance.cast(?*TopViewCharacterInterface, layer)) orelse return)));
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    _ = (Inheritance.jx(Inheritance.call((topViewCharacterInterface orelse { Inheritance.raiseNull(); return; }), "rightp", .{  })) orelse return);
                } else {
                    _ = (Inheritance.jx(((Inheritance.jx((velocityProperties orelse { Inheritance.raiseNull(); return; }).base.getVelocityXBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).setint(0)) orelse return);
                }
            } else {
                _ = (Inheritance.jx(Inheritance.call((topViewCharacterInterface orelse { Inheritance.raiseNull(); return; }), "rightp", .{  })) orelse return);
            }
        }
    }
};

