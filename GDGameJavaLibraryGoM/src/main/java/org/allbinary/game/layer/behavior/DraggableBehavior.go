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

type DraggableBehavior struct {
    GDBehavior
}

var DraggableBehavior_Instance *DraggableBehavior 


func DraggableBehavior_GetInstance() *DraggableBehavior {
DraggableBehavior_EnsureInitialized()

        return (*DraggableBehavior_Instance_Access())
}


func NewDraggableBehavior() *DraggableBehavior {
javaObject := new(DraggableBehavior)
 return JavaInit_NewDraggableBehavior(javaObject, javaObject) }
func JavaInit_NewDraggableBehavior(this *DraggableBehavior, javaSelf any) *DraggableBehavior {
DraggableBehavior_EnsureInitialized()

    
    JavaInit_NewGDBehavior(&this.GDBehavior, javaSelf)
    return this
}


func (this *DraggableBehavior) Process(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool {
gameLayerList = JavaDesktopDynamic(gameLayerList)

graphics = JavaDesktopDynamic(graphics)

        return false
}


var DraggableBehavior_classInit JavaClassInit
func DraggableBehavior_EnsureInitialized() {
DraggableBehavior_classInit.Ensure(func() {
DraggableBehavior_Instance = NewDraggableBehavior()
})
}
func DraggableBehavior_Instance_Access() **DraggableBehavior { DraggableBehavior_EnsureInitialized(); return &DraggableBehavior_Instance }
