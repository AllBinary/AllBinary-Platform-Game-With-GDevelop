/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDBehaviorMetadata struct {
    CommonSeps *CommonSeps
    ParameterFactory *GDParameterFactory
    ExtensionNamespace string
    Aname string
    Fullname string
    DefaultName string
    Description string
    Group string
    Icon24x24 string
    ClassName string
    Behavior *GDProjectBehavior
    BehaviorsSharedData *GDProjectBehaviorsSharedData
    ConditionInstructionMetadataList IBasicArrayList
    ActionInstructionMetadataList IBasicArrayList
    NameToConditionInstructionMetadataMap *ABHashMap[string, *GDInstructionMetadata]
    NameToActionInstructionMetadataMap *ABHashMap[string, *GDInstructionMetadata]
    NameToExpressionMetadataMap *ABHashMap[string, *GDExpressionMetadata]
    NameToStrExpressionMetadataMap *ABHashMap[string, *GDExpressionMetadata]
}

var GDBehaviorMetadata_RETURN_ string = "Return "
var GDBehaviorMetadata_COMPARE_ string = "Compare "

func (this *GDBehaviorMetadata) initFields() {
    this.CommonSeps = CommonSeps_GetInstance()
    this.ParameterFactory = GDParameterFactory_GetInstance()
    
    
    
    
    
    
    
    
    
    
    this.ConditionInstructionMetadataList = NewBasicArrayListD()
    this.ActionInstructionMetadataList = NewBasicArrayListD()
    this.NameToConditionInstructionMetadataMap = NewABHashMap[string, *GDInstructionMetadata]()
    this.NameToActionInstructionMetadataMap = NewABHashMap[string, *GDInstructionMetadata]()
    this.NameToExpressionMetadataMap = NewABHashMap[string, *GDExpressionMetadata]()
    this.NameToStrExpressionMetadataMap = NewABHashMap[string, *GDExpressionMetadata]()
}


func NewGDBehaviorMetadata(extensionNamespace string, name string, fullname string, defaultName string, description string, group string, icon24x24 string, className string, behavior *GDProjectBehavior, behaviorsSharedData *GDProjectBehaviorsSharedData) *GDBehaviorMetadata {
    this := &GDBehaviorMetadata{}
    this.initFields()
        this.ExtensionNamespace = extensionNamespace
        this.Aname = name
        this.Fullname = fullname
        this.DefaultName = defaultName
        this.Description = description
        this.Group = group
        this.Icon24x24 = icon24x24
        this.ClassName = className
        this.Behavior = behavior
        this.BehaviorsSharedData = behaviorsSharedData
    return this
}


func (this *GDBehaviorMetadata) AddCondition(name string, fullname string, description string, sentence string, group string, icon string, smallicon string) *GDInstructionMetadata {
        var nameWithNamespace string = func() string { if (len(this.ExtensionNamespace) == 0) { return name }; return this.ExtensionNamespace + name }(); _ = nameWithNamespace
        var instructionMetadata *GDInstructionMetadata = NewGDInstructionMetadata(this.ExtensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); _ = instructionMetadata
        this.ConditionInstructionMetadataList.Add(instructionMetadata)
        return instructionMetadata
}


func (this *GDBehaviorMetadata) AddAction(name string, fullname string, description string, sentence string, group string, icon string, smallicon string) *GDInstructionMetadata {
        var nameWithNamespace string = func() string { if (len(this.ExtensionNamespace) == 0) { return name }; return this.ExtensionNamespace + name }(); _ = nameWithNamespace
        var instructionMetadata *GDInstructionMetadata = NewGDInstructionMetadata(this.ExtensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); _ = instructionMetadata
        this.ActionInstructionMetadataList.Add(instructionMetadata)
        return instructionMetadata
}


func (this *GDBehaviorMetadata) AddScopedCondition(name string, fullname string, description string, sentence string, group string, icon string, smallicon string) *GDInstructionMetadata {
        var nameWithNamespace string = Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, this.GetName()), GDPlatformExtension_GetInstance().NAMESPACE_SEP), name).String(); _ = nameWithNamespace
        var instructionMetadata *GDInstructionMetadata = NewGDInstructionMetadata(this.ExtensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); _ = instructionMetadata
        this.NameToConditionInstructionMetadataMap.Put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
}


func (this *GDBehaviorMetadata) AddScopedAction(name string, fullname string, description string, sentence string, group string, icon string, smallicon string) *GDInstructionMetadata {
        var nameWithNamespace string = Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, this.GetName()), GDPlatformExtension_GetInstance().NAMESPACE_SEP), name).String(); _ = nameWithNamespace
        var instructionMetadata *GDInstructionMetadata = NewGDInstructionMetadata(this.ExtensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); _ = instructionMetadata
        this.NameToActionInstructionMetadataMap.Put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
}


func (this *GDBehaviorMetadata) AddExpression(name string, fullname string, description string, group string, smallicon string) *GDExpressionMetadata {
        var expressionMetadata *GDExpressionMetadata = NewGDExpressionMetadata(this.ParameterFactory.NUMBER, this.ExtensionNamespace, name, fullname, description, group, smallicon); _ = expressionMetadata
        this.NameToExpressionMetadataMap.Put(name, expressionMetadata)
        return expressionMetadata
}


func (this *GDBehaviorMetadata) AddStrExpression(name string, fullname string, description string, group string, smallicon string) *GDExpressionMetadata {
        var expressionMetadata *GDExpressionMetadata = NewGDExpressionMetadata(this.ParameterFactory.STRING, this.ExtensionNamespace, name, fullname, description, group, smallicon); _ = expressionMetadata
        this.NameToStrExpressionMetadataMap.Put(name, expressionMetadata)
        return expressionMetadata
}


func (this *GDBehaviorMetadata) AddExpressionAndConditionAndAction(type_ string, name string, fullname string, descriptionSubject string, sentenceName string, group string, icon string) *GDMultipleInstructionMetadata {
        var expression *GDExpressionMetadata = func() *GDExpressionMetadata { if (type_ == this.ParameterFactory.NUMBER) { return this.AddExpression(name, fullname, Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, GDBehaviorMetadata_RETURN_), descriptionSubject), this.CommonSeps.PERIOD).String(), group, icon) }; return this.AddStrExpression(name, fullname, Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, GDBehaviorMetadata_RETURN_), descriptionSubject), this.CommonSeps.PERIOD).String(), group, icon) }(); _ = expression
        var conditionInstructionMetadata *GDInstructionMetadata = this.AddScopedCondition(name, fullname, Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, GDBehaviorMetadata_COMPARE_), descriptionSubject), this.CommonSeps.PERIOD).String(), sentenceName, group, icon, icon); _ = conditionInstructionMetadata
        var actionInstructionMetadata *GDInstructionMetadata = this.AddScopedAction("Set" + name, fullname, Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(&strings.Builder{}, GDBehaviorMetadata_COMPARE_), descriptionSubject), this.CommonSeps.PERIOD).String(), sentenceName, group, icon, icon); _ = actionInstructionMetadata
        return NewGDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata)
}


func (this *GDBehaviorMetadata) GetName() string {
        return this.Behavior.Type
}

