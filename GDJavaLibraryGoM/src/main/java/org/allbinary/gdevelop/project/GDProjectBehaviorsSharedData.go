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

type GDProjectBehaviorsSharedData struct {
    Type string
}

var GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA *GDProjectBehaviorsSharedData = NewGDProjectBehaviorsSharedData(StringUtil_GetInstance().NULL_STRING)

func (this *GDProjectBehaviorsSharedData) initFields() {
    
}


func NewGDProjectBehaviorsSharedData(type_ string) *GDProjectBehaviorsSharedData {
    this := &GDProjectBehaviorsSharedData{}
    this.initFields()
        this.Type = type_
    return this
}

