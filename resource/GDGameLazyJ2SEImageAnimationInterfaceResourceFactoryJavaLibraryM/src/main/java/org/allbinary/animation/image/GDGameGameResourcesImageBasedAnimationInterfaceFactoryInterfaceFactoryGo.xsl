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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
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

type GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory
    StringUtil *StringUtil
    PointFactory *PointFactory
    SpecialAnimationResources *GD0SpecialAnimationResources
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    AnimationScale int
    NaN int
    AngleIncrement int16
    SequenceArray []int
}


func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.SpecialAnimationResources = GD0SpecialAnimationResources_GetInstance()
    this.Scale = GD0LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
    this.AnimationScale = 1
    this.NaN = 0
    this.AngleIncrement = 1
    this.SequenceArray = []int{-1}
}


func NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject) }
func JavaInit_NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any) *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, "Game Image Animations", StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable())
        this.initFields()
    return this
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.Init_Java(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_Java(imageCache IImageCache, level int) {
imageCache = JavaDesktopDynamic(imageCache)

        if this.IsInitialized() {
            return
        }
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var gameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance(); _ = gameTickDisplayInfoSingleton
            this.AddInvader1SpriteAnimations(imageCache)
            this.AddInvader2SpriteAnimations(imageCache)
            this.AddInvader3SpriteAnimations(imageCache)
            this.AddShipSpriteAnimations(imageCache)
            this.AddBackgroundSpriteAnimations(imageCache)
            this.AddBulletSpriteAnimations(imageCache)
            this.AddLeftSpriteAnimations(imageCache)
            this.AddRightSpriteAnimations(imageCache)
            this.AddFireSpriteAnimations(imageCache)
            this.AddScoreTEXTTextObjectAnimations(imageCache)
            this.AddScoreNUMTextObjectAnimations(imageCache)
            this.AddUFOSpriteAnimations(imageCache)
            this.AddBombSpriteAnimations(imageCache)
            this.AddCountTextObjectAnimations(imageCache)
            this.AddBombTextNUMTextObjectAnimations(imageCache)
            this.AddBaseSpriteAnimations(imageCache)
            NewGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.GetHashtable(), this.GetRectangleHashtable(), this.GetRectangleArrayOfArraysHashtable()).Init(-1)
            return
        }(); tryControl1 == 1 {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInvader1SpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Invader1ImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.INVADER1_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = Invader1ImageArray
        if Invader1ImageArray == nil {
            panic(errors.New(JavaDesktopString("Invader1ImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("Invader1ImageArray found", this, this.CommonStrings.INIT)
        }
        var Invader1AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 0, NewAllBinaryJ2SEImageRotationAnimationFactory(Invader1ImageArray[0], Invader1ImageArray[0].GetWidth(), Invader1ImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(-1, 1000), true))}; _ = Invader1AnimationInterfaceFactoryInterfaceArray
        var Invader1ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Invader1ProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.INVADER1_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Invader1AnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        var Invader1LayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Invader1ImageArray[0].GetHeight(), Invader1ImageArray[0].GetHeight()); _ = Invader1LayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INVADER1_RECTANGLE_NAME, Invader1LayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInvader2SpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Invader2ImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.INVADER2_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = Invader2ImageArray
        if Invader2ImageArray == nil {
            panic(errors.New(JavaDesktopString("Invader2ImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("Invader2ImageArray found", this, this.CommonStrings.INIT)
        }
        var Invader2AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 1, NewAllBinaryJ2SEImageRotationAnimationFactory(Invader2ImageArray[0], Invader2ImageArray[0].GetWidth(), Invader2ImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = Invader2AnimationInterfaceFactoryInterfaceArray
        var Invader2ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Invader2ProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.INVADER2_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Invader2AnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        var Invader2LayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Invader2ImageArray[0].GetHeight(), Invader2ImageArray[0].GetHeight()); _ = Invader2LayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INVADER2_RECTANGLE_NAME, Invader2LayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Invader21CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((48 - 0)) * hackScale)), int((float32((48 - 0)) * hackScale))); _ = Invader21CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Invader21CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInvader3SpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Invader3ImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.INVADER3_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = Invader3ImageArray
        if Invader3ImageArray == nil {
            panic(errors.New(JavaDesktopString("Invader3ImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("Invader3ImageArray found", this, this.CommonStrings.INIT)
        }
        var Invader3AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 2, NewAllBinaryJ2SEImageRotationAnimationFactory(Invader3ImageArray[0], Invader3ImageArray[0].GetWidth(), Invader3ImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = Invader3AnimationInterfaceFactoryInterfaceArray
        var Invader3ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Invader3ProceduralAnimationInterfaceFactoryInterfaceArray
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.Add(this.SpecialAnimationResources.INVADER3_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Invader3AnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        var Invader3LayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Invader3ImageArray[0].GetHeight(), Invader3ImageArray[0].GetHeight()); _ = Invader3LayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INVADER3_RECTANGLE_NAME, Invader3LayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Invader31CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((48 - 0)) * hackScale)), int((float32((48 - 0)) * hackScale))); _ = Invader31CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Invader31CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddShipSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var ShipImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.SHIP_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = ShipImageArray
        if ShipImageArray == nil {
            panic(errors.New(JavaDesktopString("ShipImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("ShipImageArray found", this, this.CommonStrings.INIT)
        }
        var ShipAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 3, NewAllBinaryJ2SEImageRotationAnimationFactory(ShipImageArray[0], ShipImageArray[0].GetWidth(), ShipImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = ShipAnimationInterfaceFactoryInterfaceArray
        var ShipProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = ShipProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.SHIP_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(ShipAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        var ShipLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), ShipImageArray[0].GetWidth(), ShipImageArray[0].GetHeight()); _ = ShipLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.SHIP_RECTANGLE_NAME, ShipLayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBackgroundSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BackgroundImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = BackgroundImageArray
        if BackgroundImageArray == nil {
            panic(errors.New(JavaDesktopString("BackgroundImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("BackgroundImageArray found", this, this.CommonStrings.INIT)
        }
        var BackgroundAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(this, NewLazyImageRotationAnimationFactory(1, 4, NewAllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].GetWidth(), BackgroundImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true)))}; _ = BackgroundAnimationInterfaceFactoryInterfaceArray
        var BackgroundProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BackgroundProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        var BackgroundLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), 1000, 600); _ = BackgroundLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var autoScale float32 = 1.0; _ = autoScale
        var newX float32 = (float32(BackgroundLayerInfo.GetWidth()) * 1.44 - float32(BackgroundLayerInfo.GetWidth())) / 2.0; _ = newX
        var newY float32 = (float32(BackgroundLayerInfo.GetHeight()) * 1.44 - float32(BackgroundLayerInfo.GetHeight())) / 2.0; _ = newY
        var BackgroundRotationCollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((newX * 3.0 * autoScale)), int((newY * 3.0 * autoScale))), int((float32(BackgroundLayerInfo.GetWidth() * 3) * autoScale)), int((float32(BackgroundLayerInfo.GetHeight() * 3) * autoScale))); _ = BackgroundRotationCollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = BackgroundRotationCollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBulletSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BulletImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.BULLET_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = BulletImageArray
        if BulletImageArray == nil {
            panic(errors.New(JavaDesktopString("BulletImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("BulletImageArray found", this, this.CommonStrings.INIT)
        }
        var BulletAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 5, NewAllBinaryJ2SEImageRotationAnimationFactory(BulletImageArray[0], BulletImageArray[0].GetWidth(), BulletImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = BulletAnimationInterfaceFactoryInterfaceArray
        var BulletProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BulletProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BULLET_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BulletAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        var BulletLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), BulletImageArray[0].GetHeight(), BulletImageArray[0].GetHeight()); _ = BulletLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BULLET_RECTANGLE_NAME, BulletLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Bullet1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((8 - 0)) * hackScale)), int((float32((8 - 0)) * hackScale))); _ = Bullet1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Bullet1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.BULLET_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddLeftSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var LeftImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.LEFT_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = LeftImageArray
        if LeftImageArray == nil {
            panic(errors.New(JavaDesktopString("LeftImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("LeftImageArray found", this, this.CommonStrings.INIT)
        }
        var LeftAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 6, NewAllBinaryJ2SEImageRotationAnimationFactory(LeftImageArray[0], LeftImageArray[0].GetWidth(), LeftImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = LeftAnimationInterfaceFactoryInterfaceArray
        var LeftProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = LeftProceduralAnimationInterfaceFactoryInterfaceArray
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.Add(this.SpecialAnimationResources.LEFT_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(LeftAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        var LeftLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), 128, 128); _ = LeftLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.LEFT_RECTANGLE_NAME, LeftLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var autoScale float32 = 1.0; _ = autoScale
        var newX float32 = (float32(LeftLayerInfo.GetWidth()) * 1.44 - float32(LeftLayerInfo.GetWidth())) / 2.0; _ = newX
        var newY float32 = (float32(LeftLayerInfo.GetHeight()) * 1.44 - float32(LeftLayerInfo.GetHeight())) / 2.0; _ = newY
        var LeftRotationCollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((newX * 3.0 * autoScale)), int((newY * 3.0 * autoScale))), int((float32(LeftLayerInfo.GetWidth() * 3) * autoScale)), int((float32(LeftLayerInfo.GetHeight() * 3) * autoScale))); _ = LeftRotationCollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = LeftRotationCollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.LEFT_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRightSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var RightImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.RIGHT_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = RightImageArray
        if RightImageArray == nil {
            panic(errors.New(JavaDesktopString("RightImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("RightImageArray found", this, this.CommonStrings.INIT)
        }
        var RightAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 7, NewAllBinaryJ2SEImageRotationAnimationFactory(RightImageArray[0], RightImageArray[0].GetWidth(), RightImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = RightAnimationInterfaceFactoryInterfaceArray
        var RightProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = RightProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.RIGHT_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(RightAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(RightProceduralAnimationInterfaceFactoryInterfaceArray))
        var RightLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), 128, 128); _ = RightLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.RIGHT_RECTANGLE_NAME, RightLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Right1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((512 - 0)) * hackScale)), int((float32((512 - 0)) * hackScale))); _ = Right1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Right1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddFireSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var FireImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.FIRE_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = FireImageArray
        if FireImageArray == nil {
            panic(errors.New(JavaDesktopString("FireImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("FireImageArray found", this, this.CommonStrings.INIT)
        }
        var FireAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 8, NewAllBinaryJ2SEImageRotationAnimationFactory(FireImageArray[0], FireImageArray[0].GetWidth(), FireImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = FireAnimationInterfaceFactoryInterfaceArray
        var FireProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = FireProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.FIRE_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(FireAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(FireProceduralAnimationInterfaceFactoryInterfaceArray))
        var FireLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), 128, 128); _ = FireLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.FIRE_RECTANGLE_NAME, FireLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var autoScale float32 = 1.0; _ = autoScale
        var newX float32 = (float32(FireLayerInfo.GetWidth()) * 1.44 - float32(FireLayerInfo.GetWidth())) / 2.0; _ = newX
        var newY float32 = (float32(FireLayerInfo.GetHeight()) * 1.44 - float32(FireLayerInfo.GetHeight())) / 2.0; _ = newY
        var FireRotationCollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((newX * 3.0 * autoScale)), int((newY * 3.0 * autoScale))), int((float32(FireLayerInfo.GetWidth() * 3) * autoScale)), int((float32(FireLayerInfo.GetHeight() * 3) * autoScale))); _ = FireRotationCollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = FireRotationCollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.FIRE_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddScoreTEXTTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var ScoreTEXTTextAnimationSize int = (20 * 3 / 2); _ = ScoreTEXTTextAnimationSize
        var ScoreTEXTAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("SCORE:", ScoreTEXTTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = ScoreTEXTAnimationInterfaceFactoryInterfaceArray
        var ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.SCORETEXT_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        var ScoreTEXTLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), ScoreTEXTTextAnimationSize * (12 - 1), ScoreTEXTTextAnimationSize); _ = ScoreTEXTLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddScoreNUMTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var ScoreNUMTextAnimationSize int = (20 * 3 / 2); _ = ScoreNUMTextAnimationSize
        var ScoreNUMAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("00000", ScoreNUMTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = ScoreNUMAnimationInterfaceFactoryInterfaceArray
        var ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.SCORENUM_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        var ScoreNUMLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), ScoreNUMTextAnimationSize * (12 - 1), ScoreNUMTextAnimationSize); _ = ScoreNUMLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddUFOSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var UFOImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.UFO_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = UFOImageArray
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        if UFOImageArray == nil {
            panic(errors.New(JavaDesktopString("UFOImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("UFOImageArray found", this, this.CommonStrings.INIT)
        }
        var UFOAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 11, NewAllBinaryJ2SEImageRotationAnimationFactory(UFOImageArray[0], UFOImageArray[0].GetWidth(), UFOImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = UFOAnimationInterfaceFactoryInterfaceArray
        var UFOProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = UFOProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.UFO_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(UFOAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        var UFOLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), UFOImageArray[0].GetHeight(), UFOImageArray[0].GetHeight()); _ = UFOLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.UFO_RECTANGLE_NAME, UFOLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var UFO1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((64 - 0)) * hackScale)), int((float32((64 - 0)) * hackScale))); _ = UFO1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.UFO_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBombSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BombImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.BOMB_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = BombImageArray
        if BombImageArray == nil {
            panic(errors.New(JavaDesktopString("BombImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("BombImageArray found", this, this.CommonStrings.INIT)
        }
        var BombAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 12, NewAllBinaryJ2SEImageRotationAnimationFactory(BombImageArray[0], BombImageArray[0].GetWidth(), BombImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = BombAnimationInterfaceFactoryInterfaceArray
        var BombProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BombProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BOMB_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BombAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BombProceduralAnimationInterfaceFactoryInterfaceArray))
        var BombLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), BombImageArray[0].GetHeight(), BombImageArray[0].GetHeight()); _ = BombLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BOMB_RECTANGLE_NAME, BombLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Bomb1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((16 - 0)) * hackScale)), int((float32((16 - 0)) * hackScale))); _ = Bomb1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Bomb1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.BOMB_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddCountTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var CountTextAnimationSize int = (20 * 3 / 2); _ = CountTextAnimationSize
        var CountAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("24", CountTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = CountAnimationInterfaceFactoryInterfaceArray
        var CountProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = CountProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.COUNT_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(CountAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(CountProceduralAnimationInterfaceFactoryInterfaceArray))
        var CountLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), CountTextAnimationSize * (12 - 1), CountTextAnimationSize); _ = CountLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.COUNT_RECTANGLE_NAME, CountLayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBombTextNUMTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BombTextNUMTextAnimationSize int = (20 * 3 / 2); _ = BombTextNUMTextAnimationSize
        var BombTextNUMAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("Text", BombTextNUMTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = BombTextNUMAnimationInterfaceFactoryInterfaceArray
        var BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        var BombTextNUMLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), BombTextNUMTextAnimationSize * (12 - 1), BombTextNUMTextAnimationSize); _ = BombTextNUMLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo)
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBaseSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BaseImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.BASE_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = BaseImageArray
        if BaseImageArray == nil {
            panic(errors.New(JavaDesktopString("BaseImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("BaseImageArray found", this, this.CommonStrings.INIT)
        }
        var BaseAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewLazyImageRotationAnimationFactory(1, 15, NewAllBinaryJ2SEImageRotationAnimationFactory(BaseImageArray[0], BaseImageArray[0].GetWidth(), BaseImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true))}; _ = BaseAnimationInterfaceFactoryInterfaceArray
        var BaseProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BaseProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BASE_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BaseAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        var BaseLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), BaseImageArray[0].GetHeight(), BaseImageArray[0].GetHeight()); _ = BaseLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BASE_RECTANGLE_NAME, BaseLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Base1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((5 - 0)) * hackScale)), int((float32((8 - 0)) * hackScale))); _ = Base1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Base1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.BASE_ANIMATION_NAME, rectangleArrayOfArrays)
}


func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        if level == ResourceLoadingLevelFactory_GetInstance().LOAD_GAME.GetLevel() {
            return true
        } else {
            return this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.IsLoadingLevel(level)
        }
    panic("unreachable")
}


func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) &amp;&amp; features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}

// Java anonymous class body: new LazyImageRotationAnimationFactory() { ... }
type GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 struct {
    LazyImageRotationAnimationFactory
    Outer *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
}

func NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(outer *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, base *LazyImageRotationAnimationFactory) *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 {
javaObject := new(GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1)
 return JavaInit_NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(this *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1, javaSelf any, outer *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, base *LazyImageRotationAnimationFactory) *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 {
    
    this.LazyImageRotationAnimationFactory = *base
this.LazyImageRotationAnimationFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    return this
}

        func (jself *GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1) SetInitialScale(scaleProperties *ScaleProperties) {
            this := jself.Outer
            _ = this
                var scaleProperties1 *ScaleProperties = NewScaleProperties(); _ = scaleProperties1
                scaleProperties1.ShouldScale = scaleProperties.ShouldScale
                scaleProperties1.ScaleX = scaleProperties.ScaleX * 116.0 / 100.0
                scaleProperties1.ScaleY = scaleProperties.ScaleY * 116.0 / 100.0
                scaleProperties1.ScaleWidth = scaleProperties.ScaleWidth * 116 / 100
                scaleProperties1.ScaleHeight = scaleProperties.ScaleHeight * 116 / 100
                jself.LazyImageRotationAnimationFactory.SetInitialScale(scaleProperties1)
        }

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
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

type GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory
    StringUtil *StringUtil
    PointFactory *PointFactory
    SpecialAnimationResources *GD1SpecialAnimationResources
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    AnimationScale int
    NaN int
    AngleIncrement int16
    SequenceArray []int
}


func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.SpecialAnimationResources = GD1SpecialAnimationResources_GetInstance()
    this.Scale = GD1LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
    this.AnimationScale = 1
    this.NaN = 0
    this.AngleIncrement = 1
    this.SequenceArray = []int{-1}
}


func NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject) }
func JavaInit_NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any) *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, "Game Image Animations", StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable())
        this.initFields()
    return this
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.Init_Java(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_Java(imageCache IImageCache, level int) {
imageCache = JavaDesktopDynamic(imageCache)

        if this.IsInitialized() {
            return
        }
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var gameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance(); _ = gameTickDisplayInfoSingleton
            this.AddBackgroundSpriteAnimations(imageCache)
            this.AddTitleTextObjectAnimations(imageCache)
            this.AddInstruction1TextObjectAnimations(imageCache)
            this.AddInstruction2TextObjectAnimations(imageCache)
            this.AddInstruction1bTextObjectAnimations(imageCache)
            NewGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.GetHashtable(), this.GetRectangleHashtable(), this.GetRectangleArrayOfArraysHashtable()).Init(-1)
            return
        }(); tryControl1 == 1 {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddBackgroundSpriteAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var BackgroundImageArray []IImage = func() []IImage { value := any(imageCache.GetHashtableP().Get(this.SpecialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }(); _ = BackgroundImageArray
        if BackgroundImageArray == nil {
            panic(errors.New(JavaDesktopString("BackgroundImageArray was null (This happens 1 time during the initial loading)")))
        } else {
            this.LogUtil.PutF("BackgroundImageArray found", this, this.CommonStrings.INIT)
        }
        var BackgroundAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(this, NewLazyImageRotationAnimationFactory(2, 0, NewAllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].GetWidth(), BackgroundImageArray[0].GetHeight(), this.AngleIncrement, NewIndexedAnimationBehaviorFactory(1, 1000), true)))}; _ = BackgroundAnimationInterfaceFactoryInterfaceArray
        var BackgroundProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = BackgroundProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        var BackgroundLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), 1077, 557); _ = BackgroundLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo)
        var rectangleArrayOfArrays [][]*Rectangle = func() [][]*Rectangle { array := make([][]*Rectangle, 1); for index := range array { array[index] = make([]*Rectangle, 360) }; return array }(); _ = rectangleArrayOfArrays
        var hackScale float32 = this.Scale; _ = hackScale
        var Background1CollisionMask *Rectangle = NewRectangle(this.PointFactory.CreateXY(int((0.0 * hackScale)), int((0.0 * hackScale))), int((float32((2250 - 0)) * hackScale)), int((float32((1500 - 0)) * hackScale))); _ = Background1CollisionMask
        for index2 := int(0); index2 &lt; 1; index2++ {
            for index := int(0); index &lt; 360; index++ {
                rectangleArrayOfArrays[index2][index] = Background1CollisionMask
            }
        }
        this.AddRectangleArrayOfArrays(this.SpecialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddTitleTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var TitleTextAnimationSize int = (34 * 3 / 2); _ = TitleTextAnimationSize
        var TitleAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("Mini Space Invaders", TitleTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = TitleAnimationInterfaceFactoryInterfaceArray
        var TitleProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = TitleProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.TITLE_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(TitleAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        var TitleLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), TitleTextAnimationSize * (12 - 1), TitleTextAnimationSize); _ = TitleLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.TITLE_RECTANGLE_NAME, TitleLayerInfo)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInstruction1TextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Instruction1TextAnimationSize int = (20 * 3 / 2); _ = Instruction1TextAnimationSize
        var Instruction1AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = Instruction1AnimationInterfaceFactoryInterfaceArray
        var Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.INSTRUCTION1_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Instruction1AnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        var Instruction1LayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Instruction1TextAnimationSize * (12 - 1), Instruction1TextAnimationSize); _ = Instruction1LayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInstruction2TextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Instruction2TextAnimationSize int = (28 * 3 / 2); _ = Instruction2TextAnimationSize
        var Instruction2AnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("Touch or press any key to start.", Instruction2TextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = Instruction2AnimationInterfaceFactoryInterfaceArray
        var Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        this.Add(this.SpecialAnimationResources.INSTRUCTION2_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Instruction2AnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        var Instruction2LayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Instruction2TextAnimationSize * (12 - 1), Instruction2TextAnimationSize); _ = Instruction2LayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo)
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddInstruction1bTextObjectAnimations(imageCache IImageCache) {
imageCache = JavaDesktopDynamic(imageCache)

        var Instruction1bTextAnimationSize int = (20 * 3 / 2); _ = Instruction1bTextAnimationSize
        var Instruction1bAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface = []AnimationInterfaceFactoryInterface{NewCustomTextAnimationFactory("Mobile - Use touch controls", Instruction1bTextAnimationSize, AnimationBehaviorFactory_GetInstance())}; _ = Instruction1bAnimationInterfaceFactoryInterfaceArray
        var Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface = make([]BasicAnimationInterfaceFactoryInterface, 0); _ = Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray
        this.Add(this.SpecialAnimationResources.INSTRUCTION1B_ANIMATION_NAME, NewAnimationInterfaceFactoryInterfaceComposite(Instruction1bAnimationInterfaceFactoryInterfaceArray))
        this.Add(this.SpecialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, NewBaseAnimationInterfaceFactoryInterfaceComposite(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        var Instruction1bLayerInfo *Rectangle = NewRectangle(this.PointFactory.CreateXY(0, 0), Instruction1bTextAnimationSize * (12 - 1), Instruction1bTextAnimationSize); _ = Instruction1bLayerInfo
        this.AddRectangle(this.SpecialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo)
}


func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level == ResourceLoadingLevelFactory_GetInstance().LOAD_GAME.GetLevel() {
            return true
        } else {
            return this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.IsLoadingLevel(level)
        }
    panic("unreachable")
}


func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) &amp;&amp; features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}

// Java anonymous class body: new LazyImageRotationAnimationFactory() { ... }
type GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 struct {
    LazyImageRotationAnimationFactory
    Outer *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
}

func NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(outer *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, base *LazyImageRotationAnimationFactory) *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 {
javaObject := new(GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1)
 return JavaInit_NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1(this *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1, javaSelf any, outer *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, base *LazyImageRotationAnimationFactory) *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1 {
    
    this.LazyImageRotationAnimationFactory = *base
this.LazyImageRotationAnimationFactory.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    return this
}

        func (jself *GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anonymous1) SetInitialScale(scaleProperties *ScaleProperties) {
            this := jself.Outer
            _ = this
                var scaleProperties1 *ScaleProperties = NewScaleProperties(); _ = scaleProperties1
                scaleProperties1.ShouldScale = scaleProperties.ShouldScale
                scaleProperties1.ScaleX = scaleProperties.ScaleX * 116.0 / 100.0
                scaleProperties1.ScaleY = scaleProperties.ScaleY * 116.0 / 100.0
                scaleProperties1.ScaleWidth = scaleProperties.ScaleWidth * 116 / 100
                scaleProperties1.ScaleHeight = scaleProperties.ScaleHeight * 116 / 100
                jself.LazyImageRotationAnimationFactory.SetInitialScale(scaleProperties1)
        }

</xsl:text>
</xsl:template>
</xsl:stylesheet>
