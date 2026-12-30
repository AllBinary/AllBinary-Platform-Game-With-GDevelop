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

type GDIncludeConfigFactory struct {
    INCLUDE_ALL int
    INCLUDE_EVENTS_GROUP int
}

var GDIncludeConfigFactory_Instance *GDIncludeConfigFactory = NewGDIncludeConfigFactory()

func (this *GDIncludeConfigFactory) initFields() {
    this.INCLUDE_ALL = 0
    this.INCLUDE_EVENTS_GROUP = 1
}

func NewGDIncludeConfigFactory() *GDIncludeConfigFactory {
    this := &GDIncludeConfigFactory{}
    this.initFields()
    return this
}


func GDIncludeConfigFactory_GetInstance() *GDIncludeConfigFactory {
        return GDIncludeConfigFactory_Instance
}

