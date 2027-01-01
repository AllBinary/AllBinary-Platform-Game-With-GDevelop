// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstanceSelection = @import("org/allbinary/game/canvas/GDInstanceSelection.zig").GDInstanceSelection;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// LinkTools searches expand from the targets through the caller's eligible objects. 
pub const GDLinkedGrid = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDLinkedGrid";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub const DISTANCE: ?*String = String.literal("__linkTools.weightSum");
    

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
    }
    

    pub fn enqueue(open: ?*ArrayList, node: ?*Node) void {
        var left: i32 = 0;
        var right: i32 = (Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return);
        while ((left < right)) {
            const jrcl_N66127 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66127);
            const middle: i32 = @divTrunc(((left +% right)), @as(i32, 2));
            const current: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, (Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return; }), "get", .{ middle })) orelse return)));
            if ((((current orelse { Inheritance.raiseNull(); return; }).cost < (node orelse { Inheritance.raiseNull(); return; }).cost) or ((((current orelse { Inheritance.raiseNull(); return; }).cost == (node orelse { Inheritance.raiseNull(); return; }).cost) and ((current orelse { Inheritance.raiseNull(); return; }).depth < (node orelse { Inheritance.raiseNull(); return; }).depth))))) {
                right = middle;
            } else {
                left = (middle +% @as(i32, 1));
            }
        }
        _ = Inheritance.call((open orelse { Inheritance.raiseNull(); return; }), "add", .{ left, node });
    }
    

    // throws Exception
    pub fn pathAction(data: ?*GDInstruction, operation: ?*String) bool {
        const JReturn_14 = bool;
        _ = (Inheritance.jx(jcall_N71682: { const jcall_N71682_jo = data; const jcall_N71682_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).p(0)) orelse return Inheritance.none(JReturn_14)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selection) }; break :jcall_N71682 (jcall_N71682_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.collect(jcall_N71682_ja[0], jcall_N71682_ja[1]); }) orelse return Inheritance.none(JReturn_14));
        const terrain: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_14));
        const destinations: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_14));
        if ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("MoveTo") })) orelse return Inheritance.none(JReturn_14))) {
            _ = (Inheritance.jx(jcall_N71941: { const jcall_N71941_jo = data; const jcall_N71941_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).p(2)) orelse return Inheritance.none(JReturn_14)), terrain }; break :jcall_N71941 (jcall_N71941_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.collect(jcall_N71941_ja[0], jcall_N71941_ja[1]); }) orelse return Inheritance.none(JReturn_14));
            _ = (Inheritance.jx(jcall_N72019: { const jcall_N72019_jo = data; const jcall_N72019_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).p(3)) orelse return Inheritance.none(JReturn_14)), destinations }; break :jcall_N72019 (jcall_N72019_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.collect(jcall_N72019_ja[0], jcall_N72019_ja[1]); }) orelse return Inheritance.none(JReturn_14));
        }
        var result: bool = false;
        {
            (data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selected = 0;
            while (((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selected < (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "size", .{  })) orelse return Inheritance.none(JReturn_14)))) : ((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selected +%= 1) {
            const jrcl_N72128 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72128);
            const actor: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "get", .{ (data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.selected })) orelse return Inheritance.none(JReturn_14))));
            if ((Inheritance.jx((actor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).isDestroyed()) orelse return Inheritance.none(JReturn_14))) {
                continue;
            }
            if ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("MoveTo") })) orelse return Inheritance.none(JReturn_14))) {
                const motion: ?*Motion = (Inheritance.jx(Motion.create()) orelse return Inheritance.none(JReturn_14));
                if ((Inheritance.jx(jcall_N72367: { const jcall_N72367_jo = motion; const jcall_N72367_ja = .{ data, actor, terrain, destinations, (Inheritance.jx(jcall_N72434: { const jcall_N72434_jo = data; const jcall_N72434_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).p(4)) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N72434 (jcall_N72434_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.text(jcall_N72434_ja[0]); }) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N72367 (jcall_N72367_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).route(jcall_N72367_ja[0], jcall_N72367_ja[1], jcall_N72367_ja[2], jcall_N72367_ja[3], jcall_N72367_ja[4]); }) orelse return Inheritance.none(JReturn_14))) {
                    _ = Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "linkMotion").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "put", .{ actor, motion })) orelse return Inheritance.none(JReturn_14)));
                    result = true;
                } else {
                    _ = Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "linkMotion").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "remove", .{ actor })) orelse return Inheritance.none(JReturn_14)));
                }
                continue;
            }
            const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "linkMotion").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "get", .{ actor })) orelse return Inheritance.none(JReturn_14))));
            if (Object.isNull(motion)) {
                continue;
            }
            if ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("ForgetPath") })) orelse return Inheritance.none(JReturn_14))) {
                _ = Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).base.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "linkMotion").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "remove", .{ actor })) orelse return Inheritance.none(JReturn_14)));
                result = true;
            } else if (((((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("HasReachedNode") })) orelse return Inheritance.none(JReturn_14)) and (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).atNode) or ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("HasReachedDestination") })) orelse return Inheritance.none(JReturn_14)) and (Inheritance.jx((motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).arrived()) orelse return Inheritance.none(JReturn_14)))) or ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "equals", .{ String.literal("IsMoving") })) orelse return Inheritance.none(JReturn_14)) and (Inheritance.jx((motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).moving()) orelse return Inheritance.none(JReturn_14))))) {
                result = true;
            }
            }
        }
        return result;
    }
    

    // throws Exception
    pub fn reach(data: ?*GDInstruction, node: i32, weighted: bool) bool {
        const JReturn_16 = bool;
        const matches: ?*GDInstanceSelection = Inheritance.upcast(?*GDInstanceSelection, (Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).picks(node)) orelse return Inheritance.none(JReturn_16)));
        _ = (Inheritance.jx((matches orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).reset()) orelse return Inheritance.none(JReturn_16));
        const candidates: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx(jcall_N73614: { const jcall_N73614_jo = data; const jcall_N73614_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(1)) orelse return Inheritance.none(JReturn_16)), candidates }; break :jcall_N73614 (jcall_N73614_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.collectScene(jcall_N73614_ja[0], jcall_N73614_ja[1]); }) orelse return Inheritance.none(JReturn_16));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, candidates)) orelse return Inheritance.none(JReturn_16))) |layer| {
            const jrcl_N73689 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73689);
            _ = JavaRc.rd(layer);
            _ = (Inheritance.jx((matches orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).consider(layer)) orelse return Inheritance.none(JReturn_16));
        }
        _ = (Inheritance.jx(jcall_N73790: { const jcall_N73790_jo = data; const jcall_N73790_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(1)) orelse return Inheritance.none(JReturn_16)), candidates }; break :jcall_N73790 (jcall_N73790_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.collect(jcall_N73790_ja[0], jcall_N73790_ja[1]); }) orelse return Inheritance.none(JReturn_16));
        const available: ?*IdentityHashMap = (Inheritance.jx(IdentityHashMap.create()) orelse return Inheritance.none(JReturn_16));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, candidates)) orelse return Inheritance.none(JReturn_16))) |layer| {
            const jrcl_N73938 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73938);
            _ = JavaRc.rd(layer);
            if (!(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).isDestroyed()) orelse return Inheritance.none(JReturn_16))) {
                _ = (Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "put", .{ layer, JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) })) orelse return Inheritance.none(JReturn_16));
            }
        }
        const targets: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_16));
        _ = (Inheritance.jx(jcall_N74163: { const jcall_N74163_jo = data; const jcall_N74163_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(2)) orelse return Inheritance.none(JReturn_16)), targets }; break :jcall_N74163 (jcall_N74163_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.collect(jcall_N74163_ja[0], jcall_N74163_ja[1]); }) orelse return Inheritance.none(JReturn_16));
        if (((Inheritance.jx(Inheritance.call((targets orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16)) or (Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16)))) {
            return false;
        }
        const initial: ?*String = Inheritance.upcast(?*String, (if (weighted) (Inheritance.jx(jcall_N74351: { const jcall_N74351_jo = data; const jcall_N74351_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(3)) orelse return Inheritance.none(JReturn_16)) }; break :jcall_N74351 (jcall_N74351_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.text(jcall_N74351_ja[0]); }) orelse return Inheritance.none(JReturn_16)) else String.literal("")));
        const limit: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).n((if (weighted) @as(i32, 4) else @as(i32, 3)))) orelse return Inheritance.none(JReturn_16));
        const costClass: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(jcall_N74541: { const jcall_N74541_jo = data; const jcall_N74541_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p((if (weighted) @as(i32, 5) else @as(i32, 4)))) orelse return Inheritance.none(JReturn_16)) }; break :jcall_N74541 (jcall_N74541_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.text(jcall_N74541_ja[0]); }) orelse return Inheritance.none(JReturn_16)));
        const maxDepth: f64 = (if (weighted) (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).n(6)) orelse return Inheritance.none(JReturn_16)) else @as(f64, @floatFromInt(@as(i32, std.math.maxInt(i32)))));
        const skipFirst: bool = (weighted and (((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(7)) orelse return Inheritance.none(JReturn_16)) })) orelse return Inheritance.none(JReturn_16)) or (Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).p(7)) orelse return Inheritance.none(JReturn_16)) })) orelse return Inheritance.none(JReturn_16)))));
        const path: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("linktools_Cost."), costClass));
        const open: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_16));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, targets)) orelse return Inheritance.none(JReturn_16))) |target| {
            const jrcl_N75043 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75043);
            _ = JavaRc.rd(target);
            if ((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).isDestroyed()) orelse return Inheritance.none(JReturn_16))) {
                continue;
            }
            const start: f64 = (if ((Inheritance.jx(Inheritance.call((initial orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16))) @as(f64, @floatFromInt(@as(i32, 0))) else (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "gdObject").*), initial })) orelse return Inheritance.none(JReturn_16)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "gdObject").*), JavaRc.rd(GDLinkedGrid.DISTANCE), Inheritance.box(@as(f64, start)) })) orelse return Inheritance.none(JReturn_16));
            _ = (Inheritance.jx(GDLinkedGrid.enqueue(open, (Inheritance.jx(Node.create3(target, start, 0)) orelse return Inheritance.none(JReturn_16)))) orelse return Inheritance.none(JReturn_16));
        }
        var found: bool = false;
        while (!(Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16))) {
            const jrcl_N75474 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75474);
            const current: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, (Inheritance.jx(jcall_N75503: { const jcall_N75503_jo = open; const jcall_N75503_ja = .{ ((Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "size", .{  })) orelse return Inheritance.none(JReturn_16)) -% @as(i32, 1)) }; break :jcall_N75503 Inheritance.call((jcall_N75503_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "remove", jcall_N75503_ja); }) orelse return Inheritance.none(JReturn_16))));
            if ((@as(f64, @floatFromInt((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).depth)) >= maxDepth)) {
                continue;
            }
            const links: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, JavaRc.rd(Inheritance.fieldPointer(((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "linkedGDGameLayerList").*));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx((links orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).size()) orelse return Inheritance.none(JReturn_16)))) : (i +%= 1) {
                const jrcl_N75702 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75702);
                const next: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((links orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).get(i)) orelse return Inheritance.none(JReturn_16)))) orelse return Inheritance.none(JReturn_16)));
                if (!(Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "containsKey", .{ next })) orelse return Inheritance.none(JReturn_16))) {
                    continue;
                }
                if ((!(Inheritance.jx(Inheritance.call((costClass orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "gdObject").*), path })) orelse return Inheritance.none(JReturn_16)))) {
                    continue;
                }
                const terrain: f64 = (if ((Inheritance.jx(Inheritance.call((costClass orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16))) @as(f64, @floatFromInt(@as(i32, 1))) else (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "gdObject").*), path })) orelse return Inheritance.none(JReturn_16)));
                const cost: f64 = (if (((terrain == @as(f64, @floatFromInt(@as(i32, 0)))) or weighted)) terrain else @as(f64, @floatFromInt(@as(i32, 1))));
                if ((((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).cost + cost) > limit)) {
                    continue;
                }
                const sum: f64 = (if ((skipFirst and ((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).depth == @as(i32, 0)))) (current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).cost else ((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).cost + cost));
                _ = (Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "remove", .{ next })) orelse return Inheritance.none(JReturn_16));
                _ = (Inheritance.jx((matches orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).include(next)) orelse return Inheritance.none(JReturn_16));
                found = true;
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((next orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "gdObject").*), JavaRc.rd(GDLinkedGrid.DISTANCE), Inheritance.box(@as(f64, sum)) })) orelse return Inheritance.none(JReturn_16));
                _ = (Inheritance.jx(GDLinkedGrid.enqueue(open, (Inheritance.jx(Node.create3(next, sum, ((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).depth +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_16)))) orelse return Inheritance.none(JReturn_16));
                }
            }
        }
        return found;
    }
    

    // throws Exception
    pub fn snap(data: ?*GDInstruction) bool {
        const JReturn_22 = bool;
        const width: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(2)) orelse return Inheritance.none(JReturn_22));
        const height: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(3)) orelse return Inheritance.none(JReturn_22));
        if (!(((width > @as(f64, @floatFromInt(@as(i32, 0)))) and (height > @as(f64, @floatFromInt(@as(i32, 0))))))) {
            return false;
        }
        const offsetX: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(4)) orelse return Inheritance.none(JReturn_22));
        const offsetY: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(5)) orelse return Inheritance.none(JReturn_22));
        _ = (Inheritance.jx(jcall_N77354: { const jcall_N77354_jo = data; const jcall_N77354_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).p(1)) orelse return Inheritance.none(JReturn_22)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).base.selection) }; break :jcall_N77354 (jcall_N77354_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).base.collect(jcall_N77354_ja[0], jcall_N77354_ja[1]); }) orelse return Inheritance.none(JReturn_22));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).base.selection))) orelse return Inheritance.none(JReturn_22))) |layer| {
            const jrcl_N77441 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77441);
            _ = JavaRc.rd(layer);
            if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).isDestroyed()) orelse return Inheritance.none(JReturn_22))) {
                continue;
            }
            const x: f64 = (((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).X()) orelse return Inheritance.none(JReturn_22)))) - offsetX)) / width);
            const y: f64 = (((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).Y()) orelse return Inheritance.none(JReturn_22)))) - offsetY)) / height);
            var col: i64 = Inheritance.rounded(i64, (@as(f64, @floatFromInt(@as(i32, 2))) * x));
            var row: i64 = Inheritance.rounded(i64, (@as(f64, @floatFromInt(@as(i32, 2))) * y));
            if ((@rem(((col +% row)), @as(i64, 2)) != @as(i64, 0))) {
                const dx: f64 = (x - (@as(f64, @floatFromInt(col)) * @as(f64, 0.5)));
                const dy: f64 = (y - (@as(f64, @floatFromInt(row)) * @as(f64, 0.5)));
                if ((Inheritance.abs(dx) > Inheritance.abs(dy))) {
                    col = (col +% @as(i64, (if ((dx > @as(f64, @floatFromInt(@as(i32, 0))))) @as(i32, 1) else -1)));
                } else {
                    row = (row +% @as(i64, (if ((dy > @as(f64, @floatFromInt(@as(i32, 0))))) @as(i32, 1) else -1)));
                }
            }
            _ = (Inheritance.jx(jcall_N78310: { const jcall_N78310_jo = layer; const jcall_N78310_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (offsetX + ((@as(f64, @floatFromInt(col)) * @as(f64, 0.5)) * width)))), Inheritance.number(i32, Inheritance.rounded(i64, (offsetY + ((@as(f64, @floatFromInt(row)) * @as(f64, 0.5)) * height)))), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_22)) }; break :jcall_N78310 (jcall_N78310_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).setPosition(jcall_N78310_ja[0], jcall_N78310_ja[1], jcall_N78310_ja[2]); }) orelse return Inheritance.none(JReturn_22));
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).updateGDObject(0)) orelse return Inheritance.none(JReturn_22));
        }
        return true;
    }
    

    // throws Exception
    pub fn linkIsometric(data: ?*GDInstruction) bool {
        const JReturn_24 = bool;
        const width: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).n(3)) orelse return Inheritance.none(JReturn_24));
        const height: f64 = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).n(4)) orelse return Inheritance.none(JReturn_24));
        if (!(((width > @as(f64, @floatFromInt(@as(i32, 0)))) and (height > @as(f64, @floatFromInt(@as(i32, 0))))))) {
            return false;
        }
        const diagonal: bool = ((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).p(5)) orelse return Inheritance.none(JReturn_24)) })) orelse return Inheritance.none(JReturn_24)) or (Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).p(5)) orelse return Inheritance.none(JReturn_24)) })) orelse return Inheritance.none(JReturn_24)));
        const neighbors: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_24));
        _ = (Inheritance.jx(jcall_N79162: { const jcall_N79162_jo = data; const jcall_N79162_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).p(1)) orelse return Inheritance.none(JReturn_24)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).base.selection) }; break :jcall_N79162 (jcall_N79162_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).base.collect(jcall_N79162_ja[0], jcall_N79162_ja[1]); }) orelse return Inheritance.none(JReturn_24));
        _ = (Inheritance.jx(jcall_N79252: { const jcall_N79252_jo = data; const jcall_N79252_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).p(2)) orelse return Inheritance.none(JReturn_24)), neighbors }; break :jcall_N79252 (jcall_N79252_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).base.collect(jcall_N79252_ja[0], jcall_N79252_ja[1]); }) orelse return Inheritance.none(JReturn_24));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).base.selection))) orelse return Inheritance.none(JReturn_24))) |source| {
            const jrcl_N79327 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79327);
            _ = JavaRc.rd(source);
            if ((Inheritance.jx((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).isDestroyed()) orelse return Inheritance.none(JReturn_24))) {
                continue;
            }
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, neighbors)) orelse return Inheritance.none(JReturn_24))) |neighbor| {
                const jrcl_N79378 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79378);
                _ = JavaRc.rd(neighbor);
                if ((Object.same(source, neighbor) or (Inheritance.jx((neighbor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).isDestroyed()) orelse return Inheritance.none(JReturn_24)))) {
                    continue;
                }
                const x: f64 = @as(f64, @floatFromInt(Inheritance.abs(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).X()) orelse return Inheritance.none(JReturn_24)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((neighbor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).X()) orelse return Inheritance.none(JReturn_24))))));
                const y: f64 = @as(f64, @floatFromInt(Inheritance.abs(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).Y()) orelse return Inheritance.none(JReturn_24)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((neighbor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).Y()) orelse return Inheritance.none(JReturn_24))))));
                if (((Inheritance.jx(GDLinkedGrid.inCell((x - (width * @as(f64, 0.5))), (y - (height * @as(f64, 0.5))), width, height)) orelse return Inheritance.none(JReturn_24)) or ((diagonal and (((Inheritance.jx(GDLinkedGrid.inCell((x - width), y, width, height)) orelse return Inheritance.none(JReturn_24)) or (Inheritance.jx(GDLinkedGrid.inCell(x, (y - height), width, height)) orelse return Inheritance.none(JReturn_24)))))))) {
                    _ = (Inheritance.jx(GDInstruction.link(source, neighbor)) orelse return Inheritance.none(JReturn_24));
                }
            }
        }
        return true;
    }
    

    pub fn inCell(x: f64, y: f64, width: f64, height: f64) bool {
        return (((Inheritance.abs(x) / width) + (Inheritance.abs(y) / height)) < @as(f64, 0.5));
    }
    pub const Node = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Node";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layer: ?*GDGameLayer = null,
        cost: f64 = 0.0,
        depth: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create3(layer: ?*GDGameLayer, cost: f64, depth: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(layer, cost, depth);
            return this;
        }

        pub fn jinit3(this: *Self1, layer: ?*GDGameLayer, cost: f64, depth: i32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.layer, layer);
            this.cost = cost;
            this.depth = depth;
        }
    };
    pub const Motion = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Motion";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        path: ?*ArrayList = null,
        next: i32 = 0,
        x: f64 = 0.0,
        y: f64 = 0.0,
        speed: f64 = 0.0,
        atNode: bool = false,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.path, (Inheritance.jx(ArrayList.create()) orelse return));
            
            
            
            
            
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
        this.initFields();
    }
        

        pub fn moving(self: *Self1) bool {
            const JReturn_5 = bool;
            return (self.next < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.path) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "size", .{  })) orelse return Inheritance.none(JReturn_5)));
        }
        

        pub fn arrived(self: *Self1) bool {
            const JReturn_6 = bool;
            return (self.atNode and !(Inheritance.jx(Inheritance.call(self, "moving", .{  })) orelse return Inheritance.none(JReturn_6)));
        }
        

        // throws Exception
        pub fn route(self: *Self1, data: ?*GDInstruction, actor: ?*GDGameLayer, terrain: ?*ArrayList, destinations: ?*ArrayList, costClass: ?*String) bool {
            const JReturn_7 = bool;
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.path) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "clear", .{  })) orelse return Inheritance.none(JReturn_7));
            self.next = 0;
            self.atNode = false;
            self.speed = @as(f64, @floatFromInt(@as(i32, 0)));
            self.x = @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((actor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).X()) orelse return Inheritance.none(JReturn_7))));
            self.y = @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((actor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).Y()) orelse return Inheritance.none(JReturn_7))));
            const toward: ?*IdentityHashMap = (Inheritance.jx(IdentityHashMap.create()) orelse return Inheritance.none(JReturn_7));
            const available: ?*IdentityHashMap = (Inheritance.jx(IdentityHashMap.create()) orelse return Inheritance.none(JReturn_7));
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, terrain)) orelse return Inheritance.none(JReturn_7))) |cell| {
                const jrcl_N67473 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67473);
                _ = JavaRc.rd(cell);
                if (!(Inheritance.jx((cell orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).isDestroyed()) orelse return Inheritance.none(JReturn_7))) {
                    _ = (Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "put", .{ cell, JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) })) orelse return Inheritance.none(JReturn_7));
                }
            }
            const open: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_7));
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, destinations)) orelse return Inheritance.none(JReturn_7))) |destination| {
                const jrcl_N67695 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67695);
                _ = JavaRc.rd(destination);
                if (!(Inheritance.jx((destination orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).isDestroyed()) orelse return Inheritance.none(JReturn_7))) {
                    _ = (Inheritance.jx(jcall_N67749: { const jcall_N67749_jo = open; const jcall_N67749_ja = .{ (Inheritance.jx(Node.create3(destination, @as(f64, @floatFromInt(@as(i32, 0))), 0)) orelse return Inheritance.none(JReturn_7)) }; break :jcall_N67749 Inheritance.call((jcall_N67749_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "add", jcall_N67749_ja); }) orelse return Inheritance.none(JReturn_7));
                    _ = (Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "remove", .{ destination })) orelse return Inheritance.none(JReturn_7));
                }
            }
            const field: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("linktools_Cost."), costClass));
            while ((!(Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_7)) and !(Inheritance.jx(Inheritance.call((toward orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "containsKey", .{ actor })) orelse return Inheritance.none(JReturn_7)))) {
                const jrcl_N67967 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67967);
                const current: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, (Inheritance.jx(jcall_N67996: { const jcall_N67996_jo = open; const jcall_N67996_ja = .{ ((Inheritance.jx(Inheritance.call((open orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "size", .{  })) orelse return Inheritance.none(JReturn_7)) -% @as(i32, 1)) }; break :jcall_N67996 Inheritance.call((jcall_N67996_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "remove", jcall_N67996_ja); }) orelse return Inheritance.none(JReturn_7))));
                const linked: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, JavaRc.rd(Inheritance.fieldPointer(((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "linkedGDGameLayerList").*));
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.jx((linked orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).size()) orelse return Inheritance.none(JReturn_7)))) : (i +%= 1) {
                    const jrcl_N68141 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68141);
                    const adjacent: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((linked orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).get(i)) orelse return Inheritance.none(JReturn_7)))) orelse return Inheritance.none(JReturn_7)));
                    if (Object.same(adjacent, actor)) {
                        _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((toward orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "put", .{ actor, JavaRc.rd((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).layer) })) orelse return Inheritance.none(JReturn_7)));
                        break;
                    }
                    if (Object.isNull((Inheritance.jx(Inheritance.call((available orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "remove", .{ adjacent })) orelse return Inheritance.none(JReturn_7)))) {
                        continue;
                    }
                    if ((!(Inheritance.jx(Inheritance.call((costClass orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_7)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((adjacent orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*), field })) orelse return Inheritance.none(JReturn_7)))) {
                        continue;
                    }
                    const weight: f64 = (if ((Inheritance.jx(Inheritance.call((costClass orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_7))) @as(f64, @floatFromInt(@as(i32, 1))) else (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((adjacent orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*), field })) orelse return Inheritance.none(JReturn_7)));
                    _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((toward orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "put", .{ adjacent, JavaRc.rd((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).layer) })) orelse return Inheritance.none(JReturn_7)));
                    _ = (Inheritance.jx(GDLinkedGrid.enqueue(open, (Inheritance.jx(Node.create3(adjacent, ((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).cost + weight), ((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).depth +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_7)))) orelse return Inheritance.none(JReturn_7));
                    }
                }
            }
            var step_: ?*GDGameLayer = actor;
            while ((Inheritance.jx(Inheritance.call((toward orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "containsKey", .{ step_ })) orelse return Inheritance.none(JReturn_7))) {
                const jrcl_N69078 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69078);
                const destination: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((toward orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "get", .{ step_ })) orelse return Inheritance.none(JReturn_7))));
                if ((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((destination orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).X()) orelse return Inheritance.none(JReturn_7)) != (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((step_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).X()) orelse return Inheritance.none(JReturn_7))) or ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((destination orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).Y()) orelse return Inheritance.none(JReturn_7)) != (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((step_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).Y()) orelse return Inheritance.none(JReturn_7))))) {
                    _ = (Inheritance.jx(jcall_N69339: { const jcall_N69339_jo = JavaRc.rd(self.path); const jcall_N69339_ja = .{ Inheritance.arrayDupe(i32, &[_]i32{ (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((destination orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).X()) orelse return Inheritance.none(JReturn_7)), (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((destination orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).Y()) orelse return Inheritance.none(JReturn_7)) }) }; break :jcall_N69339 Inheritance.call((jcall_N69339_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "add", jcall_N69339_ja); }) orelse return Inheritance.none(JReturn_7));
                }
                step_ = JavaRc.hold(jrcl_N69078 - 1, destination);
            }
            return Inheritance.call(self, "moving", .{  });
        }
        

        // throws Exception
        pub fn step(self: *Self1, actor: ?*GDGameLayer, millis: i64, acceleration: f64, maximum: f64, rotate: bool, rotationSpeed: f64, offset: f64) void {
            if (!(Inheritance.jx(Inheritance.call(self, "moving", .{  })) orelse return)) {
                return;
            }
            const dt: f64 = (@as(f64, @floatFromInt(millis)) / @as(f64, 1000.0));
            self.speed = Inheritance.smaller(f64, maximum, (self.speed + (acceleration * dt)));
            const target: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.path) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.next })) orelse return));
            const dx: f64 = (@as(f64, @floatFromInt((Inheritance.at(target, 0) orelse return).*)) - self.x);
            const dy: f64 = (@as(f64, @floatFromInt((Inheritance.at(target, 1) orelse return).*)) - self.y);
            const remaining: f64 = Inheritance.callStatic(Math, "hypot", .{ dx, dy });
            const travel: f64 = (self.speed * dt);
            self.atNode = (remaining <= travel);
            if (self.atNode) {
                self.x = @as(f64, @floatFromInt((Inheritance.at(target, 0) orelse return).*));
                self.y = @as(f64, @floatFromInt((Inheritance.at(target, 1) orelse return).*));
                self.next +%= 1;
                if (!(Inheritance.jx(Inheritance.call(self, "moving", .{  })) orelse return)) {
                    self.speed = @as(f64, @floatFromInt(@as(i32, 0)));
                }
            } else {
                self.x = (self.x + ((dx * travel) / remaining));
                self.y = (self.y + ((dy * travel) / remaining));
            }
            if (rotate) {
                const heading: f64 = (std.math.radiansToDegrees(std.math.atan2(dy, dx)) + offset);
                const angle: f64 = @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((actor orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)));
                const turn: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ (heading - angle), @as(f64, @floatFromInt(@as(i32, 360))) });
                const maxTurn: f64 = (rotationSpeed * dt);
                _ = (Inheritance.jx(jcall_N71103: { const jcall_N71103_jo = JavaRc.rd(Inheritance.fieldPointer((actor orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N71103_ja = .{ Inheritance.number(i16, Inheritance.rounded(i64, (angle + Inheritance.larger(f64, (-maxTurn), Inheritance.smaller(f64, maxTurn, turn))))), actor }; break :jcall_N71103 (jcall_N71103_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N71103_ja[0], jcall_N71103_ja[1]); }) orelse return);
            }
            _ = (Inheritance.jx(jcall_N71296: { const jcall_N71296_jo = actor; const jcall_N71296_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, self.x)), Inheritance.number(i32, Inheritance.rounded(i64, self.y)), (Inheritance.jx(Inheritance.call((actor orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N71296 (jcall_N71296_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N71296_ja[0], jcall_N71296_ja[1], jcall_N71296_ja[2]); }) orelse return);
            _ = (actor orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
        }
    };
};

