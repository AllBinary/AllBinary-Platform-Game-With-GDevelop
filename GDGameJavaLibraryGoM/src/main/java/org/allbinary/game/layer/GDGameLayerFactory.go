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

type GDGameLayerFactory struct {
    LogUtil *LogUtil
    BehaviorList IBasicArrayList
    GroupInterface []*Group
    AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    LayerInfo *Rectangle
    RectangleArrayOfArrays [][]*Rectangle
    AnimationBehaviorFactory *GDAnimationBehaviorBaseFactory
    GameLayerList IBasicArrayList
    GameLayerDestroyedList IBasicArrayList
    ResetAnimationBehavior bool
}


func (this *GDGameLayerFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    
    
    
    
    
    
    
    
    
    
}


func NewGDGameLayerFactory(gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, groupInterface []*Group, behaviorList IBasicArrayList, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, animationBehaviorFactory *GDAnimationBehaviorBaseFactory, resetAnimationBehavior bool) *GDGameLayerFactory {
    this := &GDGameLayerFactory{}
    this.initFields()
        this.GroupInterface = groupInterface
        this.BehaviorList = behaviorList
        this.AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        this.ProceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        this.LayerInfo = layerInfo
        this.RectangleArrayOfArrays = rectangleArrayOfArrays
        this.AnimationBehaviorFactory = animationBehaviorFactory
        this.GameLayerList = gameLayerList
        this.GameLayerDestroyedList = gameLayerDestroyedList
        this.ResetAnimationBehavior = resetAnimationBehavior
    return this
}


// throws Exception
func (this *GDGameLayerFactory) Create(layoutIndex int, name string, gdObject *GDObject, scaleX float32, scaleY float32, collidableBehavior *GDConditionWithGroupActions) *GDGameLayer {
        if !strings.HasPrefix(name, gdObject.Name) {
            var animationName string = func() string { if len(this.AnimationInterfaceFactoryInterfaceArray) > 0 { return fmt.Sprint(this.AnimationInterfaceFactoryInterfaceArray[0]) }; return "empty" }(); _ = animationName
            this.LogUtil.Put(fmt.Sprint(NewStringMaker().Append(name).Append(" GDObject name: ").Append(gdObject.Name).Append(" animationInterfaceFactoryInterfaceArray size: ").Appendint(len(this.AnimationInterfaceFactoryInterfaceArray)).Append(" animationInterfaceFactoryInterfaceArray[0]: ").Append(animationName)), this, "create", errors.New(fmt.Sprint()))
        }
        var rectangle *Rectangle = NewRectangle(PointFactory_GetInstance().ZERO_ZERO, int((float32(this.LayerInfo.GetWidth()) * scaleX)), int((float32(this.LayerInfo.GetHeight()) * scaleY))); _ = rectangle
        gdObject.UpdateScale(scaleX, scaleY)
        var gameLayer *GDGameLayer = NewGDGameLayer(NullAnimationFactory_GetFactoryInstance().GetInstance(0), this.GameLayerList, this.GameLayerDestroyedList, this.BehaviorList, NewVelocityProperties(9600, 9600), RemoteInfo_REMOTE_INFO, this.GroupInterface, name, this.AnimationInterfaceFactoryInterfaceArray, this.ProceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.RectangleArrayOfArrays, ViewPosition_GetInstanceD(), gdObject, this.AnimationBehaviorFactory.Create(), this.ResetAnimationBehavior); _ = gameLayer
        return gameLayer
}

