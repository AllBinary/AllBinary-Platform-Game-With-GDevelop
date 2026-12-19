// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDParameterFactory = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.zig").GDParameterFactory;
const GDParameterMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.zig").GDParameterMetadata;

pub const GDExpressionMetadata = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    parameterFactory: ?*GDParameterFactory = null,
    returnType: ?*String = null,
    fullname: ?*String = null,
    description: ?*String = null,
    group: ?*String = null,
    smallIconFilename: ?*String = null,
    extensionNamespace: ?*String = null,
    isPrivate: bool = false,
    parameterMetadataList: ?*BasicArrayList = null,
    shown: bool = false,
    helpPath: ?*String = null,

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.parameterFactory = Inheritance.upcast(?*GDParameterFactory, GDParameterFactory.getInstance());
        
        
        
        
        
        
        
        this.parameterMetadataList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        this.helpPath = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
    }
    

    pub fn create7(returnType: ?*String, extensionNamespace: ?*String, name: ?*String, fullname: ?*String, description: ?*String, group: ?*String, smallicon: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(returnType, extensionNamespace, name, fullname, description, group, smallicon);
        return this;
    }

    pub fn jinit7(this: *Self, returnType: ?*String, extensionNamespace: ?*String, name: ?*String, fullname: ?*String, description: ?*String, group: ?*String, smallicon: ?*String) void {
        _ = &this;
        _ = name;
        this.initFields();
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
    }
    

    pub fn addParameter(self: *Self, @"type": ?*String, description: ?*String, optionalObjectType: ?*String, parameterIsOptional: bool) ?*GDExpressionMetadata {
        const supplementaryInformation: ?*String = Inheritance.upcast(?*String, (if ((Inheritance.call(self.parameterFactory.?, "isObject", .{ @"type" }) or Inheritance.call(self.parameterFactory.?, "isBehavior", .{ @"type" }))) ((if (Inheritance.call(optionalObjectType.?, "isEmpty", .{  })) Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* else String.plus(self.extensionNamespace, optionalObjectType))) else optionalObjectType));
        const parameterMetadata: ?*GDParameterMetadata = Inheritance.callStatic(GDParameterMetadata, "create5", .{ @"type", supplementaryInformation, parameterIsOptional, description, false });
        _ = Inheritance.call(self.parameterMetadataList.?, "add", .{ parameterMetadata });
        return Inheritance.upcast(?*GDExpressionMetadata, self);
    }
    

    pub fn addCodeOnlyParameter(self: *Self, @"type": ?*String, supplementaryInformation: ?*String) ?*GDExpressionMetadata {
        const parameterMetadata: ?*GDParameterMetadata = Inheritance.callStatic(GDParameterMetadata, "create5", .{ @"type", supplementaryInformation, false, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*, true });
        _ = Inheritance.call(self.parameterMetadataList.?, "add", .{ parameterMetadata });
        return Inheritance.upcast(?*GDExpressionMetadata, self);
    }
    

    pub fn setHidden(self: *Self) ?*GDExpressionMetadata {
        self.shown = false;
        return Inheritance.upcast(?*GDExpressionMetadata, self);
    }
};

