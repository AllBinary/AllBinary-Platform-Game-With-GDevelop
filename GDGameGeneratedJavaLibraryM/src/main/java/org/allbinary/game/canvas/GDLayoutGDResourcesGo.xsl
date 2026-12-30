<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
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

//LayoutGDResources name=Phase1
type GD0SpecialAnimationGDResources struct {
    SpecialAnimation
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    Globals *GD0SpecialAnimationGlobals
    SpecialAnimationResources *GD0SpecialAnimationResources
    AnimationInterfaceFactoryInterfaceFactory *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    EnemyGDGameLayerFactoryList IBasicArrayList
    Invader1AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Invader1ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Invader1LayerInfo *Rectangle
    Invader1RectangleArrayOfArrays [][]*Rectangle
    Invader2AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Invader2ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Invader2LayerInfo *Rectangle
    Invader2RectangleArrayOfArrays [][]*Rectangle
    Invader3AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Invader3ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Invader3LayerInfo *Rectangle
    Invader3RectangleArrayOfArrays [][]*Rectangle
    ShipAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    ShipProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    ShipLayerInfo *Rectangle
    ShipRectangleArrayOfArrays [][]*Rectangle
    BackgroundAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BackgroundLayerInfo *Rectangle
    BackgroundRectangleArrayOfArrays [][]*Rectangle
    BulletAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BulletProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BulletLayerInfo *Rectangle
    BulletRectangleArrayOfArrays [][]*Rectangle
    LeftAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    LeftProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    LeftLayerInfo *Rectangle
    LeftRectangleArrayOfArrays [][]*Rectangle
    RightAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    RightProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    RightLayerInfo *Rectangle
    RightRectangleArrayOfArrays [][]*Rectangle
    FireAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    FireProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    FireLayerInfo *Rectangle
    FireRectangleArrayOfArrays [][]*Rectangle
    ScoreTEXTAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    ScoreTEXTLayerInfo *Rectangle
    ScoreTEXTRectangleArrayOfArrays [][]*Rectangle
    ScoreNUMAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    ScoreNUMLayerInfo *Rectangle
    ScoreNUMRectangleArrayOfArrays [][]*Rectangle
    UFOAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    UFOProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    UFOLayerInfo *Rectangle
    UFORectangleArrayOfArrays [][]*Rectangle
    BombAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BombProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BombLayerInfo *Rectangle
    BombRectangleArrayOfArrays [][]*Rectangle
    CountAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    CountProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    CountLayerInfo *Rectangle
    CountRectangleArrayOfArrays [][]*Rectangle
    BombTextNUMAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BombTextNUMLayerInfo *Rectangle
    BombTextNUMRectangleArrayOfArrays [][]*Rectangle
    BaseAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BaseProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BaseLayerInfo *Rectangle
    BaseRectangleArrayOfArrays [][]*Rectangle
    Invader1GDGameLayerFactory IGDGameLayerFactory
    Invader2GDGameLayerFactory IGDGameLayerFactory
    Invader3GDGameLayerFactory IGDGameLayerFactory
    ShipGDGameLayerFactory IGDGameLayerFactory
    BackgroundGDGameLayerFactory IGDGameLayerFactory
    BulletGDGameLayerFactory IGDGameLayerFactory
    LeftGDGameLayerFactory IGDGameLayerFactory
    RightGDGameLayerFactory IGDGameLayerFactory
    FireGDGameLayerFactory IGDGameLayerFactory
    ScoreTEXTGDGameLayerFactory IGDGameLayerFactory
    ScoreNUMGDGameLayerFactory IGDGameLayerFactory
    UFOGDGameLayerFactory IGDGameLayerFactory
    BombGDGameLayerFactory IGDGameLayerFactory
    CountGDGameLayerFactory IGDGameLayerFactory
    BombTextNUMGDGameLayerFactory IGDGameLayerFactory
    BaseGDGameLayerFactory IGDGameLayerFactory
}

var GD0SpecialAnimationGDResources_Instance any 

func (this *GD0SpecialAnimationGDResources) initFields() {
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.SpecialAnimationResources = GD0SpecialAnimationResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    this.EnemyGDGameLayerFactoryList = NewBasicArrayListD()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Invader1GDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.Invader2GDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.Invader3GDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.ShipGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.BackgroundGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.BulletGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.LeftGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.RightGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.FireGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.ScoreTEXTGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.ScoreNUMGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.UFOGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.BombGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.CountGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.BombTextNUMGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.BaseGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
}


// throws Exception
func GD0SpecialAnimationGDResources_GetInstanceOrCreate() *GD0SpecialAnimationGDResources {
GD0SpecialAnimationGDResources_EnsureInitialized()

        if (*GD0SpecialAnimationGDResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationGDResources_Instance_Access()) = NewGD0SpecialAnimationGDResources()
        }
        return func() *GD0SpecialAnimationGDResources { value := any((*GD0SpecialAnimationGDResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationGDResources; return zero }; return value.(*GD0SpecialAnimationGDResources) }()
}


func GD0SpecialAnimationGDResources_GetInstance() *GD0SpecialAnimationGDResources {
GD0SpecialAnimationGDResources_EnsureInitialized()

        return func() *GD0SpecialAnimationGDResources { value := any((*GD0SpecialAnimationGDResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationGDResources; return zero }; return value.(*GD0SpecialAnimationGDResources) }()
}


func NewGD0SpecialAnimationGDResources() *GD0SpecialAnimationGDResources {
javaObject := new(GD0SpecialAnimationGDResources)
 return JavaInit_NewGD0SpecialAnimationGDResources(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationGDResources(this *GD0SpecialAnimationGDResources, javaSelf any) *GD0SpecialAnimationGDResources {
GD0SpecialAnimationGDResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var scale float32 = GDConfig_GetInstance().GetScaleThreed(GD0LayoutUtil_GetInstance().Scale); _ = scale
        this.AnimationInterfaceFactoryInterfaceFactory.Init(0)
        var colorAsInt int = 0; _ = colorAsInt
        var basicColor *BasicColor; _ = basicColor
        var size int = 0; _ = size
        var animationInterfaceFactoryInterfaceComposite1 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER1_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite1
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.Invader1AnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite1.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite1 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite1
        this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite1.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Invader1LayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INVADER1_RECTANGLE_NAME)
        this.Invader1RectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INVADER1_ANIMATION_NAME)
        var Invader1BehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Invader1BehaviorList
        this.Invader1GDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Invader1GDGameLayerList, this.Globals.Invader1GDGameLayerDestroyedList, []*Group{this.Globals.EnemyGroupInterface, this.Globals.Invader1GroupInterface}, Invader1BehaviorList, this.Invader1AnimationInterfaceFactoryInterfaceArray, this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader1LayerInfo, this.Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite2 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER2_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite2
        this.Invader2AnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite2.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite2 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite2
        this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite2.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Invader2LayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INVADER2_RECTANGLE_NAME)
        this.Invader2RectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INVADER2_ANIMATION_NAME)
        var Invader2BehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Invader2BehaviorList
        this.Invader2GDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Invader2GDGameLayerList, this.Globals.Invader2GDGameLayerDestroyedList, []*Group{this.Globals.EnemyGroupInterface, this.Globals.Invader2GroupInterface}, Invader2BehaviorList, this.Invader2AnimationInterfaceFactoryInterfaceArray, this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader2LayerInfo, this.Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite3 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER3_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite3
        this.Invader3AnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite3.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite3 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite3
        this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite3.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Invader3LayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INVADER3_RECTANGLE_NAME)
        this.Invader3RectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INVADER3_ANIMATION_NAME)
        var Invader3BehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Invader3BehaviorList
        this.Invader3GDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Invader3GDGameLayerList, this.Globals.Invader3GDGameLayerDestroyedList, []*Group{this.Globals.EnemyGroupInterface, this.Globals.Invader3GroupInterface}, Invader3BehaviorList, this.Invader3AnimationInterfaceFactoryInterfaceArray, this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader3LayerInfo, this.Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite4 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SHIP_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite4
        this.ShipAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite4.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite4 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite4
        this.ShipProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite4.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.ShipLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.SHIP_RECTANGLE_NAME)
        this.ShipRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.SHIP_ANIMATION_NAME)
        var ShipBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = ShipBehaviorList
        this.ShipGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.ShipGDGameLayerList, this.Globals.ShipGDGameLayerDestroyedList, []*Group{this.Globals.ShipGroupInterface}, ShipBehaviorList, this.ShipAnimationInterfaceFactoryInterfaceArray, this.ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.ShipLayerInfo, this.ShipRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite5 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite5
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite5.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        var baseAnimationInterfaceFactoryInterfaceComposite5 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite5
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite5.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BackgroundLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        this.BackgroundRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME)
        var BackgroundBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BackgroundBehaviorList
        this.BackgroundGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BackgroundGDGameLayerList, this.Globals.BackgroundGDGameLayerDestroyedList, []*Group{this.Globals.BackgroundGroupInterface}, BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite6 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BULLET_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite6
        this.BulletAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite6.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite6 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite6
        this.BulletProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite6.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BulletLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BULLET_RECTANGLE_NAME)
        this.BulletRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BULLET_ANIMATION_NAME)
        var BulletBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BulletBehaviorList
        this.BulletGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BulletGDGameLayerList, this.Globals.BulletGDGameLayerDestroyedList, []*Group{this.Globals.BulletGroupInterface}, BulletBehaviorList, this.BulletAnimationInterfaceFactoryInterfaceArray, this.BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.BulletLayerInfo, this.BulletRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite7 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.LEFT_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite7
        this.LeftAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite7.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite7 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite7
        this.LeftProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite7.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.LeftLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.LEFT_RECTANGLE_NAME)
        this.LeftRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.LEFT_ANIMATION_NAME)
        var LeftBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = LeftBehaviorList
        this.LeftGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.LeftGDGameLayerList, this.Globals.LeftGDGameLayerDestroyedList, []*Group{this.Globals.LeftGroupInterface}, LeftBehaviorList, this.LeftAnimationInterfaceFactoryInterfaceArray, this.LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.LeftLayerInfo, this.LeftRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite8 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.RIGHT_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite8
        this.RightAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite8.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite8 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite8
        this.RightProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite8.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.RightLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.RIGHT_RECTANGLE_NAME)
        this.RightRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.RIGHT_ANIMATION_NAME)
        var RightBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = RightBehaviorList
        this.RightGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.RightGDGameLayerList, this.Globals.RightGDGameLayerDestroyedList, []*Group{this.Globals.RightGroupInterface}, RightBehaviorList, this.RightAnimationInterfaceFactoryInterfaceArray, this.RightProceduralAnimationInterfaceFactoryInterfaceArray, this.RightLayerInfo, this.RightRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite9 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.FIRE_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite9
        this.FireAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite9.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite9 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite9
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.FireProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite9.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.FireLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.FIRE_RECTANGLE_NAME)
        this.FireRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.FIRE_ANIMATION_NAME)
        var FireBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = FireBehaviorList
        this.FireGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.FireGDGameLayerList, this.Globals.FireGDGameLayerDestroyedList, []*Group{this.Globals.FireGroupInterface}, FireBehaviorList, this.FireAnimationInterfaceFactoryInterfaceArray, this.FireProceduralAnimationInterfaceFactoryInterfaceArray, this.FireLayerInfo, this.FireRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite10 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SCORETEXT_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite10
        this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite10.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite10 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite10
        this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite10.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.ScoreTEXTLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.SCORETEXT_RECTANGLE_NAME)
        this.ScoreTEXTRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.SCORETEXT_ANIMATION_NAME)
        var ScoreTEXTBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = ScoreTEXTBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 255, 255, 255)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var ScoreTEXTCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = ScoreTEXTCustomTextAnimationFactory
        ScoreTEXTCustomTextAnimationFactory.BasicColor = basicColor
        this.ScoreTEXTLayerInfo.SetWidth(int((float32(ScoreTEXTCustomTextAnimationFactory.GetWidth()) / scale)))
        this.ScoreTEXTLayerInfo.SetHeight((ScoreTEXTCustomTextAnimationFactory.GetHeight()))
        this.ScoreTEXTGDGameLayerFactory = NewGD0SpecialAnimationGDResources_Anonymous1(this, scale, ScoreTEXTCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.ScoreTEXTGDGameLayerList, this.Globals.ScoreTEXTGDGameLayerDestroyedList, []*Group{this.Globals.ScoreTEXTGroupInterface}, ScoreTEXTBehaviorList, this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTLayerInfo, this.ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite11 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SCORENUM_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite11
        this.ScoreNUMAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite11.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite11 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite11
        this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite11.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.ScoreNUMLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.SCORENUM_RECTANGLE_NAME)
        this.ScoreNUMRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.SCORENUM_ANIMATION_NAME)
        var ScoreNUMBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = ScoreNUMBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 255, 255, 255)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var ScoreNUMCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.ScoreNUMAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = ScoreNUMCustomTextAnimationFactory
        ScoreNUMCustomTextAnimationFactory.BasicColor = basicColor
        this.ScoreNUMLayerInfo.SetWidth(int((float32(ScoreNUMCustomTextAnimationFactory.GetWidth()) / scale)))
        this.ScoreNUMLayerInfo.SetHeight((ScoreNUMCustomTextAnimationFactory.GetHeight()))
        this.ScoreNUMGDGameLayerFactory = NewGD0SpecialAnimationGDResources_Anonymous2(this, scale, ScoreNUMCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.ScoreNUMGDGameLayerList, this.Globals.ScoreNUMGDGameLayerDestroyedList, []*Group{this.Globals.ScoreNUMGroupInterface}, ScoreNUMBehaviorList, this.ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMLayerInfo, this.ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite12 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.UFO_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite12
        this.UFOAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite12.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite12 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite12
        this.UFOProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite12.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.UFOLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.UFO_RECTANGLE_NAME)
        this.UFORectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.UFO_ANIMATION_NAME)
        var UFOBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = UFOBehaviorList
        this.UFOGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.UFOGDGameLayerList, this.Globals.UFOGDGameLayerDestroyedList, []*Group{this.Globals.UFOGroupInterface}, UFOBehaviorList, this.UFOAnimationInterfaceFactoryInterfaceArray, this.UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.UFOLayerInfo, this.UFORectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        var animationInterfaceFactoryInterfaceComposite13 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BOMB_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite13
        this.BombAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite13.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite13 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite13
        this.BombProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite13.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BombLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BOMB_RECTANGLE_NAME)
        this.BombRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BOMB_ANIMATION_NAME)
        var BombBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BombBehaviorList
        this.BombGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BombGDGameLayerList, this.Globals.BombGDGameLayerDestroyedList, []*Group{this.Globals.BombGroupInterface}, BombBehaviorList, this.BombAnimationInterfaceFactoryInterfaceArray, this.BombProceduralAnimationInterfaceFactoryInterfaceArray, this.BombLayerInfo, this.BombRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite14 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.COUNT_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite14
        this.CountAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite14.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite14 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite14
        this.CountProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite14.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.CountLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.COUNT_RECTANGLE_NAME)
        this.CountRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.COUNT_ANIMATION_NAME)
        var CountBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = CountBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 255, 255, 255)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var CountCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.CountAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = CountCustomTextAnimationFactory
        CountCustomTextAnimationFactory.BasicColor = basicColor
        this.CountLayerInfo.SetWidth(int((float32(CountCustomTextAnimationFactory.GetWidth()) / scale)))
        this.CountLayerInfo.SetHeight((CountCustomTextAnimationFactory.GetHeight()))
        this.CountGDGameLayerFactory = NewGD0SpecialAnimationGDResources_Anonymous3(this, scale, CountCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.CountGDGameLayerList, this.Globals.CountGDGameLayerDestroyedList, []*Group{this.Globals.CountGroupInterface}, CountBehaviorList, this.CountAnimationInterfaceFactoryInterfaceArray, this.CountProceduralAnimationInterfaceFactoryInterfaceArray, this.CountLayerInfo, this.CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite15 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite15
        this.BombTextNUMAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite15.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite15 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite15
        this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite15.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BombTextNUMLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME)
        this.BombTextNUMRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        var BombTextNUMBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BombTextNUMBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 255, 255, 255)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var BombTextNUMCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.BombTextNUMAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = BombTextNUMCustomTextAnimationFactory
        BombTextNUMCustomTextAnimationFactory.BasicColor = basicColor
        this.BombTextNUMLayerInfo.SetWidth(int((float32(BombTextNUMCustomTextAnimationFactory.GetWidth()) / scale)))
        this.BombTextNUMLayerInfo.SetHeight((BombTextNUMCustomTextAnimationFactory.GetHeight()))
        this.BombTextNUMGDGameLayerFactory = NewGD0SpecialAnimationGDResources_Anonymous4(this, scale, BombTextNUMCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BombTextNUMGDGameLayerList, this.Globals.BombTextNUMGDGameLayerDestroyedList, []*Group{this.Globals.BombTextNUMGroupInterface}, BombTextNUMBehaviorList, this.BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMLayerInfo, this.BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite16 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BASE_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite16
        this.BaseAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite16.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite16 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite16
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.BaseProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite16.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BaseLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BASE_RECTANGLE_NAME)
        this.BaseRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BASE_ANIMATION_NAME)
        var BaseBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BaseBehaviorList
        this.BaseGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BaseGDGameLayerList, this.Globals.BaseGDGameLayerDestroyedList, []*Group{this.Globals.BaseGroupInterface}, BaseBehaviorList, this.BaseAnimationInterfaceFactoryInterfaceArray, this.BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.BaseLayerInfo, this.BaseRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        this.EnemyGDGameLayerFactoryList.Add(this.Invader1GDGameLayerFactory)
        this.EnemyGDGameLayerFactoryList.Add(this.Invader2GDGameLayerFactory)
        this.EnemyGDGameLayerFactoryList.Add(this.Invader3GDGameLayerFactory)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD0SpecialAnimationGDResources_Anonymous1 struct {
    GDCustomGameLayerFactory
    Outer *GD0SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_ScoreTEXTCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD0SpecialAnimationGDResources_Anonymous1(outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_ScoreTEXTCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous1 {
javaObject := new(GD0SpecialAnimationGDResources_Anonymous1)
 return JavaInit_NewGD0SpecialAnimationGDResources_Anonymous1(javaObject, javaObject, outer, jcapture_scale, jcapture_ScoreTEXTCustomTextAnimationFactory, base) }
func JavaInit_NewGD0SpecialAnimationGDResources_Anonymous1(this *GD0SpecialAnimationGDResources_Anonymous1, javaSelf any, outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_ScoreTEXTCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous1 {
GD0SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_ScoreTEXTCustomTextAnimationFactory = jcapture_ScoreTEXTCustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD0SpecialAnimationGDResources_Anonymous1) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            ScoreTEXTCustomTextAnimationFactory := jself.jcapture_ScoreTEXTCustomTextAnimationFactory
            _ = ScoreTEXTCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(ScoreTEXTCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD0SpecialAnimationGDResources_Anonymous2 struct {
    GDCustomGameLayerFactory
    Outer *GD0SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_ScoreNUMCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD0SpecialAnimationGDResources_Anonymous2(outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_ScoreNUMCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous2 {
javaObject := new(GD0SpecialAnimationGDResources_Anonymous2)
 return JavaInit_NewGD0SpecialAnimationGDResources_Anonymous2(javaObject, javaObject, outer, jcapture_scale, jcapture_ScoreNUMCustomTextAnimationFactory, base) }
func JavaInit_NewGD0SpecialAnimationGDResources_Anonymous2(this *GD0SpecialAnimationGDResources_Anonymous2, javaSelf any, outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_ScoreNUMCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous2 {
GD0SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_ScoreNUMCustomTextAnimationFactory = jcapture_ScoreNUMCustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD0SpecialAnimationGDResources_Anonymous2) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            ScoreNUMCustomTextAnimationFactory := jself.jcapture_ScoreNUMCustomTextAnimationFactory
            _ = ScoreNUMCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(ScoreNUMCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD0SpecialAnimationGDResources_Anonymous3 struct {
    GDCustomGameLayerFactory
    Outer *GD0SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_CountCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD0SpecialAnimationGDResources_Anonymous3(outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_CountCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous3 {
javaObject := new(GD0SpecialAnimationGDResources_Anonymous3)
 return JavaInit_NewGD0SpecialAnimationGDResources_Anonymous3(javaObject, javaObject, outer, jcapture_scale, jcapture_CountCustomTextAnimationFactory, base) }
func JavaInit_NewGD0SpecialAnimationGDResources_Anonymous3(this *GD0SpecialAnimationGDResources_Anonymous3, javaSelf any, outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_CountCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous3 {
GD0SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_CountCustomTextAnimationFactory = jcapture_CountCustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD0SpecialAnimationGDResources_Anonymous3) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            CountCustomTextAnimationFactory := jself.jcapture_CountCustomTextAnimationFactory
            _ = CountCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(CountCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD0SpecialAnimationGDResources_Anonymous4 struct {
    GDCustomGameLayerFactory
    Outer *GD0SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_BombTextNUMCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD0SpecialAnimationGDResources_Anonymous4(outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_BombTextNUMCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous4 {
javaObject := new(GD0SpecialAnimationGDResources_Anonymous4)
 return JavaInit_NewGD0SpecialAnimationGDResources_Anonymous4(javaObject, javaObject, outer, jcapture_scale, jcapture_BombTextNUMCustomTextAnimationFactory, base) }
func JavaInit_NewGD0SpecialAnimationGDResources_Anonymous4(this *GD0SpecialAnimationGDResources_Anonymous4, javaSelf any, outer *GD0SpecialAnimationGDResources, jcapture_scale float32, jcapture_BombTextNUMCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD0SpecialAnimationGDResources_Anonymous4 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>GD0SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_BombTextNUMCustomTextAnimationFactory = jcapture_BombTextNUMCustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD0SpecialAnimationGDResources_Anonymous4) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            BombTextNUMCustomTextAnimationFactory := jself.jcapture_BombTextNUMCustomTextAnimationFactory
            _ = BombTextNUMCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(BombTextNUMCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }


var GD0SpecialAnimationGDResources_classInit JavaClassInit
func GD0SpecialAnimationGDResources_EnsureInitialized() {
GD0SpecialAnimationGDResources_classInit.Ensure(func() {
GD0SpecialAnimationGDResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationGDResources_Instance_Access() *any { GD0SpecialAnimationGDResources_EnsureInitialized(); return &amp;GD0SpecialAnimationGDResources_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *objectsGroupsAsString=,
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

//LayoutGDResources name=Title
type GD1SpecialAnimationGDResources struct {
    SpecialAnimation
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    Globals *GD1SpecialAnimationGlobals
    SpecialAnimationResources *GD1SpecialAnimationResources
    AnimationInterfaceFactoryInterfaceFactory *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    BackgroundAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    BackgroundLayerInfo *Rectangle
    BackgroundRectangleArrayOfArrays [][]*Rectangle
    TitleAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    TitleProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    TitleLayerInfo *Rectangle
    TitleRectangleArrayOfArrays [][]*Rectangle
    Instruction1AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Instruction1LayerInfo *Rectangle
    Instruction1RectangleArrayOfArrays [][]*Rectangle
    Instruction2AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Instruction2LayerInfo *Rectangle
    Instruction2RectangleArrayOfArrays [][]*Rectangle
    Instruction1bAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface
    Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface
    Instruction1bLayerInfo *Rectangle
    Instruction1bRectangleArrayOfArrays [][]*Rectangle
    BackgroundGDGameLayerFactory IGDGameLayerFactory
    TitleGDGameLayerFactory IGDGameLayerFactory
    Instruction1GDGameLayerFactory IGDGameLayerFactory
    Instruction2GDGameLayerFactory IGDGameLayerFactory
    Instruction1bGDGameLayerFactory IGDGameLayerFactory
}

var GD1SpecialAnimationGDResources_Instance any 

func (this *GD1SpecialAnimationGDResources) initFields() {
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.SpecialAnimationResources = GD1SpecialAnimationResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.BackgroundGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.TitleGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.Instruction1GDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.Instruction2GDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
    this.Instruction1bGDGameLayerFactory = (*NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY_Access())
}


// throws Exception
func GD1SpecialAnimationGDResources_GetInstanceOrCreate() *GD1SpecialAnimationGDResources {
GD1SpecialAnimationGDResources_EnsureInitialized()

        if (*GD1SpecialAnimationGDResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationGDResources_Instance_Access()) = NewGD1SpecialAnimationGDResources()
        }
        return func() *GD1SpecialAnimationGDResources { value := any((*GD1SpecialAnimationGDResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationGDResources; return zero }; return value.(*GD1SpecialAnimationGDResources) }()
}


func GD1SpecialAnimationGDResources_GetInstance() *GD1SpecialAnimationGDResources {
GD1SpecialAnimationGDResources_EnsureInitialized()

        return func() *GD1SpecialAnimationGDResources { value := any((*GD1SpecialAnimationGDResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationGDResources; return zero }; return value.(*GD1SpecialAnimationGDResources) }()
}


func NewGD1SpecialAnimationGDResources() *GD1SpecialAnimationGDResources {
javaObject := new(GD1SpecialAnimationGDResources)
 return JavaInit_NewGD1SpecialAnimationGDResources(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationGDResources(this *GD1SpecialAnimationGDResources, javaSelf any) *GD1SpecialAnimationGDResources {
GD1SpecialAnimationGDResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var scale float32 = GDConfig_GetInstance().GetScaleThreed(GD1LayoutUtil_GetInstance().Scale); _ = scale
        this.AnimationInterfaceFactoryInterfaceFactory.Init(1)
        var colorAsInt int = 0; _ = colorAsInt
        var basicColor *BasicColor; _ = basicColor
        var size int = 0; _ = size
        var animationInterfaceFactoryInterfaceComposite1 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite1
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite1.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite1 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite1
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite1.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.BackgroundLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        this.BackgroundRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME)
        var BackgroundBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = BackgroundBehaviorList
        this.BackgroundGDGameLayerFactory = NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.BackgroundGDGameLayerList, this.Globals.BackgroundGDGameLayerDestroyedList, []*Group{this.Globals.BackgroundGroupInterface}, BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory_GetInstance())
        var animationInterfaceFactoryInterfaceComposite2 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.TITLE_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite2
        this.TitleAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite2.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite2 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite2
        this.TitleProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite2.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.TitleLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.TITLE_RECTANGLE_NAME)
        this.TitleRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.TITLE_ANIMATION_NAME)
        var TitleBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = TitleBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 178, 0, 0)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var TitleCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.TitleAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = TitleCustomTextAnimationFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        TitleCustomTextAnimationFactory.BasicColor = basicColor
        this.TitleLayerInfo.SetWidth(int((float32(TitleCustomTextAnimationFactory.GetWidth()) / scale)))
        this.TitleLayerInfo.SetHeight((TitleCustomTextAnimationFactory.GetHeight()))
        this.TitleGDGameLayerFactory = NewGD1SpecialAnimationGDResources_Anonymous1(this, scale, TitleCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.TitleGDGameLayerList, this.Globals.TitleGDGameLayerDestroyedList, []*Group{this.Globals.TitleGroupInterface}, TitleBehaviorList, this.TitleAnimationInterfaceFactoryInterfaceArray, this.TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.TitleLayerInfo, this.TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite3 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION1_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite3
        this.Instruction1AnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite3.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite3 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite3
        this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite3.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Instruction1LayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INSTRUCTION1_RECTANGLE_NAME)
        this.Instruction1RectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        var Instruction1BehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Instruction1BehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 250, 251, 133)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var Instruction1CustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.Instruction1AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = Instruction1CustomTextAnimationFactory
        Instruction1CustomTextAnimationFactory.BasicColor = basicColor
        this.Instruction1LayerInfo.SetWidth(int((float32(Instruction1CustomTextAnimationFactory.GetWidth()) / scale)))
        this.Instruction1LayerInfo.SetHeight((Instruction1CustomTextAnimationFactory.GetHeight()))
        this.Instruction1GDGameLayerFactory = NewGD1SpecialAnimationGDResources_Anonymous2(this, scale, Instruction1CustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Instruction1GDGameLayerList, this.Globals.Instruction1GDGameLayerDestroyedList, []*Group{this.Globals.Instruction1GroupInterface}, Instruction1BehaviorList, this.Instruction1AnimationInterfaceFactoryInterfaceArray, this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1LayerInfo, this.Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite4 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION2_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite4
        this.Instruction2AnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite4.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite4 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite4
        this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite4.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Instruction2LayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INSTRUCTION2_RECTANGLE_NAME)
        this.Instruction2RectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        var Instruction2BehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Instruction2BehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 145, 218, 76)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var Instruction2CustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.Instruction2AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = Instruction2CustomTextAnimationFactory
        Instruction2CustomTextAnimationFactory.BasicColor = basicColor
        this.Instruction2LayerInfo.SetWidth(int((float32(Instruction2CustomTextAnimationFactory.GetWidth()) / scale)))
        this.Instruction2LayerInfo.SetHeight((Instruction2CustomTextAnimationFactory.GetHeight()))
        this.Instruction2GDGameLayerFactory = NewGD1SpecialAnimationGDResources_Anonymous3(this, scale, Instruction2CustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Instruction2GDGameLayerList, this.Globals.Instruction2GDGameLayerDestroyedList, []*Group{this.Globals.Instruction2GroupInterface}, Instruction2BehaviorList, this.Instruction2AnimationInterfaceFactoryInterfaceArray, this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction2LayerInfo, this.Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        var animationInterfaceFactoryInterfaceComposite5 *AnimationInterfaceFactoryInterfaceComposite = func() *AnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)); if value == nil { var zero *AnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*AnimationInterfaceFactoryInterfaceComposite) }(); _ = animationInterfaceFactoryInterfaceComposite5
        this.Instruction1bAnimationInterfaceFactoryInterfaceArray = func() []AnimationInterfaceFactoryInterface { value := any(animationInterfaceFactoryInterfaceComposite5.GetAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []AnimationInterfaceFactoryInterface; return zero }; return value.([]AnimationInterfaceFactoryInterface) }()
        var baseAnimationInterfaceFactoryInterfaceComposite5 *BaseAnimationInterfaceFactoryInterfaceComposite = (func() *BaseAnimationInterfaceFactoryInterfaceComposite { value := any(this.AnimationInterfaceFactoryInterfaceFactory.GetBasicAnimationInterfaceFactoryInstance(this.SpecialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)); if value == nil { var zero *BaseAnimationInterfaceFactoryInterfaceComposite; return zero }; return value.(*BaseAnimationInterfaceFactoryInterfaceComposite) }()); _ = baseAnimationInterfaceFactoryInterfaceComposite5
        this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = func() []BasicAnimationInterfaceFactoryInterface { value := any(baseAnimationInterfaceFactoryInterfaceComposite5.GetBasicAnimationInterfaceFactoryInterfaceArray()); if value == nil { var zero []BasicAnimationInterfaceFactoryInterface; return zero }; return value.([]BasicAnimationInterfaceFactoryInterface) }()
        this.Instruction1bLayerInfo = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangle(this.SpecialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME)
        this.Instruction1bRectangleArrayOfArrays = this.AnimationInterfaceFactoryInterfaceFactory.GetRectangleArrayOfArrays(this.SpecialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        var Instruction1bBehaviorList IBasicArrayList = NewBasicArrayListD(); _ = Instruction1bBehaviorList
        colorAsInt = this.BasicColorUtil.GetARGB(255, 250, 251, 133)
        basicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(colorAsInt)
        var Instruction1bCustomTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(this.Instruction1bAnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = Instruction1bCustomTextAnimationFactory
        Instruction1bCustomTextAnimationFactory.BasicColor = basicColor
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        this.Instruction1bLayerInfo.SetWidth(int((float32(Instruction1bCustomTextAnimationFactory.GetWidth()) / scale)))
        this.Instruction1bLayerInfo.SetHeight((Instruction1bCustomTextAnimationFactory.GetHeight()))
        this.Instruction1bGDGameLayerFactory = NewGD1SpecialAnimationGDResources_Anonymous4(this, scale, Instruction1bCustomTextAnimationFactory, NewGDCustomGameLayerFactory(NullAnimationFactory_GetFactoryInstance(), this.Globals.Instruction1bGDGameLayerList, this.Globals.Instruction1bGDGameLayerDestroyedList, []*Group{this.Globals.Instruction1bGroupInterface}, Instruction1bBehaviorList, this.Instruction1bAnimationInterfaceFactoryInterfaceArray, this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1bLayerInfo, this.Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory_GetInstance()))
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD1SpecialAnimationGDResources_Anonymous1 struct {
    GDCustomGameLayerFactory
    Outer *GD1SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_TitleCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD1SpecialAnimationGDResources_Anonymous1(outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_TitleCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous1 {
javaObject := new(GD1SpecialAnimationGDResources_Anonymous1)
 return JavaInit_NewGD1SpecialAnimationGDResources_Anonymous1(javaObject, javaObject, outer, jcapture_scale, jcapture_TitleCustomTextAnimationFactory, base) }
func JavaInit_NewGD1SpecialAnimationGDResources_Anonymous1(this *GD1SpecialAnimationGDResources_Anonymous1, javaSelf any, outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_TitleCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous1 {
GD1SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_TitleCustomTextAnimationFactory = jcapture_TitleCustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD1SpecialAnimationGDResources_Anonymous1) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            TitleCustomTextAnimationFactory := jself.jcapture_TitleCustomTextAnimationFactory
            _ = TitleCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(TitleCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD1SpecialAnimationGDResources_Anonymous2 struct {
    GDCustomGameLayerFactory
    Outer *GD1SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_Instruction1CustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD1SpecialAnimationGDResources_Anonymous2(outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction1CustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous2 {
javaObject := new(GD1SpecialAnimationGDResources_Anonymous2)
 return JavaInit_NewGD1SpecialAnimationGDResources_Anonymous2(javaObject, javaObject, outer, jcapture_scale, jcapture_Instruction1CustomTextAnimationFactory, base) }
func JavaInit_NewGD1SpecialAnimationGDResources_Anonymous2(this *GD1SpecialAnimationGDResources_Anonymous2, javaSelf any, outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction1CustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous2 {
GD1SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_Instruction1CustomTextAnimationFactory = jcapture_Instruction1CustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD1SpecialAnimationGDResources_Anonymous2) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            Instruction1CustomTextAnimationFactory := jself.jcapture_Instruction1CustomTextAnimationFactory
            _ = Instruction1CustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(Instruction1CustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD1SpecialAnimationGDResources_Anonymous3 struct {
    GDCustomGameLayerFactory
    Outer *GD1SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_Instruction2CustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD1SpecialAnimationGDResources_Anonymous3(outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction2CustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous3 {
javaObject := new(GD1SpecialAnimationGDResources_Anonymous3)
 return JavaInit_NewGD1SpecialAnimationGDResources_Anonymous3(javaObject, javaObject, outer, jcapture_scale, jcapture_Instruction2CustomTextAnimationFactory, base) }
func JavaInit_NewGD1SpecialAnimationGDResources_Anonymous3(this *GD1SpecialAnimationGDResources_Anonymous3, javaSelf any, outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction2CustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous3 {
GD1SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_Instruction2CustomTextAnimationFactory = jcapture_Instruction2CustomTextAnimationFactory
    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD1SpecialAnimationGDResources_Anonymous3) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            Instruction2CustomTextAnimationFactory := jself.jcapture_Instruction2CustomTextAnimationFactory
            _ = Instruction2CustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(Instruction2CustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }

// Java anonymous class body: new GDCustomGameLayerFactory() { ... }
type GD1SpecialAnimationGDResources_Anonymous4 struct {
    GDCustomGameLayerFactory
    Outer *GD1SpecialAnimationGDResources
    jcapture_scale float32
    jcapture_Instruction1bCustomTextAnimationFactory *CustomTextAnimationFactory
    jfield_pointFactory *PointFactory
}

func NewGD1SpecialAnimationGDResources_Anonymous4(outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction1bCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous4 {
javaObject := new(GD1SpecialAnimationGDResources_Anonymous4)
 return JavaInit_NewGD1SpecialAnimationGDResources_Anonymous4(javaObject, javaObject, outer, jcapture_scale, jcapture_Instruction1bCustomTextAnimationFactory, base) }
func JavaInit_NewGD1SpecialAnimationGDResources_Anonymous4(this *GD1SpecialAnimationGDResources_Anonymous4, javaSelf any, outer *GD1SpecialAnimationGDResources, jcapture_scale float32, jcapture_Instruction1bCustomTextAnimationFactory *CustomTextAnimationFactory, base *GDCustomGameLayerFactory) *GD1SpecialAnimationGDResources_Anonymous4 {
GD1SpecialAnimationGDResources_EnsureInitialized()

    
    this.GDCustomGameLayerFactory = *base
this.GDCustomGameLayerFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jcapture_scale = jcapture_scale
    this.jcapture_Instruction1bCustomTextAnimationFactory = jcapture_Instruction1bCustomTextAnimationFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    this.jfield_pointFactory = PointFactory_GetInstance()
    return this
}

        func (jself *GD1SpecialAnimationGDResources_Anonymous4) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

            this := jself.Outer
            _ = this
            jfield_pointFactory := jself.jfield_pointFactory
            _ = jfield_pointFactory
            scale := jself.jcapture_scale
            _ = scale
            Instruction1bCustomTextAnimationFactory := jself.jcapture_Instruction1bCustomTextAnimationFactory
            _ = Instruction1bCustomTextAnimationFactory
                var customTextAnimationFactory *CustomTextAnimationFactory = func() *CustomTextAnimationFactory { value := any(jself.AnimationInterfaceFactoryInterfaceArray[0]); if value == nil { var zero *CustomTextAnimationFactory; return zero }; return value.(*CustomTextAnimationFactory) }(); _ = customTextAnimationFactory
                gdObject.GDObject_().Width = int((float32(Instruction1bCustomTextAnimationFactory.GetWidth()) / scale))
                gdObject.GDObject_().Height = (customTextAnimationFactory.GetHeight())
                var rectangle *Rectangle = NewRectangle(jfield_pointFactory.ZERO_ZERO, int((jself.LayerInfo.GetWidth())), int((jself.LayerInfo.GetHeight()))); _ = rectangle
                return rectangle
        }


var GD1SpecialAnimationGDResources_classInit JavaClassInit
func GD1SpecialAnimationGDResources_EnsureInitialized() {
GD1SpecialAnimationGDResources_classInit.Ensure(func() {
GD1SpecialAnimationGDResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationGDResources_Instance_Access() *any { GD1SpecialAnimationGDResources_EnsureInitialized(); return &amp;GD1SpecialAnimationGDResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
