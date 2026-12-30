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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory
    PointFactory *PointFactory
    SpecialAnimationResources *GD0SpecialAnimationResources
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    AnimationScale int
}


func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) initFields() {
    this.PointFactory = PointFactory_GetInstance()
    this.SpecialAnimationResources = GD0SpecialAnimationResources_GetInstance()
    this.Scale = GD0LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
    this.AnimationScale = 1
}


func NewGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(hashtable *ABHashtable[any, any], rectangleHashtable *ABHashtable[any, any], rectangleArrayHashtable *ABHashtable[any, any]) *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject, hashtable, rectangleHashtable, rectangleArrayHashtable) }
func JavaInit_NewGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any, hashtable *ABHashtable[any, any], rectangleHashtable *ABHashtable[any, any], rectangleArrayHashtable *ABHashtable[any, any]) *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, "Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        this.initFields()
    return this
}


// throws Exception
func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.Init_Java(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_Java(imageCache IImageCache, level int) {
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
            var NaN int = 0; _ = NaN
            var angleIncrement int16 = 1; _ = angleIncrement
            return
        }(); tryControl1 == 1 {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level == 1 {
            return true
        }
        return false
}


func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        var graphicsFeatureFactory *GraphicsFeatureFactory = GraphicsFeatureFactory_GetInstance(); _ = graphicsFeatureFactory
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        if features.IsFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.IsFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.IsDefault(openGLFeatureFactory.OPENGL) &amp;&amp; (features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D)) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

type GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory
    PointFactory *PointFactory
    SpecialAnimationResources *GD1SpecialAnimationResources
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    AnimationScale int
}


func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) initFields() {
    this.PointFactory = PointFactory_GetInstance()
    this.SpecialAnimationResources = GD1SpecialAnimationResources_GetInstance()
    this.Scale = GD1LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
    this.AnimationScale = 1
}


func NewGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(hashtable *ABHashtable[any, any], rectangleHashtable *ABHashtable[any, any], rectangleArrayHashtable *ABHashtable[any, any]) *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject, hashtable, rectangleHashtable, rectangleArrayHashtable) }
func JavaInit_NewGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any, hashtable *ABHashtable[any, any], rectangleHashtable *ABHashtable[any, any], rectangleArrayHashtable *ABHashtable[any, any]) *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&amp;this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, "Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        this.initFields()
    return this
}


// throws Exception
func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.Init_Java(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_Java(imageCache IImageCache, level int) {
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
            var NaN int = 0; _ = NaN
            var angleIncrement int16 = 1; _ = angleIncrement
            return
        }(); tryControl1 == 1 {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level == 1 {
            return true
        }
        return false
}


func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        var graphicsFeatureFactory *GraphicsFeatureFactory = GraphicsFeatureFactory_GetInstance(); _ = graphicsFeatureFactory
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        if features.IsFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.IsFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.IsDefault(openGLFeatureFactory.OPENGL) &amp;&amp; (features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D)) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
