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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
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

type GDGlobalsGDResources struct {
    SpecialAnimation
    BasicColorUtil *BasicColorUtil
    PointFactory *PointFactory
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    SpecialAnimationResources *GDGlobalSpecialAnimationResources
    AnimationInterfaceFactoryInterfaceFactory *GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
}

var GDGlobalsGDResources_Instance any 

func (this *GDGlobalsGDResources) initFields() {
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.SpecialAnimationResources = GDGlobalSpecialAnimationResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = NewGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
}


// throws Exception
func GDGlobalsGDResources_GetInstanceOrCreate() *GDGlobalsGDResources {
GDGlobalsGDResources_EnsureInitialized()

        if (*GDGlobalsGDResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GDGlobalsGDResources_Instance_Access()) = NewGDGlobalsGDResources()
        }
        return func() *GDGlobalsGDResources { value := any((*GDGlobalsGDResources_Instance_Access())); if value == nil { var zero *GDGlobalsGDResources; return zero }; return value.(*GDGlobalsGDResources) }()
}


func GDGlobalsGDResources_GetInstance() *GDGlobalsGDResources {
GDGlobalsGDResources_EnsureInitialized()

        return func() *GDGlobalsGDResources { value := any((*GDGlobalsGDResources_Instance_Access())); if value == nil { var zero *GDGlobalsGDResources; return zero }; return value.(*GDGlobalsGDResources) }()
}


func NewGDGlobalsGDResources() *GDGlobalsGDResources {
javaObject := new(GDGlobalsGDResources)
 return JavaInit_NewGDGlobalsGDResources(javaObject, javaObject) }
func JavaInit_NewGDGlobalsGDResources(this *GDGlobalsGDResources, javaSelf any) *GDGlobalsGDResources {
GDGlobalsGDResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        var isThreed bool = false; _ = isThreed
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            isThreed = true
        }
        this.AnimationInterfaceFactoryInterfaceFactory.Init(-1)
        var scale float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scale
        var colorAsInt int = 0; _ = colorAsInt
        var basicColor *BasicColor; _ = basicColor
        var size int = 0; _ = size
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


var GDGlobalsGDResources_classInit JavaClassInit
func GDGlobalsGDResources_EnsureInitialized() {
GDGlobalsGDResources_classInit.Ensure(func() {
GDGlobalsGDResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GDGlobalsGDResources_Instance_Access() *any { GDGlobalsGDResources_EnsureInitialized(); return &amp;GDGlobalsGDResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
