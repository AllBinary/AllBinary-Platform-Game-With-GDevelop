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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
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
    jdynamic: ?Object = null,

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn PathExists(path: ?*String) bool {
        return Inheritance.call(AbFileSystem.getInstance().?, "isDirectoryOrFile", .{ path });
    }
    

    pub fn LoadStringFromFileSync(path: ?*String) ?*String {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        _ = Inheritance.call(logUtil.?, "putF", .{ path, commonStrings, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
        return Inheritance.upcast(?*String, Inheritance.call(AbFileSystem.getInstance().?, "readAsString", .{ path }));
    }
    

    pub fn DirectoryName(currentDirPath: ?*String) ?*String {
        const name: ?*String = Inheritance.upcast(?*String, Inheritance.call(AbPathData.getInstance().?, "removeNameFromPath", .{ currentDirPath }));
        return Inheritance.upcast(?*String, name);
    }
    

    pub fn ReadDirectory(currentDirPath: ?*String, fileListParameter: []?*String) []?*String {
        var fileList = fileListParameter;
        const PAGE_SIZE: i32 = 15;
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const path: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(FileSystem, "FixPath", .{ currentDirPath }));
        const realFilePathAsStringArray: []?*String = Inheritance.call(AbFileSystem.getInstance().?, "getFilesAsStringArrayForPath", .{ path });
        if (Object.isNull(realFilePathAsStringArray)) {
            return array_N66666: { const array_N66666_array = Inheritance.allocateArray(?*String, @intCast(PAGE_SIZE)) catch unreachable; @memset(array_N66666_array, null); break :array_N66666 array_N66666_array; };
        }
        const totalPages: i32 = (@divTrunc(@as(i32, @intCast(realFilePathAsStringArray.len)), PAGE_SIZE)) + 1;
        fileList = Inheritance.upcast(@TypeOf(fileList), array_N66784: { const array_N66784_array = Inheritance.allocateArray(?*String, @intCast(totalPages * PAGE_SIZE)) catch unreachable; @memset(array_N66784_array, null); break :array_N66784 array_N66784_array; });
        const size: i32 = @as(i32, @intCast(realFilePathAsStringArray.len));
        _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("FileSystem::ReadDirectory - total files: ") }).?, "appendint", .{ size }))), currentDirPath, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
        const remainingPageSize: i32 = @as(i32, @intCast(fileList.len)) - @as(i32, @intCast(realFilePathAsStringArray.len));
        {
            var index: i32 = size;
            while (index < remainingPageSize) : (index += 1) {
            fileList[@intCast(index)] = Inheritance.upcast(@TypeOf(fileList[@intCast(index)]), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
            }
        }
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            fileList[@intCast(index)] = Inheritance.upcast(@TypeOf(fileList[@intCast(index)]), realFilePathAsStringArray[@intCast(index)]);
            }
        }
        return fileList;
    }
    

    pub fn FixPath(path: ?*String) ?*String {
        if (Inheritance.call(path.?, "endsWith", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "COLON").* })) {
            return Inheritance.upcast(?*String, String.plus(path, Inheritance.fieldPointer(FilePathData.getInstance().?, "SEPARATORCHAR").*));
        }
        return Inheritance.upcast(?*String, path);
    }
    

    pub fn UserHomePath() ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(SystemProperties.getInstance().?, "getUserHomePath", .{  }));
    }
    

    pub fn PathDelimiter() u16 {
        const SEPARATOR: u16 = Inheritance.fieldPointer(FilePathData.getInstance().?, "SEPARATORCHAR").*;
        return SEPARATOR;
    }
    

    pub fn ExtensionName(fullPath: ?*String) ?*String {
        const pathData: ?*AbPathData = Inheritance.upcast(?*AbPathData, AbPathData.getInstance());
        const name: ?*String = Inheritance.upcast(?*String, Inheritance.call(pathData.?, "getNameFromPath", .{ fullPath }));
        if (Inheritance.call(name.?, "startsWith", .{ Inheritance.fieldPointer(pathData.?, "EXTENSION_SEP").* })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
        } else {
            return Inheritance.upcast(?*String, Inheritance.call(pathData.?, "getExtensionWithDot", .{ name }));
        }
    }
    

    pub fn main(args: []?*String) void {
        _ = args;
    }
};

