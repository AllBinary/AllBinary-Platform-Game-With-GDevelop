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

type GDConditionWithGroupActions struct {
    GroupWithActionsList IBasicArrayList
    ActionForGroupsList IBasicArrayList
}

var GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS *GDConditionWithGroupActions 

func (this *GDConditionWithGroupActions) initFields() {
    this.GroupWithActionsList = NewBasicArrayListD()
    this.ActionForGroupsList = NewBasicArrayListD()
}


func NewGDConditionWithGroupActions() *GDConditionWithGroupActions {
javaObject := new(GDConditionWithGroupActions)
 return JavaInit_NewGDConditionWithGroupActions(javaObject, javaObject) }
func JavaInit_NewGDConditionWithGroupActions(this *GDConditionWithGroupActions, javaSelf any) *GDConditionWithGroupActions {
GDConditionWithGroupActions_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDConditionWithGroupActions) Append(stringBuilder *StringMaker) {
        stringBuilder.Append("GDConditionWithGroupActions: ")
        var size int = this.GroupWithActionsList.Size(); _ = size
        stringBuilder.Appendint(size)
        stringBuilder.Append(CommonSeps_GetInstance().SPACE)
        for index := int(0); index < size; index++ {
            stringBuilder.Append(JavaDesktopString(this.GroupWithActionsList.Get(index)))
        }
}


var GDConditionWithGroupActions_classInit JavaClassInit
func GDConditionWithGroupActions_EnsureInitialized() {
GDConditionWithGroupActions_classInit.Ensure(func() {
GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = NewGDConditionWithGroupActions()
})
}
func GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access() **GDConditionWithGroupActions { GDConditionWithGroupActions_EnsureInitialized(); return &GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS }
