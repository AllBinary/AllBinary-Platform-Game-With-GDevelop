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
const allocator = std.heap.page_allocator;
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.gravityUtil = Inheritance.upcast(?*GravityUtil, GravityUtil.getInstance());
        this.geographicMapBehavior = MultiGeographicMapBehavior.create();
        this.unsafeGeographicMapCellPositionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.unsafePossibleGeographicMapCellPositionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
    }
    

    pub fn create3(maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(maxGravityActionIndex, autoStepBlocks, offsetY);
        return this;
    }

    pub fn jinit3(this: *Self, maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) void {
        _ = &this;
        _ = offsetY;
        Inheritance.construct(&this.base, "create1", .{ maxGravityActionIndex });
        this.initFields();
        this.autoStepBlocks = autoStepBlocks;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn gravity(self: *Self, velocityProperties: ?*VelocityProperties, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        if (!Object.same(geographicMapCellPosition, (jclinit_N66542: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66542 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            if (!hasSolidBlock) {
                _ = Inheritance.call(self.gravityUtil.?, "process", .{ velocityProperties, Inheritance.fieldPointer(self.gravityUtil.?, "GAME_GRAVITY_VELOCITY").* });
                _ = Inheritance.call(velocityProperties.?, "limitXYToForwardAndReverseMaxVelocity", .{  });
                _ = Inheritance.call(self, "gravity", .{  });
            } else {
            }
        }
    }
    

    // throws Exception
    pub fn get(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellPositionList: ?*BasicArrayList, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*BasicArrayList {
        _ = &self;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, layer));
        const frame: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(maskRectangle.?, "getPoint", .{  }));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(customGameLayer.?, "getViewPosition", .{  }));
        const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
        const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
        const xCellPosition: i32 = viewX + Inheritance.call(maskPoint.?, "getX", .{  }) + -x;
        const yCellPosition: i32 = viewY + Inheritance.call(maskPoint.?, "getY", .{  }) + -y;
        const x2CellPosition: i32 = Inheritance.plus(viewX + Inheritance.call(maskPoint.?, "getX", .{  }) + -x, Inheritance.call(maskRectangle.?, "getWidth", .{  }));
        const y2CellPosition: i32 = Inheritance.plus(viewY + Inheritance.call(maskPoint.?, "getY", .{  }) + -y, Inheritance.call(maskRectangle.?, "getHeight", .{  }));
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtNoThrow", .{ xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList }));
    }
    

    // throws Exception
    pub fn getLeftPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, layer));
        const frame: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(maskRectangle.?, "getPoint", .{  }));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(customGameLayer.?, "getViewPosition", .{  }));
        const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
        const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
        const xCellPosition: i32 = viewX + Inheritance.call(maskPoint.?, "getX", .{  });
        const yCellPosition: i32 = Inheritance.plus(viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.call(maskRectangle.?, "getHeight", .{  }));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getRightPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const customGameLayer: ?*GDCustomGameLayer = Inheritance.upcast(?*GDCustomGameLayer, Inheritance.cast(?*GDCustomGameLayer, layer));
        const frame: i32 = Inheritance.call(Inheritance.call(customGameLayer.?, "getIndexedAnimationInterface", .{  }).?, "getFrame", .{  });
        const maskRectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.fieldPointer(customGameLayer.?, "rectangleArrayOfArrays").*[@intCast(Inheritance.fieldPointer(Inheritance.fieldPointer(customGameLayer.?, "gdObject").*.?, "animation").*)][@intCast(frame)]);
        const maskPoint: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(maskRectangle.?, "getPoint", .{  }));
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(customGameLayer.?, "getViewPosition", .{  }));
        const viewX: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
        const viewY: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
        const xCellPosition: i32 = Inheritance.plus(viewX + Inheritance.call(maskPoint.?, "getX", .{  }), Inheritance.call(maskRectangle.?, "getWidth", .{  }));
        const yCellPosition: i32 = Inheritance.plus(viewY + Inheritance.call(maskPoint.?, "getY", .{  }), Inheritance.call(maskRectangle.?, "getHeight", .{  }));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        const geographicMapCellPositionList: ?*BasicArrayList = self.unsafeGeographicMapCellPositionList;
        _ = Inheritance.call(self, "get", .{ geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y });
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer }));
        if (Object.same(geographicMapCellPosition, (jclinit_N69505: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69505 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N69533: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69533 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        } else {
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, geographicMapCellPosition);
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPositionList: ?*BasicArrayList, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = velocityProperties;
        _ = layer;
        _ = Inheritance.call(self.unsafePossibleGeographicMapCellPositionList.?, "clear", .{  });
        if (Inheritance.call(geographicMapCellPositionList.?, "size", .{  }) > 0) {
            const size: i32 = Inheritance.call(geographicMapCellPositionList.?, "size", .{  });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(geographicMapCellPositionList.?, "get", .{ index })));
                const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getAllBinaryTiledLayer", .{  }));
                if (Inheritance.arithmetic(.greater, Inheritance.call(possibleStepGeographicMapCellPosition.?, "getColumn", .{  }), 0) and Inheritance.arithmetic(.greater, Inheritance.call(possibleStepGeographicMapCellPosition.?, "getRow", .{  }), 0) and Inheritance.arithmetic(.less, Inheritance.call(possibleStepGeographicMapCellPosition.?, "getColumn", .{  }), Inheritance.call(tiledLayer.?, "getColumns", .{  })) and Inheritance.arithmetic(.less, Inheritance.call(possibleStepGeographicMapCellPosition.?, "getRow", .{  }), Inheritance.call(tiledLayer.?, "getRows", .{  }))) {
                    _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
                    const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
                    const hasOffMap: bool = Inheritance.call(self, "isOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
                    if (hasSolidBlock or hasOffMap) {
                        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N70409: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70409 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                    } else {
                        _ = Inheritance.call(self.unsafePossibleGeographicMapCellPositionList.?, "add", .{ possibleStepGeographicMapCellPosition });
                    }
                }
                }
            }
            if (Inheritance.call(self.unsafePossibleGeographicMapCellPositionList.?, "size", .{  }) > 0) {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(self.unsafePossibleGeographicMapCellPositionList.?, "get", .{ 0 }))));
            }
        } else {
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N70605: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70605 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
    }
    

    // throws Exception
    pub fn moveAndLand(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) void {
        _ = velocityProperties;
        _ = &self;
        if (!Object.same(geographicMapCellPosition, (jclinit_N70826: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70826 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
            _ = Inheritance.call(topViewCharacterInterface.?, "terrainMove", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, x, y });
        } else {
        }
    }
    

    // throws Exception
    pub fn move(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) bool {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y }));
        _ = Inheritance.call(self, "moveAndLand", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y });
        if (Object.same(geographicMapCellPosition, (jclinit_N71380: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71380 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return false;
        } else {
            return true;
        }
    }
    

    // throws Exception
    pub fn left(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getLeftPosition", .{ geographicMapInterfaceArray, layer }));
        if (!Object.same(geographicMapCellPosition, (jclinit_N71704: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71704 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getGeographicMapCellPositionFactory", .{  }).?, "getAt", .{ Inheritance.call(geographicMapCellPosition.?, "getColumn", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(geographicMapCellPosition.?, "getRow", .{  }), 1) }));
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    _ = Inheritance.call(topViewCharacterInterface.?, "leftp", .{  });
                } else {
                    _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "setint", .{ 0 });
                }
            } else {
                _ = Inheritance.call(topViewCharacterInterface.?, "leftp", .{  });
            }
        }
    }
    

    // throws Exception
    pub fn right(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getRightPosition", .{ geographicMapInterfaceArray, layer }));
        if (!Object.same(geographicMapCellPosition, (jclinit_N72372: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N72372 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getGeographicMapCellPositionFactory", .{  }).?, "getAt", .{ Inheritance.call(geographicMapCellPosition.?, "getColumn", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(geographicMapCellPosition.?, "getRow", .{  }), 1) }));
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    _ = Inheritance.call(topViewCharacterInterface.?, "rightp", .{  });
                } else {
                    _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "setint", .{ 0 });
                }
            } else {
                _ = Inheritance.call(topViewCharacterInterface.?, "rightp", .{  });
            }
        }
    }
};

