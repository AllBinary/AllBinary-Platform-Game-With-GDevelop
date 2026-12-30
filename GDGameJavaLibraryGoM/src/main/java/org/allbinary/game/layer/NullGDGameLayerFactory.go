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

type NullGDGameLayerFactory struct {
    GDGameLayerFactory
}

var NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY *NullGDGameLayerFactory 


func NewNullGDGameLayerFactory() *NullGDGameLayerFactory {
javaObject := new(NullGDGameLayerFactory)
 return JavaInit_NewNullGDGameLayerFactory(javaObject, javaObject) }
func JavaInit_NewNullGDGameLayerFactory(this *NullGDGameLayerFactory, javaSelf any) *NullGDGameLayerFactory {
NullGDGameLayerFactory_EnsureInitialized()

    
        JavaInit_NewGDGameLayerFactory(&this.GDGameLayerFactory, javaSelf, BasicArrayListUtil_GetInstance().GetImmutableInstance(), BasicArrayListUtil_GetInstance().GetImmutableInstance(), GroupFactory_GetInstance().NULL_GROUP_ARRAY, BasicArrayListUtil_GetInstance().GetImmutableInstance(), []AnimationInterfaceFactoryInterface{NullRotationAnimationFactory_GetFactoryInstance()}, []BasicAnimationInterfaceFactoryInterface{NullRotationAnimationFactory_GetFactoryInstance()}, RectangleFactory_SINGLETON, RectangleFactory_ARRAY_OF_ARRAYS, GDRotationBehaviorFactory_GetInstance(), false)
    return this
}


func (this *NullGDGameLayerFactory) Create_Java(gdObject IGDObject) IGDGameLayer {
gdObject = JavaDesktopDynamic(gdObject)

        panic(errors.New(fmt.Sprint()))
}


var NullGDGameLayerFactory_classInit JavaClassInit
func NullGDGameLayerFactory_EnsureInitialized() {
NullGDGameLayerFactory_classInit.Ensure(func() {
NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY = NewNullGDGameLayerFactory()
})
}
func NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access() **NullGDGameLayerFactory { NullGDGameLayerFactory_EnsureInitialized(); return &NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY }
