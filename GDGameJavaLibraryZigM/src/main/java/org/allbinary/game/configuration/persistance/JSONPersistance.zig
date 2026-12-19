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
const allocator = std.heap.page_allocator;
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
const Exception = @import("java/lang/Exception.zig").Exception;

pub const JSONPersistance = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.persistance.JSONPersistance";
    base: BasicPersitance = undefined,
    tsUtil: ?*TsUtil = null,
    const JSON_: ?*String = String.literal("JSON ");

    fn initFields(this: *Self) void {
        this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
    

    pub fn create1(recordId: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(recordId);
        return this;
    }

    pub fn jinit1(this: *Self, recordId: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ recordId });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn loadAll(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        _ = Inheritance.call(self, "loadAll", .{ abeClientInformation, 1 });
    }
    

    // throws Exception
    pub fn loadAll2(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, size: i32) void {
        const recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, Inheritance.callStatic(RecordStore, "openRecordStore", .{ Inheritance.call(self, "getRecordId", .{ abeClientInformation }), true }));
        const recordEnum: ?*RecordEnumeration = Inheritance.upcast(?*RecordEnumeration, Inheritance.call(recordStore.?, "enumerateRecords", .{ (jclinit_N66251: { Inheritance.clinit(NullRecordFilter); break :jclinit_N66251 Inheritance.Declaring(NullRecordFilter, "NULL_RECORD_FILTER").NULL_RECORD_FILTER; }), (jclinit_N66267: { Inheritance.clinit(NullRecordComparator); break :jclinit_N66267 Inheritance.Declaring(NullRecordComparator, "NULL_RECORD_COMPARATOR").NULL_RECORD_COMPARATOR; }), true }));
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "NUMBER_OF_RECORDS").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(recordEnum.?, "numRecords", .{  })) }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "LOAD_ALL").* });
        const smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        var byteArrayInputStream: ?*ByteArrayInputStream = null;
        var inputStream: ?*DataInputStream = null;
        var value: ?*String = null;
        var id: i32 = 0;
        while (Inheritance.call(recordEnum.?, "hasNextElement", .{  })) {
            id = Inheritance.call(recordEnum.?, "nextRecordId", .{  });
            _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ JSONPersistance.JSON_ }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "LOADING_ID").* }).?, "appendint", .{ id }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "LOAD_ALL").* });
            byteArrayInputStream = Inheritance.callStatic(ByteArrayInputStream, "create1", .{ Inheritance.call(self.tsUtil.?, "getRecord", .{ recordStore, id }) });
            inputStream = Inheritance.callStatic(DataInputStream, "create1", .{ byteArrayInputStream });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                value = Inheritance.upcast(@TypeOf(value), Inheritance.call(inputStream.?, "readUTF", .{  }));
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ value, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "LOAD_ALL").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self, "valueList").*.?, "add", .{ value });
                }
            }
            _ = Inheritance.call(Inheritance.fieldPointer(self, "idList").*.?, "add", .{ Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ id }) });
        }
        _ = Inheritance.call(recordStore.?, "closeRecordStore", .{  });
    }
    

    // throws Exception
    pub fn save(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, stringAsJSON: ?*String) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ JSONPersistance.JSON_ }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "persistanceStrings").*.?, "SAVING").* }).?, "append", .{ stringAsJSON }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SAVE").* });
        const recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, Inheritance.callStatic(RecordStore, "openRecordStore", .{ Inheritance.call(self, "getRecordId", .{ abeClientInformation }), true }));
        const byteArrayOutputStream: ?*ByteArrayOutputStream = ByteArrayOutputStream.create();
        const outputStream: ?*DataOutputStream = Inheritance.callStatic(DataOutputStream, "create1", .{ byteArrayOutputStream });
        _ = Inheritance.call(outputStream.?, "writeUTF", .{ Inheritance.cast(?*String, stringAsJSON) });
        const savedGameBytes: []i8 = Inheritance.call(byteArrayOutputStream.?, "toByteArray", .{  });
        _ = Inheritance.call(recordStore.?, "addRecord", .{ savedGameBytes, 0, @as(i32, @intCast(savedGameBytes.len)) });
        _ = Inheritance.call(recordStore.?, "closeRecordStore", .{  });
    }
    

    pub fn getJSONAsString(self: *Self) ?*String {
        if (Inheritance.call(Inheritance.fieldPointer(self, "valueList").*.?, "size", .{  }) > 0) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(Inheritance.fieldPointer(self, "valueList").*.?, "get", .{ 0 }))));
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
};

