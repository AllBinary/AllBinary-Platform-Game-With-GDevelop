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

type GDPlatformExtension struct {
    GDBehaviorMetadata
    NAMESPACE_SEP string
}

var GDPlatformExtension_Instance *GDPlatformExtension = NewGDPlatformExtension()

func (this *GDPlatformExtension) initFields() {
    this.NAMESPACE_SEP = "::"
}


func GDPlatformExtension_GetInstance() *GDPlatformExtension {
        return GDPlatformExtension_Instance
}


func NewGDPlatformExtension() *GDPlatformExtension {
    this := &GDPlatformExtension{}
        this.GDBehaviorMetadata = *NewGDBehaviorMetadata(StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, StringUtil_GetInstance().EMPTY_STRING, GDProjectBehavior_NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA)
        this.initFields()
    return this
}

