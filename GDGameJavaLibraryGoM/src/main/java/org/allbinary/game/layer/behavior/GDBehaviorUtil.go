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

type GDBehaviorUtil struct {
    PATHFINDING_BEHAVIOR_INDEX int
    DRAGGABLE_BEHAVIOR_INDEX int
    PHYSICS2_BEHAVIOR_INDEX int
    TOPDOWNMOVEMENT_BEHAVIOR_INDEX int
    SPRITEPROJECTION_BEHAVIOR_INDEX int
    MAX int
}

var GDBehaviorUtil_Instance *GDBehaviorUtil 

func (this *GDBehaviorUtil) initFields() {
    this.PATHFINDING_BEHAVIOR_INDEX = 0
    this.DRAGGABLE_BEHAVIOR_INDEX = 1
    this.PHYSICS2_BEHAVIOR_INDEX = 2
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1
    this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1
}

func NewGDBehaviorUtil() *GDBehaviorUtil {
javaObject := new(GDBehaviorUtil)
 return JavaInit_NewGDBehaviorUtil(javaObject, javaObject) }
func JavaInit_NewGDBehaviorUtil(this *GDBehaviorUtil, javaSelf any) *GDBehaviorUtil {
GDBehaviorUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDBehaviorUtil_GetInstance() *GDBehaviorUtil {
GDBehaviorUtil_EnsureInitialized()

        return (*GDBehaviorUtil_Instance_Access())
}


func (this *GDBehaviorUtil) GetInstance(index int) IGDBehavior {
        if index == this.PATHFINDING_BEHAVIOR_INDEX {
            return PathFindingBehavior_GetInstance()
        } else if index == this.DRAGGABLE_BEHAVIOR_INDEX {
            return DraggableBehavior_GetInstance()
        } else {
            panic(errors.New(fmt.Sprint()))
        }
    panic("unreachable")
}


var GDBehaviorUtil_classInit JavaClassInit
func GDBehaviorUtil_EnsureInitialized() {
GDBehaviorUtil_classInit.Ensure(func() {
GDBehaviorUtil_Instance = NewGDBehaviorUtil()
})
}
func GDBehaviorUtil_Instance_Access() **GDBehaviorUtil { GDBehaviorUtil_EnsureInitialized(); return &GDBehaviorUtil_Instance }
