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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalAction name=Phase1
type GD0SpecialAnimationExternalActionGDNodes struct {
    SpecialAnimation
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    AbeClientInformation AbeClientInformationInterface
}

var GD0SpecialAnimationExternalActionGDNodes_Instance any 

func (this *GD0SpecialAnimationExternalActionGDNodes) initFields() {
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
}


func GD0SpecialAnimationExternalActionGDNodes_GetInstance() *GD0SpecialAnimationExternalActionGDNodes {
GD0SpecialAnimationExternalActionGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationExternalActionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationExternalActionGDNodes_Instance_Access()) = NewGD0SpecialAnimationExternalActionGDNodes()
        }
        return func() *GD0SpecialAnimationExternalActionGDNodes { value := any((*GD0SpecialAnimationExternalActionGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationExternalActionGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalActionGDNodes) }()
}


func NewGD0SpecialAnimationExternalActionGDNodes() *GD0SpecialAnimationExternalActionGDNodes {
javaObject := new(GD0SpecialAnimationExternalActionGDNodes)
 return JavaInit_NewGD0SpecialAnimationExternalActionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationExternalActionGDNodes(this *GD0SpecialAnimationExternalActionGDNodes, javaSelf any) *GD0SpecialAnimationExternalActionGDNodes {
GD0SpecialAnimationExternalActionGDNodes_EnsureInitialized()

    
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


var GD0SpecialAnimationExternalActionGDNodes_classInit JavaClassInit
func GD0SpecialAnimationExternalActionGDNodes_EnsureInitialized() {
GD0SpecialAnimationExternalActionGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationExternalActionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationExternalActionGDNodes_Instance_Access() *any { GD0SpecialAnimationExternalActionGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationExternalActionGDNodes_Instance }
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

//LayoutExternalAction name=Title
type GD1SpecialAnimationExternalActionGDNodes struct {
    SpecialAnimation
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    AbeClientInformation AbeClientInformationInterface
}

var GD1SpecialAnimationExternalActionGDNodes_Instance any 

func (this *GD1SpecialAnimationExternalActionGDNodes) initFields() {
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
}


func GD1SpecialAnimationExternalActionGDNodes_GetInstance() *GD1SpecialAnimationExternalActionGDNodes {
GD1SpecialAnimationExternalActionGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationExternalActionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationExternalActionGDNodes_Instance_Access()) = NewGD1SpecialAnimationExternalActionGDNodes()
        }
        return func() *GD1SpecialAnimationExternalActionGDNodes { value := any((*GD1SpecialAnimationExternalActionGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationExternalActionGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalActionGDNodes) }()
}


func NewGD1SpecialAnimationExternalActionGDNodes() *GD1SpecialAnimationExternalActionGDNodes {
javaObject := new(GD1SpecialAnimationExternalActionGDNodes)
 return JavaInit_NewGD1SpecialAnimationExternalActionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationExternalActionGDNodes(this *GD1SpecialAnimationExternalActionGDNodes, javaSelf any) *GD1SpecialAnimationExternalActionGDNodes {
GD1SpecialAnimationExternalActionGDNodes_EnsureInitialized()

    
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


var GD1SpecialAnimationExternalActionGDNodes_classInit JavaClassInit
func GD1SpecialAnimationExternalActionGDNodes_EnsureInitialized() {
GD1SpecialAnimationExternalActionGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationExternalActionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationExternalActionGDNodes_Instance_Access() *any { GD1SpecialAnimationExternalActionGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationExternalActionGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
