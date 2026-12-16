/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata;

import jall;
static import org_allbinary_gdevelop_extensions_GDPlatformExtension;
static import org_allbinary_gdevelop_project_GDProjectBehavior;
static import org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_ABHashMap;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDMultipleInstructionMetadata;

class GDBehaviorMetadata : JObjectBase
{
    alias GDPlatformExtension = org_allbinary_gdevelop_extensions_GDPlatformExtension.GDPlatformExtension;
    alias GDProjectBehavior = org_allbinary_gdevelop_project_GDProjectBehavior.GDProjectBehavior;
    alias GDProjectBehaviorsSharedData = org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ABHashMap = org_allbinary_util_ABHashMap.ABHashMap;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDParameterFactory = org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory.GDParameterFactory;
    alias GDInstructionMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata.GDInstructionMetadata;
    alias GDExpressionMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata.GDExpressionMetadata;
    alias GDMultipleInstructionMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDMultipleInstructionMetadata.GDMultipleInstructionMetadata;
    private CommonSeps commonSeps;
    private GDParameterFactory parameterFactory;
    string extensionNamespace;
    string aname;
    string fullname;
    string defaultName;
    string description;
    string group;
    string icon24x24;
    string className;
    GDProjectBehavior behavior;
    GDProjectBehaviorsSharedData behaviorsSharedData;
    BasicArrayList conditionInstructionMetadataList;
    BasicArrayList actionInstructionMetadataList;
    private ABHashMap nameToConditionInstructionMetadataMap;
    private ABHashMap nameToActionInstructionMetadataMap;
    private ABHashMap nameToExpressionMetadataMap;
    private ABHashMap nameToStrExpressionMetadataMap;
    enum string RETURN_ = "Return ";
    enum string COMPARE_ = "Compare ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDBehaviorMetadata()
{
    this.commonSeps = CommonSeps.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    this.conditionInstructionMetadataList = new BasicArrayListD();
    this.actionInstructionMetadataList = new BasicArrayListD();
    this.nameToConditionInstructionMetadataMap = new ABHashMap();
    this.nameToActionInstructionMetadataMap = new ABHashMap();
    this.nameToExpressionMetadataMap = new ABHashMap();
    this.nameToStrExpressionMetadataMap = new ABHashMap();
}
    

    this(string extensionNamespace, string name, string fullname, string defaultName, string description, string group, string icon24x24, string className, GDProjectBehavior behavior, GDProjectBehaviorsSharedData behaviorsSharedData)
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
        this.behavior = behavior;
        this.behaviorsSharedData = behaviorsSharedData;
    }
    

    GDInstructionMetadata addCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = (jstring_isEmpty(this.extensionNamespace) ? name : this.extensionNamespace ~ name);
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = (jstring_isEmpty(this.extensionNamespace) ? name : this.extensionNamespace ~ name);
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addScopedCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = jstr(new StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name));
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addScopedAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = jstr(new StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name));
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    GDExpressionMetadata addExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata expressionMetadata = new GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }
    

    GDExpressionMetadata addStrExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata expressionMetadata = new GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }
    

    GDMultipleInstructionMetadata addExpressionAndConditionAndAction(string type, string name, string fullname, string descriptionSubject, string sentenceName, string group, string icon)
    {
        GDExpressionMetadata expression = ((type is this.parameterFactory.NUMBER) ? this.addExpression(name, fullname, jstr(new StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD)), group, icon) : this.addStrExpression(name, fullname, jstr(new StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD)), group, icon));
        GDInstructionMetadata conditionInstructionMetadata = this.addScopedCondition(name, fullname, jstr(new StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD)), sentenceName, group, icon, icon);
        GDInstructionMetadata actionInstructionMetadata = this.addScopedAction("Set" ~ name, fullname, jstr(new StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD)), sentenceName, group, icon, icon);
        return new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }
    

    private string getName()
    {
        return this.behavior.type;
    }
}

