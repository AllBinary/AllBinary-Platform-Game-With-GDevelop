/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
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

type GDGamePCClientInformation struct {
    AbeClientInformation
}

var GDGamePCClientInformation_Instance *GDGamePCClientInformation 
var GDGamePCClientInformation_PC_DESC string = "PC"


func NewGDGamePCClientInformation() *GDGamePCClientInformation {
javaObject := new(GDGamePCClientInformation)
 return JavaInit_NewGDGamePCClientInformation(javaObject, javaObject) }
func JavaInit_NewGDGamePCClientInformation(this *GDGamePCClientInformation, javaSelf any) *GDGamePCClientInformation {
GDGamePCClientInformation_EnsureInitialized()

    
        JavaInit_NewAbeClientInformation(&this.AbeClientInformation, javaSelf, GDGameSoftwareInfo_GetInstance().GetName() + GDGamePCClientInformation_PC_DESC, GDGameSoftwareInfo_GetInstance().GetVersion(), GDGameSoftwareInfo_GetInstance().GetName() + GDGamePCClientInformation_PC_DESC + CommonSeps_GetInstance().SPACE + GDGameSoftwareInfo_GetInstance().GetVersion(), GDGameSoftwareInfo_GetInstance().ToShortString())
    return this
}


var GDGamePCClientInformation_classInit JavaClassInit
func GDGamePCClientInformation_EnsureInitialized() {
GDGamePCClientInformation_classInit.Ensure(func() {
GDGamePCClientInformation_Instance = NewGDGamePCClientInformation()
})
}
func GDGamePCClientInformation_Instance_Access() **GDGamePCClientInformation { GDGamePCClientInformation_EnsureInitialized(); return &GDGamePCClientInformation_Instance }
