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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalObject name=Phase1
type GD0SpecialAnimationExternalObjectEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}

var GD0SpecialAnimationExternalObjectEventGDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD0SpecialAnimationExternalObjectEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}


func GD0SpecialAnimationExternalObjectEventGDNodes_GetInstance() *GD0SpecialAnimationExternalObjectEventGDNodes {
        if GD0SpecialAnimationExternalObjectEventGDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD0SpecialAnimationExternalObjectEventGDNodes_Instance = NewGD0SpecialAnimationExternalObjectEventGDNodes()
        }
        return func() *GD0SpecialAnimationExternalObjectEventGDNodes { value := any(GD0SpecialAnimationExternalObjectEventGDNodes_Instance); if value == nil { var zero *GD0SpecialAnimationExternalObjectEventGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalObjectEventGDNodes) }()
}


func NewGD0SpecialAnimationExternalObjectEventGDNodes() *GD0SpecialAnimationExternalObjectEventGDNodes {
    this := &amp;GD0SpecialAnimationExternalObjectEventGDNodes{}
        this.SpecialAnimation = *NewSpecialAnimation(AnimationBehavior_GetInstance())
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

//LayoutExternalObject name=Title
type GD1SpecialAnimationExternalObjectEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
}

var GD1SpecialAnimationExternalObjectEventGDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD1SpecialAnimationExternalObjectEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
}


func GD1SpecialAnimationExternalObjectEventGDNodes_GetInstance() *GD1SpecialAnimationExternalObjectEventGDNodes {
        if GD1SpecialAnimationExternalObjectEventGDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD1SpecialAnimationExternalObjectEventGDNodes_Instance = NewGD1SpecialAnimationExternalObjectEventGDNodes()
        }
        return func() *GD1SpecialAnimationExternalObjectEventGDNodes { value := any(GD1SpecialAnimationExternalObjectEventGDNodes_Instance); if value == nil { var zero *GD1SpecialAnimationExternalObjectEventGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalObjectEventGDNodes) }()
}


func NewGD1SpecialAnimationExternalObjectEventGDNodes() *GD1SpecialAnimationExternalObjectEventGDNodes {
    this := &amp;GD1SpecialAnimationExternalObjectEventGDNodes{}
        this.SpecialAnimation = *NewSpecialAnimation(AnimationBehavior_GetInstance())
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
