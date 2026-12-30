/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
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

type GDFlagLayerInterfaceFactory struct {
    LogUtil *LogUtil
    Index int
}

// Implements LayerInterfaceFactoryInterface

var GDFlagLayerInterfaceFactory_Instance *GDFlagLayerInterfaceFactory 
var GDFlagLayerInterfaceFactory_NAME string = "GDFlagLayerInterfaceFactory"

func (this *GDFlagLayerInterfaceFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.Index = 0
}


func GDFlagLayerInterfaceFactory_GetInstance() *GDFlagLayerInterfaceFactory {
GDFlagLayerInterfaceFactory_EnsureInitialized()

        return (*GDFlagLayerInterfaceFactory_Instance_Access())
}


func NewGDFlagLayerInterfaceFactory() *GDFlagLayerInterfaceFactory {
javaObject := new(GDFlagLayerInterfaceFactory)
 return JavaInit_NewGDFlagLayerInterfaceFactory(javaObject, javaObject) }
func JavaInit_NewGDFlagLayerInterfaceFactory(this *GDFlagLayerInterfaceFactory, javaSelf any) *GDFlagLayerInterfaceFactory {
GDFlagLayerInterfaceFactory_EnsureInitialized()

    
    this.initFields()
    return this
}


// throws Exception
func (this *GDFlagLayerInterfaceFactory) GetNextInstance(hashtable *ABHashtable[any, any], x int, y int, z int) IAllBinaryLayer {
        var gameLayerList IBasicArrayList = NewBasicArrayListD(); _ = gameLayerList
        var gameLayerDestroyedList IBasicArrayList = NewBasicArrayListD(); _ = gameLayerDestroyedList
        var behaviorList IBasicArrayList = NewBasicArrayListD(); _ = behaviorList
        var groupInterface []*Group = []*Group{}; _ = groupInterface
        var animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NullRotationAnimationFactory_GetFactoryInstance()}; _ = animationInterfaceFactoryInterfaceArray
        var proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = []BasicAnimationInterfaceFactoryInterface{NullRotationAnimationFactory_GetFactoryInstance()}; _ = proceduralAnimationInterfaceFactoryInterfaceArray
        var layerInfo *Rectangle = RectangleFactory_SINGLETON; _ = layerInfo
        var rectangleArrayOfArrays [][]*Rectangle = RectangleFactory_ARRAY_OF_ARRAYS; _ = rectangleArrayOfArrays
        var gameLayerFactory IGDGameLayerFactory = NewGDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance(), false); _ = gameLayerFactory
        var gdObject IGDObject = NewGDObject(0, 0, GDFlagLayerInterfaceFactory_NAME, StringUtil_GetInstance().EMPTY_STRING); _ = gdObject
        gdObject.Set(StringUtil_GetInstance().EMPTY_STRING, x, y, z)
        var layer IGDGameLayer = gameLayerFactory.Create(-1, GDFlagLayerInterfaceFactory_NAME, gdObject, 0.0, 0.0, NewGDConditionWithGroupActions()); _ = layer
        layer.SetAllBinaryGameLayerManager(func() IAllBinaryGameLayerManager { value := any(hashtable.Get(AllBinaryGameLayerManager_ID)); if value == nil { var zero IAllBinaryGameLayerManager; return zero }; return value.(IAllBinaryGameLayerManager) }())
        return layer
}


var GDFlagLayerInterfaceFactory_classInit JavaClassInit
func GDFlagLayerInterfaceFactory_EnsureInitialized() {
GDFlagLayerInterfaceFactory_classInit.Ensure(func() {
GDFlagLayerInterfaceFactory_Instance = NewGDFlagLayerInterfaceFactory()
})
}
func GDFlagLayerInterfaceFactory_Instance_Access() **GDFlagLayerInterfaceFactory { GDFlagLayerInterfaceFactory_EnsureInitialized(); return &GDFlagLayerInterfaceFactory_Instance }
