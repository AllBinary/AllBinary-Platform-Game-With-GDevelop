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

type GDParameterMetadata struct {
    Type string
    SupplementaryInformation string
    Optional bool
    Description string
    CodeOnly bool
    LongDescription string
    DefaultValue string
    Name string
}


func (this *GDParameterMetadata) initFields() {
    
    
    
    
    
    this.LongDescription = StringUtil_GetInstance().EMPTY_STRING
    this.DefaultValue = StringUtil_GetInstance().EMPTY_STRING
    this.Name = StringUtil_GetInstance().EMPTY_STRING
}


func NewGDParameterMetadata(type_ string, supplementaryInformation string, optional bool, description string, codeOnly bool) *GDParameterMetadata {
    this := &GDParameterMetadata{}
    this.initFields()
        this.Type = type_
        this.SupplementaryInformation = supplementaryInformation
        this.Optional = optional
        this.Description = description
        this.CodeOnly = codeOnly
    return this
}


func (this *GDParameterMetadata) SetLongDescription(longDescription string) *GDParameterMetadata {
        this.LongDescription = longDescription
        return this
}


func (this *GDParameterMetadata) SetDefaultValue(defaultValue string) *GDParameterMetadata {
        this.DefaultValue = defaultValue
        return this
}

