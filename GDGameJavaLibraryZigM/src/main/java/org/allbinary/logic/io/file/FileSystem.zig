// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.io.file

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDScreenshot = @import("org/allbinary/game/layout/GDScreenshot.zig").GDScreenshot;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const SystemProperties = @import("org/allbinary/logic/system/os/SystemProperties.zig").SystemProperties;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const FileSystem = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.FileSystem";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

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
    

    pub fn PathExists(path: ?*String) bool {
        const JReturn_1 = bool;
        return ((Inheritance.jx(AbFileSystem.getInstance()) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).isDirectoryOrFile(path);
    }
    

    pub fn LoadStringFromFileSync(path: ?*String) ?*String {
        const JReturn_2 = ?*String;
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return Inheritance.none(JReturn_2)));
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_2)));
        _ = (Inheritance.jx(Inheritance.call((logUtil orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "putF", .{ path, commonStrings, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "PROCESS").*) })) orelse return Inheritance.none(JReturn_2));
        return Inheritance.upcast(?*String, ((Inheritance.jx(AbFileSystem.getInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).readAsString(path));
    }
    

    pub fn DirectoryName(currentDirPath: ?*String) ?*String {
        const JReturn_3 = ?*String;
        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(AbPathData.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "removeNameFromPath", .{ currentDirPath })) orelse return Inheritance.none(JReturn_3)));
        return Inheritance.upcast(?*String, name);
    }
    

    pub fn ReadDirectory(currentDirPath: ?*String, fileListParameter: []?*String) []?*String {
        var fileList = fileListParameter;
        const JReturn_4 = []?*String;
        const PAGE_SIZE: i32 = 15;
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return Inheritance.none(JReturn_4)));
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_4)));
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, (Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_4)));
        const path: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(FileSystem.FixPath(currentDirPath)) orelse return Inheritance.none(JReturn_4)));
        const realFilePathAsStringArray: []?*String = (Inheritance.jx(((Inheritance.jx(AbFileSystem.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getFilesAsStringArrayForPath(path)) orelse return Inheritance.none(JReturn_4));
        if (Object.isNull(realFilePathAsStringArray)) {
            return array_N66864: { const array_N66864_array = Inheritance.allocateArray(?*String, (Inheritance.arraySize(PAGE_SIZE) orelse return Inheritance.none(JReturn_4))) catch unreachable; @memset(array_N66864_array, null); break :array_N66864 array_N66864_array; };
        }
        const totalPages: i32 = (((Inheritance.quotient(i32, (Inheritance.arrayLength(realFilePathAsStringArray) orelse return Inheritance.none(JReturn_4)), PAGE_SIZE) orelse return Inheritance.none(JReturn_4))) +% @as(i32, 1));
        fileList = Inheritance.upcast(@TypeOf(fileList), array_N67009: { const array_N67009_array = Inheritance.allocateArray(?*String, (Inheritance.arraySize((totalPages *% PAGE_SIZE)) orelse return Inheritance.none(JReturn_4))) catch unreachable; @memset(array_N67009_array, null); break :array_N67009 array_N67009_array; });
        const size: i32 = (Inheritance.arrayLength(realFilePathAsStringArray) orelse return Inheritance.none(JReturn_4));
        _ = (Inheritance.jx(jcall_N67120: { const jcall_N67120_jo = logUtil; const jcall_N67120_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_4)).append(String.literal("FileSystem::ReadDirectory - total files: "))) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).appendint(size)) orelse return Inheritance.none(JReturn_4))))) orelse return Inheritance.none(JReturn_4)), currentDirPath, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "PROCESS").*) }; break :jcall_N67120 Inheritance.call((jcall_N67120_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "putF", jcall_N67120_ja); }) orelse return Inheritance.none(JReturn_4));
        const remainingPageSize: i32 = ((Inheritance.arrayLength(fileList) orelse return Inheritance.none(JReturn_4)) -% (Inheritance.arrayLength(realFilePathAsStringArray) orelse return Inheritance.none(JReturn_4)));
        {
            var index: i32 = size;
            while ((index < remainingPageSize)) : (index +%= 1) {
            const jrcl_N67343 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67343);
            JavaRc.store(&(Inheritance.at(fileList, index) orelse return Inheritance.none(JReturn_4)).*, Inheritance.upcast(@TypeOf((Inheritance.at(fileList, index) orelse return Inheritance.none(JReturn_4)).*), Inheritance.fieldPointer((stringUtil orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "EMPTY_STRING").*));
            }
        }
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67499 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67499);
            JavaRc.store(&(Inheritance.at(fileList, index) orelse return Inheritance.none(JReturn_4)).*, Inheritance.upcast(@TypeOf((Inheritance.at(fileList, index) orelse return Inheritance.none(JReturn_4)).*), (Inheritance.at(realFilePathAsStringArray, index) orelse return Inheritance.none(JReturn_4)).*));
            }
        }
        return fileList;
    }
    

    pub fn FixPath(path: ?*String) ?*String {
        const JReturn_7 = ?*String;
        if ((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "endsWith", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_7)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "COLON").*) })) orelse return Inheritance.none(JReturn_7))) {
            return Inheritance.upcast(?*String, String.plus(path, Inheritance.fieldPointer(((Inheritance.jx(FilePathData.getInstance()) orelse return Inheritance.none(JReturn_7)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "SEPARATORCHAR").*));
        }
        return Inheritance.upcast(?*String, path);
    }
    

    pub fn DesktopPath() ?*String {
        const JReturn_8 = ?*String;
        return Inheritance.upcast(?*String, ((Inheritance.jx(GDScreenshot.getInstance()) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).desktopPath());
    }
    

    pub fn UserHomePath() ?*String {
        const JReturn_9 = ?*String;
        return Inheritance.upcast(?*String, ((Inheritance.jx(SystemProperties.getInstance()) orelse return Inheritance.none(JReturn_9)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).getUserHomePath());
    }
    

    pub fn PathDelimiter() u16 {
        const JReturn_10 = u16;
        const SEPARATOR: u16 = Inheritance.fieldPointer(((Inheritance.jx(FilePathData.getInstance()) orelse return Inheritance.none(JReturn_10)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "SEPARATORCHAR").*;
        return SEPARATOR;
    }
    

    pub fn ExtensionName(fullPath: ?*String) ?*String {
        const JReturn_11 = ?*String;
        const pathData: ?*AbPathData = Inheritance.upcast(?*AbPathData, (Inheritance.jx(AbPathData.getInstance()) orelse return Inheritance.none(JReturn_11)));
        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((pathData orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "getNameFromPath", .{ fullPath })) orelse return Inheritance.none(JReturn_11)));
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "startsWith", .{ JavaRc.rd(Inheritance.fieldPointer((pathData orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "EXTENSION_SEP").*) })) orelse return Inheritance.none(JReturn_11))) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_11)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "EMPTY_STRING").*)));
        } else {
            return Inheritance.upcast(?*String, Inheritance.call((pathData orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "getExtensionWithDot", .{ name }));
        }
    }
    

    pub fn main(args: []?*String) void {
        _ = args;
    }
};

