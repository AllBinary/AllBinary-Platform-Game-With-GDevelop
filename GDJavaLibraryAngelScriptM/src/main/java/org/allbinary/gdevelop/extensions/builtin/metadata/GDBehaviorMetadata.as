/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDBehaviorMetadata : JObjectBase
{
    CommonSeps@ commonSeps_GDBehaviorMetadata;
    GDParameterFactory@ parameterFactory_GDBehaviorMetadata;
    string extensionNamespace;
    string aname;
    string fullname;
    string defaultName;
    string description;
    string group;
    string icon24x24;
    string className;
    GDProjectBehavior@ behavior;
    GDProjectBehaviorsSharedData@ behaviorsSharedData;
    BasicArrayList@ conditionInstructionMetadataList;
    BasicArrayList@ actionInstructionMetadataList;
    ABHashMap@ nameToConditionInstructionMetadataMap_GDBehaviorMetadata;
    ABHashMap@ nameToActionInstructionMetadataMap_GDBehaviorMetadata;
    ABHashMap@ nameToExpressionMetadataMap_GDBehaviorMetadata;
    ABHashMap@ nameToStrExpressionMetadataMap_GDBehaviorMetadata;

    // Java field initializers run after the super constructor
    void jfields_GDBehaviorMetadata()
    {
    @this.commonSeps_GDBehaviorMetadata = CommonSeps::getInstance();
    @this.parameterFactory_GDBehaviorMetadata = GDParameterFactory::getInstance();
    
    
    
    
    
    
    
    
    
    
    @this.conditionInstructionMetadataList = BasicArrayListD().jinit_BasicArrayListD();
    @this.actionInstructionMetadataList = BasicArrayListD().jinit_BasicArrayListD();
    @this.nameToConditionInstructionMetadataMap_GDBehaviorMetadata = ABHashMap().jinit_ABHashMap();
    @this.nameToActionInstructionMetadataMap_GDBehaviorMetadata = ABHashMap().jinit_ABHashMap();
    @this.nameToExpressionMetadataMap_GDBehaviorMetadata = ABHashMap().jinit_ABHashMap();
    @this.nameToStrExpressionMetadataMap_GDBehaviorMetadata = ABHashMap().jinit_ABHashMap();
    }
    

    GDBehaviorMetadata@ jinit_GDBehaviorMetadata(string extensionNamespace, string name, string fullname, string defaultName, string description, string group, string icon24x24, string className, GDProjectBehavior@ behavior, GDProjectBehaviorsSharedData@ behaviorsSharedData)
    {
        this.jfields_GDBehaviorMetadata();
        this.extensionNamespace = extensionNamespace;
        this.aname = name;
        this.fullname = fullname;
        this.defaultName = defaultName;
        this.description = description;
        this.group = group;
        this.icon24x24 = icon24x24;
        this.className = className;
        @this.behavior = behavior;
        @this.behaviorsSharedData = behaviorsSharedData;
        return this;
    }
    

    GDInstructionMetadata@ addCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = (this.extensionNamespace.isEmpty() ? name : this.extensionNamespace + name);
        GDInstructionMetadata@ instructionMetadata = GDInstructionMetadata().jinit_GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata@ addAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = (this.extensionNamespace.isEmpty() ? name : this.extensionNamespace + name);
        GDInstructionMetadata@ instructionMetadata = GDInstructionMetadata().jinit_GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata@ addScopedCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = StringBuilder().jinit_StringBuilder().append(this.getName()).append(GDPlatformExtension::getInstance().NAMESPACE_SEP).append(name).toString();
        GDInstructionMetadata@ instructionMetadata = GDInstructionMetadata().jinit_GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap_GDBehaviorMetadata.put(jbox(nameWithNamespace), instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata@ addScopedAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = StringBuilder().jinit_StringBuilder().append(this.getName()).append(GDPlatformExtension::getInstance().NAMESPACE_SEP).append(name).toString();
        GDInstructionMetadata@ instructionMetadata = GDInstructionMetadata().jinit_GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap_GDBehaviorMetadata.put(jbox(nameWithNamespace), instructionMetadata);
        return instructionMetadata;
    }
    

    GDExpressionMetadata@ addExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata@ expressionMetadata = GDExpressionMetadata().jinit_GDExpressionMetadata(this.parameterFactory_GDBehaviorMetadata.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap_GDBehaviorMetadata.put(jbox(name), expressionMetadata);
        return expressionMetadata;
    }
    

    GDExpressionMetadata@ addStrExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata@ expressionMetadata = GDExpressionMetadata().jinit_GDExpressionMetadata(this.parameterFactory_GDBehaviorMetadata.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap_GDBehaviorMetadata.put(jbox(name), expressionMetadata);
        return expressionMetadata;
    }
    

    GDMultipleInstructionMetadata@ addExpressionAndConditionAndAction(string type, string name, string fullname, string descriptionSubject, string sentenceName, string group, string icon)
    {
        GDExpressionMetadata@ expression = ((type == this.parameterFactory_GDBehaviorMetadata.NUMBER) ? this.addExpression(name, fullname, StringBuilder().jinit_StringBuilder().append(GDBehaviorMetadata::RETURN_).append(descriptionSubject).append(this.commonSeps_GDBehaviorMetadata.PERIOD).toString(), group, icon) : this.addStrExpression(name, fullname, StringBuilder().jinit_StringBuilder().append(GDBehaviorMetadata::RETURN_).append(descriptionSubject).append(this.commonSeps_GDBehaviorMetadata.PERIOD).toString(), group, icon));
        GDInstructionMetadata@ conditionInstructionMetadata = this.addScopedCondition(name, fullname, StringBuilder().jinit_StringBuilder().append(GDBehaviorMetadata::COMPARE_).append(descriptionSubject).append(this.commonSeps_GDBehaviorMetadata.PERIOD).toString(), sentenceName, group, icon, icon);
        GDInstructionMetadata@ actionInstructionMetadata = this.addScopedAction("Set" + name, fullname, StringBuilder().jinit_StringBuilder().append(GDBehaviorMetadata::COMPARE_).append(descriptionSubject).append(this.commonSeps_GDBehaviorMetadata.PERIOD).toString(), sentenceName, group, icon, icon);
        return GDMultipleInstructionMetadata().jinit_GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }
    

    string getName()
    {
        return this.behavior.type;
    }
}

namespace GDBehaviorMetadata
{
    const string RETURN_ = "Return ";
    const string COMPARE_ = "Compare ";
}

