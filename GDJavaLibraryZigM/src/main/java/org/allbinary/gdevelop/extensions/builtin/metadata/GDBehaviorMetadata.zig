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
const GDPlatformExtension = @import("org/allbinary/gdevelop/extensions/GDPlatformExtension.zig").GDPlatformExtension;
const GDProjectBehavior = @import("org/allbinary/gdevelop/project/GDProjectBehavior.zig").GDProjectBehavior;
const GDProjectBehaviorsSharedData = @import("org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.zig").GDProjectBehaviorsSharedData;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const ABHashMap = @import("org/allbinary/util/ABHashMap.zig").ABHashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDExpressionMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.zig").GDExpressionMetadata;
const GDInstructionMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.zig").GDInstructionMetadata;
const GDMultipleInstructionMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.zig").GDMultipleInstructionMetadata;
const GDParameterFactory = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.zig").GDParameterFactory;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;

pub const GDBehaviorMetadata = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    commonSeps: ?*CommonSeps = null,
    parameterFactory: ?*GDParameterFactory = null,
    extensionNamespace: ?*String = null,
    aname: ?*String = null,
    fullname: ?*String = null,
    defaultName: ?*String = null,
    description: ?*String = null,
    group: ?*String = null,
    icon24x24: ?*String = null,
    className: ?*String = null,
    behavior: ?*GDProjectBehavior = null,
    behaviorsSharedData: ?*GDProjectBehaviorsSharedData = null,
    conditionInstructionMetadataList: ?*BasicArrayList = null,
    actionInstructionMetadataList: ?*BasicArrayList = null,
    nameToConditionInstructionMetadataMap: ?*ABHashMap = null,
    nameToActionInstructionMetadataMap: ?*ABHashMap = null,
    nameToExpressionMetadataMap: ?*ABHashMap = null,
    nameToStrExpressionMetadataMap: ?*ABHashMap = null,
    const RETURN_: ?*String = String.literal("Return ");
    const COMPARE_: ?*String = String.literal("Compare ");

    fn initFields(this: *Self) void {
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.parameterFactory = Inheritance.upcast(?*GDParameterFactory, GDParameterFactory.getInstance());
        
        
        
        
        
        
        
        
        
        
        this.conditionInstructionMetadataList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.actionInstructionMetadataList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.nameToConditionInstructionMetadataMap = ABHashMap.create();
        this.nameToActionInstructionMetadataMap = ABHashMap.create();
        this.nameToExpressionMetadataMap = ABHashMap.create();
        this.nameToStrExpressionMetadataMap = ABHashMap.create();
    }
    

    pub fn create10(extensionNamespace: ?*String, name: ?*String, fullname: ?*String, defaultName: ?*String, description: ?*String, group: ?*String, icon24x24: ?*String, className: ?*String, behavior: ?*GDProjectBehavior, behaviorsSharedData: ?*GDProjectBehaviorsSharedData) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit10(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData);
        return this;
    }

    pub fn jinit10(this: *Self, extensionNamespace: ?*String, name: ?*String, fullname: ?*String, defaultName: ?*String, description: ?*String, group: ?*String, icon24x24: ?*String, className: ?*String, behavior: ?*GDProjectBehavior, behaviorsSharedData: ?*GDProjectBehaviorsSharedData) void {
        _ = &this;
        this.initFields();
        this.extensionNamespace = extensionNamespace;
        this.aname = name;
        this.fullname = fullname;
        this.defaultName = defaultName;
        this.description = description;
        this.group = group;
        this.icon24x24 = icon24x24;
        this.className = className;
        this.behavior = behavior;
        this.behaviorsSharedData = behaviorsSharedData;
    }
    

    pub fn addCondition(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallicon: ?*String) ?*GDInstructionMetadata {
        const nameWithNamespace: ?*String = Inheritance.upcast(?*String, (if (Inheritance.call(self.extensionNamespace.?, "isEmpty", .{  })) name else String.plus(self.extensionNamespace, name)));
        const instructionMetadata: ?*GDInstructionMetadata = Inheritance.callStatic(GDInstructionMetadata, "create8", .{ self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon });
        _ = Inheritance.call(self.conditionInstructionMetadataList.?, "add", .{ instructionMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, instructionMetadata);
    }
    

    pub fn addAction(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallicon: ?*String) ?*GDInstructionMetadata {
        const nameWithNamespace: ?*String = Inheritance.upcast(?*String, (if (Inheritance.call(self.extensionNamespace.?, "isEmpty", .{  })) name else String.plus(self.extensionNamespace, name)));
        const instructionMetadata: ?*GDInstructionMetadata = Inheritance.callStatic(GDInstructionMetadata, "create8", .{ self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon });
        _ = Inheritance.call(self.actionInstructionMetadataList.?, "add", .{ instructionMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, instructionMetadata);
    }
    

    pub fn addScopedCondition(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallicon: ?*String) ?*GDInstructionMetadata {
        const nameWithNamespace: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ Inheritance.call(self, "getName", .{  }) }).?, "append", .{ Inheritance.fieldPointer(GDPlatformExtension.getInstance().?, "NAMESPACE_SEP").* }).?, "append", .{ name }))));
        const instructionMetadata: ?*GDInstructionMetadata = Inheritance.callStatic(GDInstructionMetadata, "create8", .{ self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon });
        _ = Inheritance.call(self.nameToConditionInstructionMetadataMap.?, "put", .{ nameWithNamespace, instructionMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, instructionMetadata);
    }
    

    pub fn addScopedAction(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, sentence: ?*String, group: ?*String, icon: ?*String, smallicon: ?*String) ?*GDInstructionMetadata {
        const nameWithNamespace: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ Inheritance.call(self, "getName", .{  }) }).?, "append", .{ Inheritance.fieldPointer(GDPlatformExtension.getInstance().?, "NAMESPACE_SEP").* }).?, "append", .{ name }))));
        const instructionMetadata: ?*GDInstructionMetadata = Inheritance.callStatic(GDInstructionMetadata, "create8", .{ self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon });
        _ = Inheritance.call(self.nameToActionInstructionMetadataMap.?, "put", .{ nameWithNamespace, instructionMetadata });
        return Inheritance.upcast(?*GDInstructionMetadata, instructionMetadata);
    }
    

    pub fn addExpression(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, group: ?*String, smallicon: ?*String) ?*GDExpressionMetadata {
        const expressionMetadata: ?*GDExpressionMetadata = Inheritance.callStatic(GDExpressionMetadata, "create7", .{ Inheritance.fieldPointer(self.parameterFactory.?, "NUMBER").*, self.extensionNamespace, name, fullname, description, group, smallicon });
        _ = Inheritance.call(self.nameToExpressionMetadataMap.?, "put", .{ name, expressionMetadata });
        return Inheritance.upcast(?*GDExpressionMetadata, expressionMetadata);
    }
    

    pub fn addStrExpression(self: *Self, name: ?*String, fullname: ?*String, description: ?*String, group: ?*String, smallicon: ?*String) ?*GDExpressionMetadata {
        const expressionMetadata: ?*GDExpressionMetadata = Inheritance.callStatic(GDExpressionMetadata, "create7", .{ Inheritance.fieldPointer(self.parameterFactory.?, "STRING").*, self.extensionNamespace, name, fullname, description, group, smallicon });
        _ = Inheritance.call(self.nameToStrExpressionMetadataMap.?, "put", .{ name, expressionMetadata });
        return Inheritance.upcast(?*GDExpressionMetadata, expressionMetadata);
    }
    

    pub fn addExpressionAndConditionAndAction(self: *Self, @"type": ?*String, name: ?*String, fullname: ?*String, descriptionSubject: ?*String, sentenceName: ?*String, group: ?*String, icon: ?*String) ?*GDMultipleInstructionMetadata {
        const expression: ?*GDExpressionMetadata = Inheritance.upcast(?*GDExpressionMetadata, (if ((Object.same(@"type", Inheritance.fieldPointer(self.parameterFactory.?, "NUMBER").*))) Inheritance.upcast(?*GDExpressionMetadata, Inheritance.call(self, "addExpression", .{ name, fullname, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ GDBehaviorMetadata.RETURN_ }).?, "append", .{ descriptionSubject }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "PERIOD").* }))), group, icon })) else Inheritance.upcast(?*GDExpressionMetadata, Inheritance.call(self, "addStrExpression", .{ name, fullname, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ GDBehaviorMetadata.RETURN_ }).?, "append", .{ descriptionSubject }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "PERIOD").* }))), group, icon }))));
        const conditionInstructionMetadata: ?*GDInstructionMetadata = Inheritance.upcast(?*GDInstructionMetadata, Inheritance.call(self, "addScopedCondition", .{ name, fullname, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ GDBehaviorMetadata.COMPARE_ }).?, "append", .{ descriptionSubject }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "PERIOD").* }))), sentenceName, group, icon, icon }));
        const actionInstructionMetadata: ?*GDInstructionMetadata = Inheritance.upcast(?*GDInstructionMetadata, Inheritance.call(self, "addScopedAction", .{ String.plus(String.literal("Set"), name), fullname, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringBuilder.create(), "append", .{ GDBehaviorMetadata.COMPARE_ }).?, "append", .{ descriptionSubject }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "PERIOD").* }))), sentenceName, group, icon, icon }));
        return Inheritance.callStatic(GDMultipleInstructionMetadata, "create3", .{ expression, conditionInstructionMetadata, actionInstructionMetadata });
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.behavior.?, "type").*));
    }
};

