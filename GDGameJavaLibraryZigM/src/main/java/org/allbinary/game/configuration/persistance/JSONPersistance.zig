//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.configuration.persistance

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayInputStream = @import("java/io/ByteArrayInputStream.zig").ByteArrayInputStream;
const ByteArrayOutputStream = @import("java/io/ByteArrayOutputStream.zig").ByteArrayOutputStream;
const DataInputStream = @import("java/io/DataInputStream.zig").DataInputStream;
const DataOutputStream = @import("java/io/DataOutputStream.zig").DataOutputStream;
// const RecordEnumeration = @import("javax/microedition/rms/RecordEnumeration.zig").RecordEnumeration;
// const RecordStore = @import("javax/microedition/rms/RecordStore.zig").RecordStore;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const JSONPersistance = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.persistance.JSONPersistance";
    base: BasicPersitance = undefined,
    tsUtil: ?*TsUtil = null,
    pub const JSON_: ?*String = String.literal("JSON ");

    fn initFields(this: *Self) void {
        JavaRc.store(&this.tsUtil, Inheritance.upcast(?*TsUtil, (Inheritance.jx(TsUtil.getInstance()) orelse return)));
    }
    

    pub fn create1(recordId: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(recordId);
        return this;
    }

    pub fn jinit1(this: *Self, recordId: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ recordId }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn getRecordId(self: *Self, client: ?*AbeClientInformationInterface) ?*String {
        const JReturn_2 = ?*String;
        return Inheritance.upcast(?*String, JSONPersistance.recordName((Inheritance.jx(Inheritance.callSuper(&self.base, "getRecordId", .{ client })) orelse return Inheritance.none(JReturn_2))));
    }
    

    pub fn recordName(fullName: ?*String) ?*String {
        const JReturn_3 = ?*String;
        if (((Inheritance.jx(Inheritance.call((fullName orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "length", .{  })) orelse return Inheritance.none(JReturn_3)) <= @as(i32, 32))) {
            return Inheritance.upcast(?*String, fullName);
        }
        const suffix: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.fromBytes(std.fmt.allocPrint(allocator, "{x}", .{@as(u32, @bitCast(@as(i32, (Inheritance.jx(Inheritance.call((fullName orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "hashCode", .{  })) orelse return Inheritance.none(JReturn_3)))))}) catch unreachable)) orelse return Inheritance.none(JReturn_3)));
        return Inheritance.upcast(?*String, String.plus(String.plus((Inheritance.jx(fullName.?.substring2(0, (@as(i32, 31) -% (Inheritance.jx(Inheritance.call((suffix orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "length", .{  })) orelse return Inheritance.none(JReturn_3))))) orelse return Inheritance.none(JReturn_3)), String.literal("_")), suffix));
    }
    

    // throws Exception
    pub fn loadAll(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        _ = self.loadAll2(abeClientInformation, 1);
    }
    

    // throws Exception
    pub fn loadAll2(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, size: i32) void {
        const recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, (Inheritance.jx(RecordStore.openRecordStore((Inheritance.jx(self.getRecordId(abeClientInformation)) orelse return), true)) orelse return));
        const recordEnum: ?*RecordEnumeration = Inheritance.upcast(?*RecordEnumeration, (Inheritance.jx(Inheritance.call((recordStore orelse { Inheritance.raiseNull(); return; }), "enumerateRecords", .{ JavaRc.rd((jclinit_N66760: { if (Inheritance.initialize(NullRecordFilter)) return; break :jclinit_N66760 Inheritance.Declaring(NullRecordFilter, "NULL_RECORD_FILTER").NULL_RECORD_FILTER; })), JavaRc.rd((jclinit_N66779: { if (Inheritance.initialize(NullRecordComparator)) return; break :jclinit_N66779 Inheritance.Declaring(NullRecordComparator, "NULL_RECORD_COMPARATOR").NULL_RECORD_COMPARATOR; })), true })) orelse return));
        _ = (Inheritance.jx(jcall_N66825: { const jcall_N66825_jo = JavaRc.rd(self.base.logUtil); const jcall_N66825_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(jcall_N66867: { const jcall_N66867_jo = (Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return).append(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "NUMBER_OF_RECORDS").*))) orelse return); const jcall_N66867_ja = .{ (Inheritance.jx(Inheritance.call((recordEnum orelse { Inheritance.raiseNull(); return; }), "numRecords", .{  })) orelse return) }; break :jcall_N66867 (jcall_N66867_jo orelse { Inheritance.raiseNull(); return; }).appendint(jcall_N66867_ja[0]); }) orelse return)))) orelse return), self, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "LOAD_ALL").*) }; break :jcall_N66825 Inheritance.call((jcall_N66825_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N66825_ja); }) orelse return);
        const smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, (Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return));
        const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return);
        var byteArrayInputStream: ?*ByteArrayInputStream = null;
        var inputStream: ?*DataInputStream = null;
        var value: ?*String = null;
        var id: i32 = 0;
        while ((Inheritance.jx(Inheritance.call((recordEnum orelse { Inheritance.raiseNull(); return; }), "hasNextElement", .{  })) orelse return)) {
            const jrcl_N67230 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67230);
            id = (Inheritance.jx(Inheritance.call((recordEnum orelse { Inheritance.raiseNull(); return; }), "nextRecordId", .{  })) orelse return);
            _ = (Inheritance.jx(jcall_N67286: { const jcall_N67286_jo = stringBuffer; const jcall_N67286_ja = .{ 0, (Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return; }).length()) orelse return) }; break :jcall_N67286 (jcall_N67286_jo orelse { Inheritance.raiseNull(); return; }).delete(jcall_N67286_ja[0], jcall_N67286_ja[1]); }) orelse return);
            _ = (Inheritance.jx(jcall_N67351: { const jcall_N67351_jo = JavaRc.rd(self.base.logUtil); const jcall_N67351_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx((stringBuffer orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(JSONPersistance.JSON_))) orelse return) orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "LOADING_ID").*))) orelse return) orelse { Inheritance.raiseNull(); return; }).appendint(id)) orelse return)))) orelse return), self, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "LOAD_ALL").*) }; break :jcall_N67351 Inheritance.call((jcall_N67351_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N67351_ja); }) orelse return);
            byteArrayInputStream = JavaRc.hold(jrcl_N67230 - 1, (Inheritance.jx(Inheritance.callStatic(ByteArrayInputStream, "create1", .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.tsUtil) orelse { Inheritance.raiseNull(); return; }), "getRecord", .{ recordStore, id })) orelse return) })) orelse return));
            inputStream = JavaRc.hold(jrcl_N67230 - 1, (Inheritance.jx(Inheritance.callStatic(DataInputStream, "create1", .{ byteArrayInputStream })) orelse return));
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N67690 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67690);
                value = JavaRc.hold(jrcl_N67230 - 1, Inheritance.upcast(@TypeOf(value), (Inheritance.jx(Inheritance.call((inputStream orelse { Inheritance.raiseNull(); return; }), "readUTF", .{  })) orelse return)));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ value, self, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "LOAD_ALL").*) })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "valueList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ value })) orelse return);
                }
            }
            _ = (Inheritance.jx(jcall_N67947: { const jcall_N67947_jo = JavaRc.rd(Inheritance.fieldPointer(self, "idList").*); const jcall_N67947_ja = .{ (Inheritance.jx((smallIntegerSingletonFactory orelse { Inheritance.raiseNull(); return; }).getAt(id)) orelse return) }; break :jcall_N67947 Inheritance.call((jcall_N67947_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67947_ja); }) orelse return);
        }
        _ = Inheritance.call((recordStore orelse { Inheritance.raiseNull(); return; }), "closeRecordStore", .{  });
    }
    

    // throws Exception
    pub fn save(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, stringAsJSON: ?*String) void {
        _ = (Inheritance.jx(jcall_N68154: { const jcall_N68154_jo = JavaRc.rd(self.base.logUtil); const jcall_N68154_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return).append(JavaRc.rd(JSONPersistance.JSON_))) orelse return) orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "persistanceStrings").* orelse { Inheritance.raiseNull(); return; }), "SAVING").*))) orelse return) orelse { Inheritance.raiseNull(); return; }).append(stringAsJSON)) orelse return)))) orelse return), self, JavaRc.rd(Inheritance.fieldPointer((self.base.commonStrings orelse { Inheritance.raiseNull(); return; }), "SAVE").*) }; break :jcall_N68154 Inheritance.call((jcall_N68154_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N68154_ja); }) orelse return);
        const recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, (Inheritance.jx(RecordStore.openRecordStore((Inheritance.jx(self.getRecordId(abeClientInformation)) orelse return), true)) orelse return));
        const byteArrayOutputStream: ?*ByteArrayOutputStream = (Inheritance.jx(ByteArrayOutputStream.create()) orelse return);
        const outputStream: ?*DataOutputStream = (Inheritance.jx(Inheritance.callStatic(DataOutputStream, "create1", .{ byteArrayOutputStream })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((outputStream orelse { Inheritance.raiseNull(); return; }), "writeUTF", .{ Inheritance.cast(?*String, stringAsJSON) })) orelse return);
        const savedGameBytes: []i8 = (Inheritance.jx(Inheritance.call((byteArrayOutputStream orelse { Inheritance.raiseNull(); return; }), "toByteArray", .{  })) orelse return);
        { // try
            {
            jtry_9: {
            const records: ?*RecordEnumeration = Inheritance.upcast(?*RecordEnumeration, (Inheritance.jx(Inheritance.call((recordStore orelse { Inheritance.raiseNull(); break :jtry_9; }), "enumerateRecords", .{ JavaRc.rd((jclinit_N68785: { if (Inheritance.initialize(NullRecordFilter)) break :jtry_9; break :jclinit_N68785 Inheritance.Declaring(NullRecordFilter, "NULL_RECORD_FILTER").NULL_RECORD_FILTER; })), JavaRc.rd((jclinit_N68804: { if (Inheritance.initialize(NullRecordComparator)) break :jtry_9; break :jclinit_N68804 Inheritance.Declaring(NullRecordComparator, "NULL_RECORD_COMPARATOR").NULL_RECORD_COMPARATOR; })), false })) orelse break :jtry_9));
            { // try
                {
                jtry_10: {
                if ((Inheritance.jx(Inheritance.call((records orelse { Inheritance.raiseNull(); break :jtry_10; }), "hasNextElement", .{  })) orelse break :jtry_10)) {
                    _ = (Inheritance.jx(jcall_N69001: { const jcall_N69001_jo = recordStore; const jcall_N69001_ja = .{ (Inheritance.jx(Inheritance.call((records orelse { Inheritance.raiseNull(); break :jtry_10; }), "nextRecordId", .{  })) orelse break :jtry_10), savedGameBytes, 0, (Inheritance.arrayLength(savedGameBytes) orelse break :jtry_10) }; break :jcall_N69001 Inheritance.call((jcall_N69001_jo orelse { Inheritance.raiseNull(); break :jtry_10; }), "setRecord", jcall_N69001_ja); }) orelse break :jtry_10);
                } else {
                    _ = (Inheritance.jx(Inheritance.call((recordStore orelse { Inheritance.raiseNull(); break :jtry_10; }), "addRecord", .{ savedGameBytes, 0, (Inheritance.arrayLength(savedGameBytes) orelse break :jtry_10) })) orelse break :jtry_10);
                }
                }
                }
                const jsaved_10 = Inheritance.takeException();
                {
                _ = (Inheritance.jx(Inheritance.call((records orelse { Inheritance.raiseNull(); break :jtry_9; }), "destroy", .{  })) orelse break :jtry_9);
                }
                Inheritance.restoreException(jsaved_10);
                if (Inheritance.thrown()) break :jtry_9;
            }
            }
            }
            const jsaved_9 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((recordStore orelse { Inheritance.raiseNull(); return; }), "closeRecordStore", .{  })) orelse return);
            }
            Inheritance.restoreException(jsaved_9);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn getJSONAsString(self: *Self) ?*String {
        const JReturn_11 = ?*String;
        if (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "valueList").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).size()) orelse return Inheritance.none(JReturn_11)) > @as(i32, 0))) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.cast(?*String, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(self, "valueList").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).get(0)) orelse return Inheritance.none(JReturn_11)))) orelse return Inheritance.none(JReturn_11))));
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_11)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "EMPTY_STRING").*)));
    }
};

