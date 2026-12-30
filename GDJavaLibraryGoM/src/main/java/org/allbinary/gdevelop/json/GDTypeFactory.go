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

type GDTypeFactory struct {
    STRING string
    NUMBER string
    BOOLEAN string
    STRUCTURE string
    ARRAY string
}

var GDTypeFactory_Instance *GDTypeFactory = NewGDTypeFactory()

func (this *GDTypeFactory) initFields() {
    this.STRING = "String"
    this.NUMBER = "Number"
    this.BOOLEAN = "Boolean"
    this.STRUCTURE = "Structure"
    this.ARRAY = "Array"
}

func NewGDTypeFactory() *GDTypeFactory {
    this := &GDTypeFactory{}
    this.initFields()
    return this
}


func GDTypeFactory_GetInstance() *GDTypeFactory {
        return GDTypeFactory_Instance
}


func (this *GDTypeFactory) Get(type_ string) string {
        if strings.Compare(this.STRING, type_) == 0 {
            return this.STRING
        } else if strings.Compare(this.NUMBER, type_) == 0 {
            return this.NUMBER
        } else if strings.Compare(this.BOOLEAN, type_) == 0 {
            return this.BOOLEAN
        } else if strings.Compare(this.STRUCTURE, type_) == 0 {
            return this.STRUCTURE
        } else if strings.Compare(this.ARRAY, type_) == 0 {
            return this.ARRAY
        }
        return StringUtil_GetInstance().NULL_STRING
}


func (this *GDTypeFactory) IsPrimitive(type_ string) bool {
        if this.STRING == type_ {
            return true
        } else if this.NUMBER == type_ {
            return true
        } else if this.BOOLEAN == type_ {
            return true
        }
        return false
}

