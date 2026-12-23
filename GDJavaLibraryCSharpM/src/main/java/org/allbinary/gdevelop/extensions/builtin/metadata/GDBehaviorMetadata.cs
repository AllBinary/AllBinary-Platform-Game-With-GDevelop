/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDPlatformExtension = org.allbinary.gdevelop.extensions.GDPlatformExtension;
using GDProjectBehavior = org.allbinary.gdevelop.project.GDProjectBehavior;
using GDProjectBehaviorsSharedData = org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData;
using CommonSeps = org.allbinary.@string.CommonSeps;
using org.allbinary.util;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDBehaviorMetadata
{
    private const string RETURN_ = "Return ";
    private const string COMPARE_ = "Compare ";
    private readonly CommonSeps commonSeps = CommonSeps.getInstance();
    private readonly GDParameterFactory parameterFactory = GDParameterFactory.getInstance();
    public readonly string extensionNamespace;
    public readonly string aname;
    public readonly string fullname;
    public readonly string defaultName;
    public readonly string description;
    public readonly string group;
    public readonly string icon24x24;
    public readonly string className;
    public readonly GDProjectBehavior behavior;
    public readonly GDProjectBehaviorsSharedData behaviorsSharedData;
    public readonly BasicArrayList conditionInstructionMetadataList = new BasicArrayListD();
    public readonly BasicArrayList actionInstructionMetadataList = new BasicArrayListD();
    private readonly ABHashMap<string, GDInstructionMetadata> nameToConditionInstructionMetadataMap = new ABHashMap<string, GDInstructionMetadata>();
    private readonly ABHashMap<string, GDInstructionMetadata> nameToActionInstructionMetadataMap = new ABHashMap<string, GDInstructionMetadata>();
    private readonly ABHashMap<string, GDExpressionMetadata> nameToExpressionMetadataMap = new ABHashMap<string, GDExpressionMetadata>();
    private readonly ABHashMap<string, GDExpressionMetadata> nameToStrExpressionMetadataMap = new ABHashMap<string, GDExpressionMetadata>();
    public GDBehaviorMetadata(string extensionNamespace, string name, string fullname, string defaultName, string description, string group, string icon24x24, string className, GDProjectBehavior behavior, GDProjectBehaviorsSharedData behaviorsSharedData)
    {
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

    public virtual GDInstructionMetadata addCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = ((this.extensionNamespace.Length == 0) ? name : JavaText.of(this.extensionNamespace) + JavaText.of(name));
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }

    public virtual GDInstructionMetadata addAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = ((this.extensionNamespace.Length == 0) ? name : JavaText.of(this.extensionNamespace) + JavaText.of(name));
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }

    public virtual GDInstructionMetadata addScopedCondition(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = new System.Text.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).ToString();
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }

    public virtual GDInstructionMetadata addScopedAction(string name, string fullname, string description, string sentence, string group, string icon, string smallicon)
    {
        string nameWithNamespace = new System.Text.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).ToString();
        GDInstructionMetadata instructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }

    public virtual GDExpressionMetadata addExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata expressionMetadata = new GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }

    public virtual GDExpressionMetadata addStrExpression(string name, string fullname, string description, string group, string smallicon)
    {
        GDExpressionMetadata expressionMetadata = new GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }

    public virtual GDMultipleInstructionMetadata addExpressionAndConditionAndAction(string type, string name, string fullname, string descriptionSubject, string sentenceName, string group, string icon)
    {
        GDExpressionMetadata expression = ((type == this.parameterFactory.NUMBER) ? this.addExpression(name, fullname, new System.Text.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), group, icon) : this.addStrExpression(name, fullname, new System.Text.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), group, icon));
        GDInstructionMetadata conditionInstructionMetadata = this.addScopedCondition(name, fullname, new System.Text.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), sentenceName, group, icon, icon);
        GDInstructionMetadata actionInstructionMetadata = this.addScopedAction("Set" + JavaText.of(name), fullname, new System.Text.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).ToString(), sentenceName, group, icon, icon);
        return new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }

    private string getName()
    {
        return this.behavior.type;
    }

}

