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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalEvent name=Phase1
type GD0SpecialAnimationExternalEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}

var GD0SpecialAnimationExternalEventGDNodes_Instance any 

func (this *GD0SpecialAnimationExternalEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}


func GD0SpecialAnimationExternalEventGDNodes_GetInstance() *GD0SpecialAnimationExternalEventGDNodes {
GD0SpecialAnimationExternalEventGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationExternalEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationExternalEventGDNodes_Instance_Access()) = NewGD0SpecialAnimationExternalEventGDNodes()
        }
        return func() *GD0SpecialAnimationExternalEventGDNodes { value := any((*GD0SpecialAnimationExternalEventGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationExternalEventGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalEventGDNodes) }()
}


func NewGD0SpecialAnimationExternalEventGDNodes() *GD0SpecialAnimationExternalEventGDNodes {
javaObject := new(GD0SpecialAnimationExternalEventGDNodes)
 return JavaInit_NewGD0SpecialAnimationExternalEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationExternalEventGDNodes(this *GD0SpecialAnimationExternalEventGDNodes, javaSelf any) *GD0SpecialAnimationExternalEventGDNodes {
GD0SpecialAnimationExternalEventGDNodes_EnsureInitialized()

    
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
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationExternalEventGDNodes_classInit JavaClassInit
func GD0SpecialAnimationExternalEventGDNodes_EnsureInitialized() {
GD0SpecialAnimationExternalEventGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationExternalEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationExternalEventGDNodes_Instance_Access() *any { GD0SpecialAnimationExternalEventGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationExternalEventGDNodes_Instance }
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

//LayoutExternalEvent name=Title
type GD1SpecialAnimationExternalEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
}

var GD1SpecialAnimationExternalEventGDNodes_Instance any 

func (this *GD1SpecialAnimationExternalEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
}


func GD1SpecialAnimationExternalEventGDNodes_GetInstance() *GD1SpecialAnimationExternalEventGDNodes {
GD1SpecialAnimationExternalEventGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationExternalEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationExternalEventGDNodes_Instance_Access()) = NewGD1SpecialAnimationExternalEventGDNodes()
        }
        return func() *GD1SpecialAnimationExternalEventGDNodes { value := any((*GD1SpecialAnimationExternalEventGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationExternalEventGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalEventGDNodes) }()
}


func NewGD1SpecialAnimationExternalEventGDNodes() *GD1SpecialAnimationExternalEventGDNodes {
javaObject := new(GD1SpecialAnimationExternalEventGDNodes)
 return JavaInit_NewGD1SpecialAnimationExternalEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationExternalEventGDNodes(this *GD1SpecialAnimationExternalEventGDNodes, javaSelf any) *GD1SpecialAnimationExternalEventGDNodes {
GD1SpecialAnimationExternalEventGDNodes_EnsureInitialized()

    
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
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationExternalEventGDNodes_classInit JavaClassInit
func GD1SpecialAnimationExternalEventGDNodes_EnsureInitialized() {
GD1SpecialAnimationExternalEventGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationExternalEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationExternalEventGDNodes_Instance_Access() *any { GD1SpecialAnimationExternalEventGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationExternalEventGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
