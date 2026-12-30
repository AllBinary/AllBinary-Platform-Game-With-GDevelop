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

type GDEventTypeFactory struct {
    COMMENT string
    FOR_EACH string
    FOR_EACH_CHILD string
    GROUP string
    LINK string
    REPEAT string
    STANDARD string
    WHILE string
}

var GDEventTypeFactory_Instance *GDEventTypeFactory = NewGDEventTypeFactory()

func (this *GDEventTypeFactory) initFields() {
    this.COMMENT = "BuiltinCommonInstructions::Comment"
    this.FOR_EACH = "BuiltinCommonInstructions::ForEach"
    this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
    this.GROUP = "BuiltinCommonInstructions::Group"
    this.LINK = "BuiltinCommonInstructions::Link"
    this.REPEAT = "BuiltinCommonInstructions::Repeat"
    this.STANDARD = "BuiltinCommonInstructions::Standard"
    this.WHILE = "BuiltinCommonInstructions::While"
}

func NewGDEventTypeFactory() *GDEventTypeFactory {
    this := &GDEventTypeFactory{}
    this.initFields()
    return this
}


func GDEventTypeFactory_GetInstance() *GDEventTypeFactory {
        return GDEventTypeFactory_Instance
}


func (this *GDEventTypeFactory) Get(type_ string) string {
        if strings.Compare(type_, this.COMMENT) == 0 {
            return this.COMMENT
        } else if strings.Compare(type_, this.FOR_EACH) == 0 {
            return this.FOR_EACH
        } else if (this.FOR_EACH_CHILD == type_) || ("BuiltinCommonInstructions::ForEachChildVariable" == type_) {
            return this.FOR_EACH_CHILD
        } else if strings.Compare(type_, this.GROUP) == 0 {
            return this.GROUP
        } else if strings.Compare(type_, this.LINK) == 0 {
            return this.LINK
        } else if strings.Compare(type_, this.REPEAT) == 0 {
            return this.REPEAT
        } else if strings.Compare(type_, this.STANDARD) == 0 {
            return this.STANDARD
        } else if strings.Compare(type_, this.WHILE) == 0 {
            return this.WHILE
        }
        return StringUtil_GetInstance().NULL_STRING
}

