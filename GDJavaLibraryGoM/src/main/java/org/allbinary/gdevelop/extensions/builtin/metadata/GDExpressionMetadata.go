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

type GDExpressionMetadata struct {
    StringUtil *StringUtil
    ParameterFactory *GDParameterFactory
    ReturnType string
    Fullname string
    Description string
    Group string
    SmallIconFilename string
    ExtensionNamespace string
    IsPrivate bool
    ParameterMetadataList IBasicArrayList
    Shown bool
    HelpPath string
}


func (this *GDExpressionMetadata) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.ParameterFactory = GDParameterFactory_GetInstance()
    
    
    
    
    
    
    
    this.ParameterMetadataList = NewBasicArrayListD()
    
    this.HelpPath = StringUtil_GetInstance().EMPTY_STRING
}


func NewGDExpressionMetadata(returnType string, extensionNamespace string, name string, fullname string, description string, group string, smallicon string) *GDExpressionMetadata {
    this := &GDExpressionMetadata{}
    this.initFields()
        this.ReturnType = returnType
        this.ExtensionNamespace = extensionNamespace
        this.Fullname = fullname
        this.Description = description
        this.Group = group
        this.Shown = true
        this.SmallIconFilename = smallicon
        this.IsPrivate = false
    return this
}


func (this *GDExpressionMetadata) AddParameter(type_ string, description string, optionalObjectType string, parameterIsOptional bool) *GDExpressionMetadata {
        var supplementaryInformation string = func() string { if (this.ParameterFactory.IsObject(type_) || this.ParameterFactory.IsBehavior(type_)) { return (func() string { if (len(optionalObjectType) == 0) { return this.StringUtil.EMPTY_STRING }; return this.ExtensionNamespace + optionalObjectType }()) }; return optionalObjectType }(); _ = supplementaryInformation
        var parameterMetadata *GDParameterMetadata = NewGDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false); _ = parameterMetadata
        this.ParameterMetadataList.Add(parameterMetadata)
        return this
}


func (this *GDExpressionMetadata) AddCodeOnlyParameter(type_ string, supplementaryInformation string) *GDExpressionMetadata {
        var parameterMetadata *GDParameterMetadata = NewGDParameterMetadata(type_, supplementaryInformation, false, this.StringUtil.EMPTY_STRING, true); _ = parameterMetadata
        this.ParameterMetadataList.Add(parameterMetadata)
        return this
}


func (this *GDExpressionMetadata) SetHidden() *GDExpressionMetadata {
        this.Shown = false
        return this
}

