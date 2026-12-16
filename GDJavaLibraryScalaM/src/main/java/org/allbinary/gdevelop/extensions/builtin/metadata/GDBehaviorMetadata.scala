/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata

import _root_.org.allbinary.gdevelop.extensions.GDPlatformExtension
import _root_.org.allbinary.gdevelop.project.GDProjectBehavior
import _root_.org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.util.ABHashMap
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDBehaviorMetadata(param_extensionNamespace : String, param_name : String, param_fullname : String, param_defaultName : String, param_description : String, param_group : String, param_icon24x24 : String, param_className : String, param_behavior : GDProjectBehavior, param_behaviorsSharedData : GDProjectBehaviorsSharedData) {
    import _root_.org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata.{*}

    private val commonSeps : CommonSeps = CommonSeps.getInstance()

    private val parameterFactory : GDParameterFactory = GDParameterFactory.getInstance()

    var extensionNamespace : String = scala.compiletime.uninitialized

    var aname : String = scala.compiletime.uninitialized

    var fullname : String = scala.compiletime.uninitialized

    var defaultName : String = scala.compiletime.uninitialized

    var description : String = scala.compiletime.uninitialized

    var group : String = scala.compiletime.uninitialized

    var icon24x24 : String = scala.compiletime.uninitialized

    var className : String = scala.compiletime.uninitialized

    var behavior : GDProjectBehavior = scala.compiletime.uninitialized

    var behaviorsSharedData : GDProjectBehaviorsSharedData = scala.compiletime.uninitialized

    val conditionInstructionMetadataList : BasicArrayList = new BasicArrayListD()

    val actionInstructionMetadataList : BasicArrayList = new BasicArrayListD()

    private val nameToConditionInstructionMetadataMap : ABHashMap[String, GDInstructionMetadata] = new ABHashMap[String, GDInstructionMetadata]()

    private val nameToActionInstructionMetadataMap : ABHashMap[String, GDInstructionMetadata] = new ABHashMap[String, GDInstructionMetadata]()

    private val nameToExpressionMetadataMap : ABHashMap[String, GDExpressionMetadata] = new ABHashMap[String, GDExpressionMetadata]()

    private val nameToStrExpressionMetadataMap : ABHashMap[String, GDExpressionMetadata] = new ABHashMap[String, GDExpressionMetadata]()

    //Constructor
    {
        val extensionNamespace : String = param_extensionNamespace
        val name : String = param_name
        val fullname : String = param_fullname
        val defaultName : String = param_defaultName
        val description : String = param_description
        val group : String = param_group
        val icon24x24 : String = param_icon24x24
        val className : String = param_className
        val behavior : GDProjectBehavior = param_behavior
        val behaviorsSharedData : GDProjectBehaviorsSharedData = param_behaviorsSharedData
        this.extensionNamespace = extensionNamespace
        this.aname = name
        this.fullname = fullname
        this.defaultName = defaultName
        this.description = description
        this.group = group
        this.icon24x24 = icon24x24
        this.className = className
        this.behavior = behavior
        this.behaviorsSharedData = behaviorsSharedData
    }

    def addCondition(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata = {
        val nameWithNamespace : String = (if (this.extensionNamespace.isEmpty()) name else this.extensionNamespace + name)
        val instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        //instructionMetadata.setIsBehaviorInstruction();
        this.conditionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    }

    def addAction(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata = {
        val nameWithNamespace : String = (if (this.extensionNamespace.isEmpty()) name else this.extensionNamespace + name)
        val instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        //instructionMetadata.setIsBehaviorInstruction();
        this.actionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    }

    def addScopedCondition(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata = {
        val nameWithNamespace : String = new _root_.java.lang.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).toString()
        val instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        //instructionMetadata.SetIsBehaviorInstruction();
        this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    }

    def addScopedAction(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata = {
        val nameWithNamespace : String = new _root_.java.lang.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).toString()
        val instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        //.SetIsBehaviorInstruction();
        this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    }

    def addExpression(name : String, fullname : String, description : String, group : String, smallicon : String) : GDExpressionMetadata = {
        val expressionMetadata : GDExpressionMetadata = new GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon)
        //.SetHelpPath(GetHelpPath());
        this.nameToExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    }

    def addStrExpression(name : String, fullname : String, description : String, group : String, smallicon : String) : GDExpressionMetadata = {
        val expressionMetadata : GDExpressionMetadata = new GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon)
        //.SetHelpPath(GetHelpPath());
        this.nameToStrExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    }

    def addExpressionAndConditionAndAction(`type` : String, name : String, fullname : String, descriptionSubject : String, sentenceName : String, group : String, icon : String) : GDMultipleInstructionMetadata = {
        val expression : GDExpressionMetadata = (if ((`type` eq this.parameterFactory.NUMBER)) this.addExpression(name, fullname, new _root_.java.lang.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), group, icon) else this.addStrExpression(name, fullname, new _root_.java.lang.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), group, icon))
        val conditionInstructionMetadata : GDInstructionMetadata = this.addScopedCondition(name, fullname, new _root_.java.lang.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), sentenceName, group, icon, icon)
        val actionInstructionMetadata : GDInstructionMetadata = this.addScopedAction("Set" + name, fullname, new _root_.java.lang.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), sentenceName, group, icon, icon)
        return new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata)
    }

    /*  //gd::ExpressionMetadata& BehaviorMetadata::AddStrExpression(  gd::MultipleInstructionMetadata BehaviorMetadata::AddExpressionAndCondition(     final String type,     final String name,     final String fullname,     final String descriptionSubject,     final String sentenceName,     final String group,     final String icon) {   gd::String expressionDescriptionTemplate = "Return <subject>.");   auto& expression =       type == this.parameterFactory.NUMBER           ? AddExpression(name,                           fullname,                           expressionDescriptionTemplate.FindAndReplace(                               "<subject>", descriptionSubject),                           group,                           icon)           : AddStrExpression(name,                              fullname,                              expressionDescriptionTemplate.FindAndReplace(                                  "<subject>", descriptionSubject),                              group,                              icon);    gd::String conditionDescriptionTemplate = "Compare <subject>.");   auto& condition =       AddScopedCondition(name,                          fullname,                          conditionDescriptionTemplate.FindAndReplace(                              "<subject>", descriptionSubject),                          sentenceName,                          group,                          icon,                          icon);    return MultipleInstructionMetadata::WithExpressionAndCondition(expression,                                                                  condition); }  //AddExpressionAndConditionAndAction(  #if defined(GD_IDE_ONLY) gd::InstructionMetadata& BehaviorMetadata::AddDuplicatedAction(     final String newActionName, final String copiedActionName) {   gd::String newNameWithNamespace = extensionNamespace + newActionName;   gd::String copiedNameWithNamespace = extensionNamespace + copiedActionName;    auto copiedAction = actionsInfos.find(copiedNameWithNamespace);   if (copiedAction == actionsInfos.end()) {     gd::LogWarning("Could not find an action with name " +                    copiedNameWithNamespace + " to copy.");   } else {     actionsInfos[newNameWithNamespace] = copiedAction->second;   }    return actionsInfos[newNameWithNamespace]; }  gd::InstructionMetadata& BehaviorMetadata::AddDuplicatedCondition(     final String newConditionName, final String copiedConditionName) {   gd::String newNameWithNamespace = extensionNamespace + newConditionName;   gd::String copiedNameWithNamespace = extensionNamespace + copiedConditionName;    auto copiedCondition = conditionsInfos.find(copiedNameWithNamespace);   if (copiedCondition == conditionsInfos.end()) {     gd::LogWarning("Could not find a condition with name " +                    copiedNameWithNamespace + " to copy.");   } else {     conditionsInfos[newNameWithNamespace] = copiedCondition->second;   }    return conditionsInfos[newNameWithNamespace]; }  gd::ExpressionMetadata& BehaviorMetadata::AddDuplicatedExpression(     final String newExpressionName,     final String copiedExpressionName) {   gd::String newNameWithNamespace = extensionNamespace + newExpressionName;   gd::String copiedNameWithNamespace =       extensionNamespace + copiedExpressionName;    auto copiedExpression = expressionsInfos.find(copiedNameWithNamespace);   if (copiedExpression == expressionsInfos.end()) {     gd::LogWarning("Could not find an expression with name " +                    copiedNameWithNamespace + " to copy.");   } else {     expressionsInfos[newNameWithNamespace] = copiedExpression->second;   }    return expressionsInfos[newNameWithNamespace]; }  gd::ExpressionMetadata& BehaviorMetadata::AddDuplicatedStrExpression(     final String newExpressionName,     final String copiedExpressionName) {   gd::String newNameWithNamespace = extensionNamespace + newExpressionName;   gd::String copiedNameWithNamespace =       extensionNamespace + copiedExpressionName;    auto copiedExpression = strExpressionsInfos.find(copiedNameWithNamespace);   if (copiedExpression == strExpressionsInfos.end()) {     gd::LogWarning("Could not find a string expression with name " +                    copiedNameWithNamespace + " to copy.");   } else {     strExpressionsInfos[newNameWithNamespace] = copiedExpression->second;   }    return strExpressionsInfos[newNameWithNamespace]; } #endif  BehaviorMetadata& BehaviorMetadata::SetFullName(final String fullname_) { #if defined(GD_IDE_ONLY)   fullname = fullname_; #endif   return *this; } BehaviorMetadata& BehaviorMetadata::SetDefaultName(     final String defaultName_) { #if defined(GD_IDE_ONLY)   defaultName = defaultName_; #endif   return *this; } BehaviorMetadata& BehaviorMetadata::SetDescription(     final String description_) { #if defined(GD_IDE_ONLY)   description = description_; #endif   return *this; } BehaviorMetadata& BehaviorMetadata::SetGroup(final String group_) { #if defined(GD_IDE_ONLY)   group = group_; #endif   return *this; } BehaviorMetadata& BehaviorMetadata::SetIncludeFile(     final String includeFile) { #if defined(GD_IDE_ONLY)   includeFiles.clear();   includeFiles.push_back(includeFile); #endif   return *this; } BehaviorMetadata& BehaviorMetadata::AddIncludeFile(     final String includeFile) { #if defined(GD_IDE_ONLY)   if (std::find(includeFiles.begin(), includeFiles.end(), includeFile) ==       includeFiles.end())     includeFiles.push_back(includeFile); #endif   return *this; }          */
    private def getName() : String = {
        return this.behavior.`type`
    }

}

object GDBehaviorMetadata {
    private val RETURN_ : String = "Return "

    private val COMPARE_ : String = "Compare "

}


