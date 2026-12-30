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

type GDMultipleInstructionMetadata struct {
    Expression *GDExpressionMetadata
    ConditionInstructionMetadata *GDInstructionMetadata
    ActionInstructionMetadata *GDInstructionMetadata
}


func (this *GDMultipleInstructionMetadata) initFields() {
    
    
    
}


func NewGDMultipleInstructionMetadata(expression *GDExpressionMetadata, conditionInstructionMetadata *GDInstructionMetadata, actionInstructionMetadata *GDInstructionMetadata) *GDMultipleInstructionMetadata {
    this := &GDMultipleInstructionMetadata{}
    this.initFields()
        this.Expression = expression
        this.ConditionInstructionMetadata = conditionInstructionMetadata
        this.ActionInstructionMetadata = actionInstructionMetadata
    return this
}


func (this *GDMultipleInstructionMetadata) AddParameter(type_ string, label string, optionalObjectType string, parameterIsOptional bool) *GDMultipleInstructionMetadata {
        this.Expression.AddParameter(type_, label, optionalObjectType, parameterIsOptional)
        this.ConditionInstructionMetadata.AddParameter(type_, label, optionalObjectType, parameterIsOptional)
        this.ActionInstructionMetadata.AddParameter(type_, label, optionalObjectType, parameterIsOptional)
        return this
}


func (this *GDMultipleInstructionMetadata) UseStandardParameters(type_ string) *GDMultipleInstructionMetadata {
        this.ConditionInstructionMetadata.UseStandardRelationalOperatorParameters(type_)
        this.ActionInstructionMetadata.UseStandardOperatorParameters(type_)
        return this
}

