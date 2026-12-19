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
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDExtraInformation = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.zig").GDExtraInformation;
const GDParameterFactory = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.zig").GDParameterFactory;
const GDParameterMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.zig").GDParameterMetadata;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;

pub const GDInstructionMetadata = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    parameterFactory: ?*GDParameterFactory = null,
    commonSeps: ?*CommonSeps = null,
    stringUtil: ?*StringUtil = null,
    name: ?*String = null,
    fullname: ?*String = null,
    description: ?*String = null,
    sentence: ?*String = null,
    group: ?*String = null,
    icon: ?*String = null,
    smallIcon: ?*String = null,
    extensionNamespace: ?*String = null,
    helpPath: ?*String = null,
    canHaveSubInstructions: bool = false,
    isPrivate: bool = false,
    objectInstruction: bool = false,
    behaviorInstruction: bool = false,
    codeExtraInformation: ?*GDExtraInformation = null,
    parameterList: ?*BasicArrayList = null,
    hidden: bool = false,
    usageComplexity: i32 = 0,
    const _PARAM: ?*String = String.literal("_PARAM");
    const _OF_PARAM0_: ?*String = String.literal(" of _PARAM0_ ");

    fn initFields(this: *Self) void {
        this.parameterFactory = Inheritance.upcast(?*GDParameterFactory, GDParameterFactory.getInstance());
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.codeExtraInformation = GDExtraInformation.create();
        this.parameterList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        this.usageComplexity = 5;
    }
    

    pub fn create8(extensionNamespace: ?*String, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallIcon: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit8(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon);
        return this;
    }

    pub fn jinit8(this: *Self, extensionNamespace: ?*String, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallIcon: ?*String) void {
        _ = &this;
        this.initFields();
        this.extensionNamespace = extensionNamespace;
        this.name = name;
        this.fullname = fullname;
        this.description = description;
        this.sentence = sentence;
        this.group = group;
        this.icon = icon;
        this.smallIcon = smallIcon;
        this.helpPath = Inheritance.upcast(@TypeOf(this.helpPath), Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
    }
    

    pub fn addParameter(self: *Self, @"type": ?*String, description: ?*String, optionalObjectType: ?*String, parameterIsOptional: bool) ?*GDInstructionMetadata {
        const supplementaryInformation: ?*String = Inheritance.upcast(?*String, (if ((Inheritance.call(self.parameterFactory.?, "isObject", .{ @"type" }) or Inheritance.call(self.parameterFactory.?, "isBehavior", .{ @"type" }))) ((if (Inheritance.call(optionalObjectType.?, "isEmpty", .{  })) Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* else String.plus(self.extensionNamespace, optionalObjectType))) else optionalObjectType));
        const parameterMetadata: ?*GDParameterMetadata = Inheritance.callStatic(GDParameterMetadata, "create5", .{ @"type", supplementaryInformation, parameterIsOptional, description, false });
        _ = Inheritance.call(self.parameterList.?, "add", .{ parameterMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn addCodeOnlyParameter(self: *Self, @"type": ?*String, supplementaryInformation: ?*String) ?*GDInstructionMetadata {
        const parameterMetadata: ?*GDParameterMetadata = Inheritance.callStatic(GDParameterMetadata, "create5", .{ @"type", supplementaryInformation, false, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*, false });
        _ = Inheritance.call(self.parameterList.?, "add", .{ parameterMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn useStandardRelationalOperatorParameters(self: *Self, @"type": ?*String) ?*GDInstructionMetadata {
        _ = Inheritance.call(self.codeExtraInformation.?, "setManipulatedType", .{ @"type" });
        _ = Inheritance.call(self, "addParameter", .{ Inheritance.fieldPointer(self.parameterFactory.?, "RELATIONAL_OPERATOR").*, String.literal("Sign of the test"), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*, false });
        _ = Inheritance.call(self, "addParameter", .{ (if (Object.same(@"type", Inheritance.fieldPointer(self.parameterFactory.?, "NUMBER").*)) Inheritance.fieldPointer(self.parameterFactory.?, "EXPRESSION").* else @"type"), String.literal("Value to compare"), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*, false });
        const operatorParamIndex: i32 = Inheritance.call(self.parameterList.?, "size", .{  }) - 2;
        const valueParamIndex: i32 = Inheritance.call(self.parameterList.?, "size", .{  }) - 1;
        if (self.objectInstruction or self.behaviorInstruction) {
            const stringBuilder: ?*StringBuilder = StringBuilder.create();
            _ = Inheritance.call(stringBuilder.?, "append", .{ self.sentence });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._OF_PARAM0_ });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ operatorParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "SPACE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ valueParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            self.sentence = Inheritance.upcast(@TypeOf(self.sentence), Object.toString(Object.of(stringBuilder)));
        } else {
            const stringBuilder: ?*StringBuilder = StringBuilder.create();
            _ = Inheritance.call(stringBuilder.?, "append", .{ self.sentence });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "SPACE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ operatorParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "SPACE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ valueParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            self.sentence = Inheritance.upcast(@TypeOf(self.sentence), Object.toString(Object.of(stringBuilder)));
        }
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn setParameterLongDescription(self: *Self, longDescription: ?*String) ?*GDInstructionMetadata {
        if (Inheritance.call(self.parameterList.?, "size", .{  }) > 0) {
            const gdParameterMetadata: ?*GDParameterMetadata = Inheritance.upcast(?*GDParameterMetadata, Inheritance.cast(?*GDParameterMetadata, Inheritance.call(self.parameterList.?, "get", .{ Inheritance.call(self.parameterList.?, "size", .{  }) - 1 })));
            _ = Inheritance.call(gdParameterMetadata.?, "setLongDescription", .{ longDescription });
        }
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn setDefaultValue(self: *Self, defaultValue: ?*String) ?*GDInstructionMetadata {
        if (Inheritance.call(self.parameterList.?, "size", .{  }) > 0) {
            const gdParameterMetadata: ?*GDParameterMetadata = Inheritance.upcast(?*GDParameterMetadata, Inheritance.cast(?*GDParameterMetadata, Inheritance.call(self.parameterList.?, "get", .{ Inheritance.call(self.parameterList.?, "size", .{  }) - 1 })));
            _ = Inheritance.call(gdParameterMetadata.?, "setDefaultValue", .{ defaultValue });
        }
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn setHidden(self: *Self) ?*GDInstructionMetadata {
        self.hidden = true;
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn useStandardOperatorParameters(self: *Self, @"type": ?*String) ?*GDInstructionMetadata {
        _ = Inheritance.call(self.codeExtraInformation.?, "setManipulatedType", .{ @"type" });
        _ = Inheritance.call(self, "addParameter", .{ Inheritance.fieldPointer(self.parameterFactory.?, "OPERATOR").*, String.literal("Modification's sign"), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*, false });
        _ = Inheritance.call(self, "addParameter", .{ (if (Object.same(@"type", Inheritance.fieldPointer(self.parameterFactory.?, "NUMBER").*)) Inheritance.fieldPointer(self.parameterFactory.?, "EXPRESSION").* else @"type"), String.literal("Value"), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*, false });
        const operatorParamIndex: i32 = Inheritance.call(self.parameterList.?, "size", .{  }) - 2;
        const valueParamIndex: i32 = Inheritance.call(self.parameterList.?, "size", .{  }) - 1;
        if (self.objectInstruction or self.behaviorInstruction) {
            const stringBuilder: ?*StringBuilder = StringBuilder.create();
            _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal("Change ") });
            _ = Inheritance.call(stringBuilder.?, "append", .{ self.sentence });
            _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal(" of _PARAM0_: ") });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ operatorParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "SPACE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ valueParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            self.sentence = Inheritance.upcast(@TypeOf(self.sentence), Object.toString(Object.of(stringBuilder)));
        } else {
            const stringBuilder: ?*StringBuilder = StringBuilder.create();
            _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal("Change ") });
            _ = Inheritance.call(stringBuilder.?, "append", .{ self.sentence });
            _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal(": ") });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ operatorParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "SPACE").* });
            _ = Inheritance.call(stringBuilder.?, "append", .{ GDInstructionMetadata._PARAM });
            _ = Inheritance.call(stringBuilder.?, "append", .{ valueParamIndex });
            _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* });
            self.sentence = Inheritance.upcast(@TypeOf(self.sentence), Object.toString(Object.of(stringBuilder)));
        }
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn markAsSimple(self: *Self) ?*GDInstructionMetadata {
        self.usageComplexity = 2;
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn markAsAdvanced(self: *Self) ?*GDInstructionMetadata {
        self.usageComplexity = 7;
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
    

    pub fn markAsComplex(self: *Self) ?*GDInstructionMetadata {
        self.usageComplexity = 9;
        return Inheritance.upcast(?*GDInstructionMetadata, self);
    }
};

