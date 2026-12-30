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

type GDInstructionMetadata struct {
    ParameterFactory *GDParameterFactory
    CommonSeps *CommonSeps
    StringUtil *StringUtil
    Name string
    Fullname string
    Description string
    Sentence string
    Group string
    Icon string
    SmallIcon string
    ExtensionNamespace string
    HelpPath string
    CanHaveSubInstructions bool
    IsPrivate bool
    ObjectInstruction bool
    BehaviorInstruction bool
    CodeExtraInformation *GDExtraInformation
    ParameterList IBasicArrayList
    Hidden bool
    UsageComplexity int
}

var GDInstructionMetadata__PARAM string = "_PARAM"
var GDInstructionMetadata__OF_PARAM0_ string = " of _PARAM0_ "

func (this *GDInstructionMetadata) initFields() {
    this.ParameterFactory = GDParameterFactory_GetInstance()
    this.CommonSeps = CommonSeps_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.CodeExtraInformation = NewGDExtraInformation()
    this.ParameterList = NewBasicArrayListD()
    
    this.UsageComplexity = 5
}


func NewGDInstructionMetadata(extensionNamespace string, name string, fullname string, description string, sentence string, group string, icon string, smallIcon string) *GDInstructionMetadata {
    this := &GDInstructionMetadata{}
    this.initFields()
        this.ExtensionNamespace = extensionNamespace
        this.Name = name
        this.Fullname = fullname
        this.Description = description
        this.Sentence = sentence
        this.Group = group
        this.Icon = icon
        this.SmallIcon = smallIcon
        this.HelpPath = this.StringUtil.EMPTY_STRING
        this.CanHaveSubInstructions = false
        this.Hidden = false
        this.IsPrivate = false
        this.ObjectInstruction = false
        this.BehaviorInstruction = false
    return this
}


func (this *GDInstructionMetadata) AddParameter(type_ string, description string, optionalObjectType string, parameterIsOptional bool) *GDInstructionMetadata {
        var supplementaryInformation string = func() string { if (this.ParameterFactory.IsObject(type_) || this.ParameterFactory.IsBehavior(type_)) { return (func() string { if (len(optionalObjectType) == 0) { return this.StringUtil.EMPTY_STRING }; return this.ExtensionNamespace + optionalObjectType }()) }; return optionalObjectType }(); _ = supplementaryInformation
        var parameterMetadata *GDParameterMetadata = NewGDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false); _ = parameterMetadata
        this.ParameterList.Add(parameterMetadata)
        return this
}


func (this *GDInstructionMetadata) AddCodeOnlyParameter(type_ string, supplementaryInformation string) *GDInstructionMetadata {
        var parameterMetadata *GDParameterMetadata = NewGDParameterMetadata(type_, supplementaryInformation, false, this.StringUtil.EMPTY_STRING, false); _ = parameterMetadata
        this.ParameterList.Add(parameterMetadata)
        return this
}


func (this *GDInstructionMetadata) UseStandardRelationalOperatorParameters(type_ string) *GDInstructionMetadata {
        this.CodeExtraInformation.SetManipulatedType(type_)
        this.AddParameter(this.ParameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil_GetInstance().NULL_STRING, false)
        this.AddParameter(func() any { if type_ == this.ParameterFactory.NUMBER { return this.ParameterFactory.EXPRESSION }; return type_ }(), "Value to compare", StringUtil_GetInstance().NULL_STRING, false)
        var operatorParamIndex int = this.ParameterList.Size() - 2; _ = operatorParamIndex
        var valueParamIndex int = this.ParameterList.Size() - 1; _ = valueParamIndex
        if this.ObjectInstruction || this.BehaviorInstruction {
            var stringBuilder *strings.Builder = &strings.Builder{}; _ = stringBuilder
            Java_StringBuilderAppend(stringBuilder, this.Sentence)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__OF_PARAM0_)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, operatorParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.SPACE)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, valueParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            this.Sentence = stringBuilder.String()
        } else {
            var stringBuilder *strings.Builder = &strings.Builder{}; _ = stringBuilder
            Java_StringBuilderAppend(stringBuilder, this.Sentence)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.SPACE)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, operatorParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.SPACE)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, valueParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            this.Sentence = stringBuilder.String()
        }
        return this
}


func (this *GDInstructionMetadata) SetParameterLongDescription(longDescription string) *GDInstructionMetadata {
        if this.ParameterList.Size() > 0 {
            var gdParameterMetadata *GDParameterMetadata = func() *GDParameterMetadata { value := any(this.ParameterList.Get(this.ParameterList.Size() - 1)); if value == nil { var zero *GDParameterMetadata; return zero }; return value.(*GDParameterMetadata) }(); _ = gdParameterMetadata
            gdParameterMetadata.SetLongDescription(longDescription)
        }
        return this
}


func (this *GDInstructionMetadata) SetDefaultValue(defaultValue string) *GDInstructionMetadata {
        if this.ParameterList.Size() > 0 {
            var gdParameterMetadata *GDParameterMetadata = func() *GDParameterMetadata { value := any(this.ParameterList.Get(this.ParameterList.Size() - 1)); if value == nil { var zero *GDParameterMetadata; return zero }; return value.(*GDParameterMetadata) }(); _ = gdParameterMetadata
            gdParameterMetadata.SetDefaultValue(defaultValue)
        }
        return this
}


func (this *GDInstructionMetadata) SetHidden() *GDInstructionMetadata {
        this.Hidden = true
        return this
}


func (this *GDInstructionMetadata) UseStandardOperatorParameters(type_ string) *GDInstructionMetadata {
        this.CodeExtraInformation.SetManipulatedType(type_)
        this.AddParameter(this.ParameterFactory.OPERATOR, "Modification's sign", StringUtil_GetInstance().NULL_STRING, false)
        this.AddParameter(func() any { if type_ == this.ParameterFactory.NUMBER { return this.ParameterFactory.EXPRESSION }; return type_ }(), "Value", StringUtil_GetInstance().NULL_STRING, false)
        var operatorParamIndex int = this.ParameterList.Size() - 2; _ = operatorParamIndex
        var valueParamIndex int = this.ParameterList.Size() - 1; _ = valueParamIndex
        if this.ObjectInstruction || this.BehaviorInstruction {
            var stringBuilder *strings.Builder = &strings.Builder{}; _ = stringBuilder
            Java_StringBuilderAppend(stringBuilder, "Change ")
            Java_StringBuilderAppend(stringBuilder, this.Sentence)
            Java_StringBuilderAppend(stringBuilder, " of _PARAM0_: ")
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, operatorParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.SPACE)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, valueParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            this.Sentence = stringBuilder.String()
        } else {
            var stringBuilder *strings.Builder = &strings.Builder{}; _ = stringBuilder
            Java_StringBuilderAppend(stringBuilder, "Change ")
            Java_StringBuilderAppend(stringBuilder, this.Sentence)
            Java_StringBuilderAppend(stringBuilder, ": ")
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, operatorParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.SPACE)
            Java_StringBuilderAppend(stringBuilder, GDInstructionMetadata__PARAM)
            Java_StringBuilderAppend(stringBuilder, valueParamIndex)
            Java_StringBuilderAppend(stringBuilder, this.CommonSeps.UNDERSCORE)
            this.Sentence = stringBuilder.String()
        }
        return this
}


func (this *GDInstructionMetadata) MarkAsSimple() *GDInstructionMetadata {
        this.UsageComplexity = 2
        return this
}


func (this *GDInstructionMetadata) MarkAsAdvanced() *GDInstructionMetadata {
        this.UsageComplexity = 7
        return this
}


func (this *GDInstructionMetadata) MarkAsComplex() *GDInstructionMetadata {
        this.UsageComplexity = 9
        return this
}

