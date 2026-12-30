/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

type TempGameLayerUtil struct {
    GameLayerArray []ICollidableCompositeLayer
}

var TempGameLayerUtil_Instance *TempGameLayerUtil 

func (this *TempGameLayerUtil) initFields() {
    this.GameLayerArray = make([]ICollidableCompositeLayer, 5)
}

func NewTempGameLayerUtil() *TempGameLayerUtil {
javaObject := new(TempGameLayerUtil)
 return JavaInit_NewTempGameLayerUtil(javaObject, javaObject) }
func JavaInit_NewTempGameLayerUtil(this *TempGameLayerUtil, javaSelf any) *TempGameLayerUtil {
TempGameLayerUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


func TempGameLayerUtil_GetInstance() *TempGameLayerUtil {
TempGameLayerUtil_EnsureInitialized()

        return (*TempGameLayerUtil_Instance_Access())
}


func (this *TempGameLayerUtil) Clear() {
        for index := int(0); index < 5; index++ {
            this.GameLayerArray[index] = nil
        }
}


func (this *TempGameLayerUtil) Clear2() {
        this.Clear()
}


var TempGameLayerUtil_classInit JavaClassInit
func TempGameLayerUtil_EnsureInitialized() {
TempGameLayerUtil_classInit.Ensure(func() {
TempGameLayerUtil_Instance = NewTempGameLayerUtil()
})
}
func TempGameLayerUtil_Instance_Access() **TempGameLayerUtil { TempGameLayerUtil_EnsureInitialized(); return &TempGameLayerUtil_Instance }
