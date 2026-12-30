/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

::GDBehaviorMetadata <- class(::JObject) {
    static jclassname = "GDBehaviorMetadata";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    commonSeps = null;
    parameterFactory = null;
    extensionNamespace = null;
    aname = null;
    fullname = null;
    defaultName = null;
    description = null;
    group = null;
    icon24x24 = null;
    className = null;
    behavior = null;
    behaviorsSharedData = null;
    conditionInstructionMetadataList = null;
    actionInstructionMetadataList = null;
    nameToConditionInstructionMetadataMap = null;
    nameToActionInstructionMetadataMap = null;
    nameToExpressionMetadataMap = null;
    nameToStrExpressionMetadataMap = null;

    function initFields_GDBehaviorMetadata() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.parameterFactory = ::GDParameterFactory.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.conditionInstructionMetadataList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.actionInstructionMetadataList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.nameToConditionInstructionMetadataMap = ::ABHashMap().jinit_ABHashMap_0();
        this.nameToActionInstructionMetadataMap = ::ABHashMap().jinit_ABHashMap_0();
        this.nameToExpressionMetadataMap = ::ABHashMap().jinit_ABHashMap_0();
        this.nameToStrExpressionMetadataMap = ::ABHashMap().jinit_ABHashMap_0();
    }
    function staticGet_RETURN_() {
        if (!("GDBehaviorMetadata.RETURN_" in ::jstatic)) {
            ::jstatic["GDBehaviorMetadata.RETURN_"] <- null;
            ::jstatic["GDBehaviorMetadata.RETURN_"] <- "Return ";
        }
        return ::jstatic["GDBehaviorMetadata.RETURN_"];
    }
    function staticSet_RETURN_(value) {
        ::jstatic["GDBehaviorMetadata.RETURN_"] <- value;
        return value;
    };
    function staticGet_COMPARE_() {
        if (!("GDBehaviorMetadata.COMPARE_" in ::jstatic)) {
            ::jstatic["GDBehaviorMetadata.COMPARE_"] <- null;
            ::jstatic["GDBehaviorMetadata.COMPARE_"] <- "Compare ";
        }
        return ::jstatic["GDBehaviorMetadata.COMPARE_"];
    }
    function staticSet_COMPARE_(value) {
        ::jstatic["GDBehaviorMetadata.COMPARE_"] <- value;
        return value;
    };
    

    function jinit_GDBehaviorMetadata_10(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDBehaviorMetadata();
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
        return this;
    }
    

    function addCondition_7(name, fullname, description, sentence, group, icon, smallicon) {
        local nameWithNamespace = (::jcall(this.extensionNamespace, "isEmpty_0") ? name : (this.extensionNamespace + name));
        local instructionMetadata = ::GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add_1(instructionMetadata);
        return instructionMetadata;
    }
    

    function addAction_7(name, fullname, description, sentence, group, icon, smallicon) {
        local nameWithNamespace = (::jcall(this.extensionNamespace, "isEmpty_0") ? name : (this.extensionNamespace + name));
        local instructionMetadata = ::GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add_1(instructionMetadata);
        return instructionMetadata;
    }
    

    function addScopedCondition_7(name, fullname, description, sentence, group, icon, smallicon) {
        local nameWithNamespace = ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(this.getName_0()).append_1(::GDPlatformExtension.getInstance_0().NAMESPACE_SEP).append_1(name), "toString_0");
        local instructionMetadata = ::GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap.put_2(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    function addScopedAction_7(name, fullname, description, sentence, group, icon, smallicon) {
        local nameWithNamespace = ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(this.getName_0()).append_1(::GDPlatformExtension.getInstance_0().NAMESPACE_SEP).append_1(name), "toString_0");
        local instructionMetadata = ::GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap.put_2(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    function addExpression_5(name, fullname, description, group, smallicon) {
        local expressionMetadata = ::GDExpressionMetadata().jinit_GDExpressionMetadata_7(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap.put_2(name, expressionMetadata);
        return expressionMetadata;
    }
    

    function addStrExpression_5(name, fullname, description, group, smallicon) {
        local expressionMetadata = ::GDExpressionMetadata().jinit_GDExpressionMetadata_7(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap.put_2(name, expressionMetadata);
        return expressionMetadata;
    }
    

    function addExpressionAndConditionAndAction_7(type_, name, fullname, descriptionSubject, sentenceName, group, icon) {
        local expression = (((type_ == this.parameterFactory.NUMBER)) ? this.addExpression_5(name, fullname, ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(::GDBehaviorMetadata.staticGet_RETURN_()).append_1(descriptionSubject).append_1(this.commonSeps.PERIOD), "toString_0"), group, icon) : this.addStrExpression_5(name, fullname, ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(::GDBehaviorMetadata.staticGet_RETURN_()).append_1(descriptionSubject).append_1(this.commonSeps.PERIOD), "toString_0"), group, icon));
        local conditionInstructionMetadata = this.addScopedCondition_7(name, fullname, ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(::GDBehaviorMetadata.staticGet_COMPARE_()).append_1(descriptionSubject).append_1(this.commonSeps.PERIOD), "toString_0"), sentenceName, group, icon, icon);
        local actionInstructionMetadata = this.addScopedAction_7(("Set" + name), fullname, ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(::GDBehaviorMetadata.staticGet_COMPARE_()).append_1(descriptionSubject).append_1(this.commonSeps.PERIOD), "toString_0"), sentenceName, group, icon, icon);
        return ::GDMultipleInstructionMetadata().jinit_GDMultipleInstructionMetadata_3(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }
    

    function getName_0() {
        return this.behavior.type_;
    }
}


