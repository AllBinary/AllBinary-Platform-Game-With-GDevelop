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

type GDWithAllBinaryCollidableBehavior struct {
    CollidableBaseBehavior
    ConditionWIthGroupActions *GDConditionWithGroupActions
    IS_COLLISION string
}


func (this *GDWithAllBinaryCollidableBehavior) initFields() {
    
    this.IS_COLLISION = "isCollision"
}


func NewGDWithAllBinaryCollidableBehavior(collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDWithAllBinaryCollidableBehavior {
javaObject := new(GDWithAllBinaryCollidableBehavior)
 return JavaInit_NewGDWithAllBinaryCollidableBehavior(javaObject, javaObject, collidableBehavior, collidable) }
func JavaInit_NewGDWithAllBinaryCollidableBehavior(this *GDWithAllBinaryCollidableBehavior, javaSelf any, collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDWithAllBinaryCollidableBehavior {
    
        JavaInit_NewCollidableBaseBehavior(&this.CollidableBaseBehavior, javaSelf, collidable)
        this.initFields()
        this.ConditionWIthGroupActions = collidableBehavior
    return this
}


func (this *GDWithAllBinaryCollidableBehavior) IsCollision(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        var gdWithAllBinaryCollidableBehavior *GDWithAllBinaryCollidableBehavior = (func() *GDWithAllBinaryCollidableBehavior { value := any(collisionLayer.GetCollidableInferface()); if value == nil { var zero *GDWithAllBinaryCollidableBehavior; return zero }; return value.(*GDWithAllBinaryCollidableBehavior) }()); _ = gdWithAllBinaryCollidableBehavior
        if gdWithAllBinaryCollidableBehavior.ConditionWIthGroupActions.GroupWithActionsList.Size() > 0 {
            if ownerLayer.GetGroupInterface()[0] != collisionLayer.GetGroupInterface()[0] {
                if ownerLayer != collisionLayer {
                    return this.CollidableBaseBehavior.IsCollision(ownerLayer, collisionLayer)
                }
            }
        } else {
        }
        return false
}


// throws Exception
func (this *GDWithAllBinaryCollidableBehavior) Collide(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        if (func() ICollidableDestroyableDamageableLayer { value := any(collisionLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()).IsDestroyed() {
            return
        }
        if (func() ICollidableDestroyableDamageableLayer { value := any(ownerLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()).IsDestroyed() {
            return
        }
        if this.ConditionWIthGroupActions.GroupWithActionsList.Size() > 0 {
            var groupInterfaceArray []*Group = collisionLayer.GetGroupInterface(); _ = groupInterfaceArray
            var size int = len(groupInterfaceArray); _ = size
            var indexOfGroup int; _ = indexOfGroup
            var node IGDNode; _ = node
            for index := int(0); index < size; index++ {
                indexOfGroup = this.ConditionWIthGroupActions.GroupWithActionsList.IndexOf(groupInterfaceArray[index])
                if indexOfGroup >= 0 {
                    node = (func() IGDNode { value := any(this.ConditionWIthGroupActions.ActionForGroupsList.Get(indexOfGroup)); if value == nil { var zero IGDNode; return zero }; return value.(IGDNode) }())
                    var tempGameLayerUtil *TempGameLayerUtil = TempGameLayerUtil_GetInstance(); _ = tempGameLayerUtil
                    tempGameLayerUtil.Clear()
                    tempGameLayerUtil.GameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.GameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.Clear2()
                }
            }
        } else {
        }
}


func (this *GDWithAllBinaryCollidableBehavior) IsCollisionInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)

        ForcedLogUtil_Log("No Longer Used", this)
        return false
}


// throws Exception
func (this *GDWithAllBinaryCollidableBehavior) CollideInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)

        ForcedLogUtil_Log("No Longer Used", this)
}


func (this *GDWithAllBinaryCollidableBehavior) ToString(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer, stringBuilder *StringMaker) string {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        var stringUtil *StringUtil = StringUtil_GetInstance(); _ = stringUtil
        var size int = len(ownerLayer.GetGroupInterface()); _ = size
        for index := int(0); index < size; index++ {
            stringBuilder.Append(stringUtil.ToString(ownerLayer.GetGroupInterface()[index]))
        }
        stringBuilder.Append(" != ")
        size = len(collisionLayer.GetGroupInterface())
        for index := int(0); index < size; index++ {
            stringBuilder.Append(stringUtil.ToString(collisionLayer.GetGroupInterface()[index]))
        }
        return JavaDesktopString(stringBuilder)
}

