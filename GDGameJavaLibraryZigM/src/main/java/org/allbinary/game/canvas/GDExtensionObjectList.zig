// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Creation bindings for an object-list parameter, including when the live list is empty. 
pub const GDExtensionObjectList = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDExtensionObjectList";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    layout: i32 = 0,
    name: ?*String = null,
    objects: ?*GDObjectFactory = null,
    layers: ?*GDGameLayerFactory = null,
    width: i32 = 0,
    height: i32 = 0,
    scale: f32 = 0.0,
    instances: ?*BasicArrayList = null,
    sequence: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
        
        
        
        
    }
    

    pub fn create8(layout: i32, name: ?*String, objects: ?*GDObjectFactory, layers: ?*GDGameLayerFactory, instances: ?*BasicArrayList, width: i32, height: i32, scale: f32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit8(layout, name, objects, layers, instances, width, height, scale);
        return this;
    }

    pub fn jinit8(this: *Self, layout: i32, name: ?*String, objects: ?*GDObjectFactory, layers: ?*GDGameLayerFactory, instances: ?*BasicArrayList, width: i32, height: i32, scale: f32) void {
        _ = &this;
        this.initFields();
        this.layout = layout;
        JavaRc.store(&this.name, name);
        JavaRc.store(&this.objects, objects);
        JavaRc.store(&this.layers, layers);
        JavaRc.store(&this.instances, instances);
        this.width = width;
        this.height = height;
        this.scale = scale;
        this.sequence = (Inheritance.jx((instances orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
    }
    

    // throws Exception
    pub fn createGrid(self: *Self, state: ?*GDInstructionState, rows: i32, columns: i32, x: f64, y: f64, rowSpacing: f64, columnSpacing: f64, batch: ?*String, layer: ?*String, depth: i32) void {
        const stepX: f64 = (@as(f64, @floatFromInt(self.width)) + columnSpacing);
        const stepY: f64 = (@as(f64, @floatFromInt(self.height)) + rowSpacing);
        var creation: i32 = 0;
        {
            var row: i32 = 0;
            while ((row < rows)) : (row +%= 1) {
            const jrcl_N66787 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66787);
            {
                var column: i32 = 0;
                while ((column < columns)) : (column +%= 1) {
                const jrcl_N66796 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66796);
                const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "create_Method", .{ state, Inheritance.toInteger(i32, ((x + (@as(f64, @floatFromInt(column)) * stepX)))), Inheritance.toInteger(i32, ((y + (@as(f64, @floatFromInt(row)) * stepY)))), layer })) orelse return));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("RowID"), Inheritance.box(@as(i32, (row +% @as(i32, 1)))) })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("ColumnID"), Inheritance.box(@as(i32, (column +% @as(i32, 1)))) })) orelse return);
                _ = (Inheritance.jx(jcall_N67193: { const jcall_N67193_jo = JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*); const jcall_N67193_ja = .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("CreationID"), Inheritance.box(@as(i32, value_N67255: { creation +%= 1; break :value_N67255 creation; })) }; break :jcall_N67193 Inheritance.call((jcall_N67193_jo orelse { Inheritance.raiseNull(); return; }), "set", jcall_N67193_ja); }) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("BatchID"), batch })) orelse return);
                if ((depth != @as(i32, 0))) {
                    Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = (Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "placementDepthBase").* +% depth);
                    _ = (Inheritance.jx(jcall_N67481: { const jcall_N67481_jo = item; const jcall_N67481_ja = .{ 0, 0, (Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return)) }; break :jcall_N67481 Inheritance.call((jcall_N67481_jo orelse { Inheritance.raiseNull(); return; }), "moveDXYZ", jcall_N67481_ja); }) orelse return);
                    _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).updateDepth(item)) orelse return);
                }
                }
            }
            }
        }
    }
    

    // throws Exception
    pub fn fill(self: *Self, state: ?*GDInstructionState, target: ?*GDObject, rowSpacing: f64, columnSpacing: f64, layer: ?*String, depth: i32) void {
        const stepX: f64 = (@as(f64, @floatFromInt(self.width)) + columnSpacing);
        const stepY: f64 = (@as(f64, @floatFromInt(self.height)) + rowSpacing);
        if (((stepX <= @as(f64, @floatFromInt(@as(i32, 0)))) or (stepY <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return;
        }
        const columns: i32 = Inheritance.toInteger(i32, @floor((@as(f64, @floatFromInt(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "width").*)) / stepX)));
        const rows: i32 = Inheritance.toInteger(i32, @floor((@as(f64, @floatFromInt(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "height").*)) / stepY)));
        {
            var row: i32 = 0;
            while ((row < rows)) : (row +%= 1) {
            const jrcl_N68448 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68448);
            {
                var column: i32 = 0;
                while ((column < columns)) : (column +%= 1) {
                const jrcl_N68457 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68457);
                const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.call(self, "create_Method", .{ state, ((Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(column)) * stepX)))), ((Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(row)) * stepY)))), layer })) orelse return));
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = (Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "placementDepthBase").* +% depth);
                _ = (Inheritance.jx(jcall_N68792: { const jcall_N68792_jo = item; const jcall_N68792_ja = .{ 0, 0, (Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return)) }; break :jcall_N68792 Inheritance.call((jcall_N68792_jo orelse { Inheritance.raiseNull(); return; }), "moveDXYZ", jcall_N68792_ja); }) orelse return);
                _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).updateDepth(item)) orelse return);
                }
            }
            }
        }
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, state: ?*GDInstructionState, x: i32, y: i32, layer: ?*String) ?*GDGameLayer {
        const JReturn_8 = ?*GDGameLayer;
        return Inheritance.upcast(?*GDGameLayer, self.createSized(state, x, y, layer, self.width, self.height, JavaRc.rd((jclinit_N69359: { if (Inheritance.initialize(GDObject)) return Inheritance.none(JReturn_8); break :jclinit_N69359 Inheritance.Declaring(GDObject, "NO_SHARED_FRAME").NO_SHARED_FRAME; }))));
    }
    

    // throws Exception
    pub fn createSized(self: *Self, state: ?*GDInstructionState, x: i32, y: i32, layer: ?*String, width: i32, height: i32, frame: []?*GDWorldImage) ?*GDGameLayer {
        const JReturn_9 = ?*GDGameLayer;
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objects) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", .{ width, height, JavaRc.rd(self.name) })) orelse return Inheritance.none(JReturn_9)));
        JavaRc.store(&Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "sharedFrame").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "sharedFrame").*), frame));
        _ = (Inheritance.jx(jcall_N69663: { const jcall_N69663_jo = anyType; const jcall_N69663_ja = .{ String.literal(""), x, y, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).creationDepth(layer)) orelse return Inheritance.none(JReturn_9)) }; break :jcall_N69663 Inheritance.call((jcall_N69663_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "set", jcall_N69663_ja); }) orelse return Inheritance.none(JReturn_9));
        JavaRc.store(&Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "gdLayerName").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "gdLayerName").*), layer));
        _ = value_N69800: { const value_N69800_jo = anyType; const value_N69800_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).layerDepthOffset(layer)) orelse return Inheritance.none(JReturn_9)); Inheritance.fieldPointer((value_N69800_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "placementDepthBase").* = value_N69800_jv; break :value_N69800 {}; };
        const instance: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N69888: { const jcall_N69888_jo = JavaRc.rd(self.layers); const jcall_N69888_ja = .{ self.layout, String.plus(String.plus(JavaRc.rd(self.name), String.literal("_extension_")), value_N69966: { const value_N69966_value = self.sequence; self.sequence +%= 1; break :value_N69966 value_N69966_value; }), anyType, self.scale, self.scale, JavaRc.rd((jclinit_N70029: { if (Inheritance.initialize(GDConditionWithGroupActions)) return Inheritance.none(JReturn_9); break :jclinit_N70029 Inheritance.Declaring(GDConditionWithGroupActions, "NULL_GD_CONDITION_WITH_GROUP_ACTIONS").NULL_GD_CONDITION_WITH_GROUP_ACTIONS; })) }; break :jcall_N69888 Inheritance.call((jcall_N69888_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "create_Method", jcall_N69888_ja); }) orelse return Inheritance.none(JReturn_9)));
        _ = (Inheritance.jx(Inheritance.call((instance orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "setAllBinaryGameLayerManager", .{ JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "layerManager").*) })) orelse return Inheritance.none(JReturn_9));
        _ = (Inheritance.jx((instance orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).updateGDObject(0)) orelse return Inheritance.none(JReturn_9));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.instances) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "add", .{ instance })) orelse return Inheritance.none(JReturn_9));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "layerManager").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "insert", .{ instance })) orelse return Inheritance.none(JReturn_9));
        return Inheritance.upcast(?*GDGameLayer, instance);
    }
};

