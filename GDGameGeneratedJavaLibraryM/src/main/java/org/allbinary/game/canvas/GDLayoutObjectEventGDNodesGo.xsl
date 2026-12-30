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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutObjectEvent name=Phase1
type GD0SpecialAnimationObjectEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD0SpecialAnimationGlobals
}

var GD0SpecialAnimationObjectEventGDNodes_Instance any 

func (this *GD0SpecialAnimationObjectEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}


func GD0SpecialAnimationObjectEventGDNodes_GetInstance() *GD0SpecialAnimationObjectEventGDNodes {
GD0SpecialAnimationObjectEventGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationObjectEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationObjectEventGDNodes_Instance_Access()) = NewGD0SpecialAnimationObjectEventGDNodes()
        }
        return func() *GD0SpecialAnimationObjectEventGDNodes { value := any((*GD0SpecialAnimationObjectEventGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationObjectEventGDNodes; return zero }; return value.(*GD0SpecialAnimationObjectEventGDNodes) }()
}


func NewGD0SpecialAnimationObjectEventGDNodes() *GD0SpecialAnimationObjectEventGDNodes {
javaObject := new(GD0SpecialAnimationObjectEventGDNodes)
 return JavaInit_NewGD0SpecialAnimationObjectEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationObjectEventGDNodes(this *GD0SpecialAnimationObjectEventGDNodes, javaSelf any) *GD0SpecialAnimationObjectEventGDNodes {
GD0SpecialAnimationObjectEventGDNodes_EnsureInitialized()

    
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


var GD0SpecialAnimationObjectEventGDNodes_classInit JavaClassInit
func GD0SpecialAnimationObjectEventGDNodes_EnsureInitialized() {
GD0SpecialAnimationObjectEventGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationObjectEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationObjectEventGDNodes_Instance_Access() *any { GD0SpecialAnimationObjectEventGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationObjectEventGDNodes_Instance }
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

//LayoutObjectEvent name=Title
type GD1SpecialAnimationObjectEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
}

var GD1SpecialAnimationObjectEventGDNodes_Instance any 

func (this *GD1SpecialAnimationObjectEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
}


func GD1SpecialAnimationObjectEventGDNodes_GetInstance() *GD1SpecialAnimationObjectEventGDNodes {
GD1SpecialAnimationObjectEventGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationObjectEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationObjectEventGDNodes_Instance_Access()) = NewGD1SpecialAnimationObjectEventGDNodes()
        }
        return func() *GD1SpecialAnimationObjectEventGDNodes { value := any((*GD1SpecialAnimationObjectEventGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationObjectEventGDNodes; return zero }; return value.(*GD1SpecialAnimationObjectEventGDNodes) }()
}


func NewGD1SpecialAnimationObjectEventGDNodes() *GD1SpecialAnimationObjectEventGDNodes {
javaObject := new(GD1SpecialAnimationObjectEventGDNodes)
 return JavaInit_NewGD1SpecialAnimationObjectEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationObjectEventGDNodes(this *GD1SpecialAnimationObjectEventGDNodes, javaSelf any) *GD1SpecialAnimationObjectEventGDNodes {
GD1SpecialAnimationObjectEventGDNodes_EnsureInitialized()

    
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


var GD1SpecialAnimationObjectEventGDNodes_classInit JavaClassInit
func GD1SpecialAnimationObjectEventGDNodes_EnsureInitialized() {
GD1SpecialAnimationObjectEventGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationObjectEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationObjectEventGDNodes_Instance_Access() *any { GD1SpecialAnimationObjectEventGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationObjectEventGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
