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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalOtherEvent name=Phase1
type GD0SpecialAnimationExternalOtherEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    ObjectStrings *GDObjectStrings
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
}

var GD0SpecialAnimationExternalOtherEventGDNodes_Instance any 

func (this *GD0SpecialAnimationExternalOtherEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
}


func GD0SpecialAnimationExternalOtherEventGDNodes_GetInstance() *GD0SpecialAnimationExternalOtherEventGDNodes {
GD0SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationExternalOtherEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationExternalOtherEventGDNodes_Instance_Access()) = NewGD0SpecialAnimationExternalOtherEventGDNodes()
        }
        return func() *GD0SpecialAnimationExternalOtherEventGDNodes { value := any((*GD0SpecialAnimationExternalOtherEventGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationExternalOtherEventGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalOtherEventGDNodes) }()
}


func NewGD0SpecialAnimationExternalOtherEventGDNodes() *GD0SpecialAnimationExternalOtherEventGDNodes {
javaObject := new(GD0SpecialAnimationExternalOtherEventGDNodes)
 return JavaInit_NewGD0SpecialAnimationExternalOtherEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationExternalOtherEventGDNodes(this *GD0SpecialAnimationExternalOtherEventGDNodes, javaSelf any) *GD0SpecialAnimationExternalOtherEventGDNodes {
GD0SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationExternalOtherEventGDNodes_classInit JavaClassInit
func GD0SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized() {
GD0SpecialAnimationExternalOtherEventGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationExternalOtherEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationExternalOtherEventGDNodes_Instance_Access() *any { GD0SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationExternalOtherEventGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

//LayoutExternalOtherEvent name=Title
type GD1SpecialAnimationExternalOtherEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    ObjectStrings *GDObjectStrings
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
}

var GD1SpecialAnimationExternalOtherEventGDNodes_Instance any 

func (this *GD1SpecialAnimationExternalOtherEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
}


func GD1SpecialAnimationExternalOtherEventGDNodes_GetInstance() *GD1SpecialAnimationExternalOtherEventGDNodes {
GD1SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationExternalOtherEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationExternalOtherEventGDNodes_Instance_Access()) = NewGD1SpecialAnimationExternalOtherEventGDNodes()
        }
        return func() *GD1SpecialAnimationExternalOtherEventGDNodes { value := any((*GD1SpecialAnimationExternalOtherEventGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationExternalOtherEventGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalOtherEventGDNodes) }()
}


func NewGD1SpecialAnimationExternalOtherEventGDNodes() *GD1SpecialAnimationExternalOtherEventGDNodes {
javaObject := new(GD1SpecialAnimationExternalOtherEventGDNodes)
 return JavaInit_NewGD1SpecialAnimationExternalOtherEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationExternalOtherEventGDNodes(this *GD1SpecialAnimationExternalOtherEventGDNodes, javaSelf any) *GD1SpecialAnimationExternalOtherEventGDNodes {
GD1SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationExternalOtherEventGDNodes_classInit JavaClassInit
func GD1SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized() {
GD1SpecialAnimationExternalOtherEventGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationExternalOtherEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationExternalOtherEventGDNodes_Instance_Access() *any { GD1SpecialAnimationExternalOtherEventGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationExternalOtherEventGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
