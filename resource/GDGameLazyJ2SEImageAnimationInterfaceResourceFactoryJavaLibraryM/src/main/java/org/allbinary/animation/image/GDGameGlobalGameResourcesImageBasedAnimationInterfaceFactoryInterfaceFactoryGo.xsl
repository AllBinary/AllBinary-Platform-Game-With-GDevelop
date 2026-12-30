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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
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

type GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory
    PointFactory *PointFactory
    SpecialAnimationResources *GDGlobalSpecialAnimationResources
    Scale float32
    NaN int
    AngleIncrement int16
    SequenceArray []int
}


func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) initFields() {
    this.PointFactory = PointFactory_GetInstance()
    this.SpecialAnimationResources = GDGlobalSpecialAnimationResources_GetInstance()
    this.Scale = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
    this.NaN = 0
    this.AngleIncrement = 1
    this.SequenceArray = []int{-1}
}


func NewGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    this := &amp;GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory{}
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory = *NewBaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable())
        this.initFields()
    return this
}


// throws Exception
func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_1(level int) {
        this.Init(ImageCacheFactory_GetInstance(), level)
}

// Java overloads of GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init
func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(args ...any) {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 1 &amp;&amp; Java_IsArg[int](args[0], pass) {
            this.Init_1(Java_Arg[int](args[0]))
            return
        }
        if len(args) == 2 &amp;&amp; Java_IsArg[IImageCache](args[0], pass) &amp;&amp; Java_IsArg[int](args[1], pass) {
            this.Init_2(Java_Arg[IImageCache](args[0]), Java_Arg[int](args[1]))
            return
        }
    }
    panic("No Java overload of GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init for the arguments")
}


// throws Exception
func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init_2(imageCache IImageCache, level int) {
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
            return
        }(); tryControl1 == 1 {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level == ResourceLoadingLevelFactory_GetInstance().LOAD_GAME.GetLevel() {
            return true
        } else {
            return this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.IsLoadingLevel(level)
        }
    panic("unreachable")
}


func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) &amp;&amp; features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
