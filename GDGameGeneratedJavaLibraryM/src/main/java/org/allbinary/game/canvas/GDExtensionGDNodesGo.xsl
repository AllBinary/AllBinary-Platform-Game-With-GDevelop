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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify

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

//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
type GDExtensionGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdNodeStatsFactory IBaseGDNodeStats
}

var GDExtensionGDNodes_Instance *GDExtensionGDNodes 

func (this *GDExtensionGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
}


func GDExtensionGDNodes_GetInstance() *GDExtensionGDNodes {
GDExtensionGDNodes_EnsureInitialized()

        return (*GDExtensionGDNodes_Instance_Access())
}


func NewGDExtensionGDNodes() *GDExtensionGDNodes {
javaObject := new(GDExtensionGDNodes)
 return JavaInit_NewGDExtensionGDNodes(javaObject, javaObject) }
func JavaInit_NewGDExtensionGDNodes(this *GDExtensionGDNodes, javaSelf any) *GDExtensionGDNodes {
GDExtensionGDNodes_EnsureInitialized()

    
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


func (this *GDExtensionGDNodes) Mod(value int, mod int) int {
        return value % mod
}


func (this *GDExtensionGDNodes) Round_1(value int) int {
        return value
}

// Java overloads of GDExtensionGDNodes.round
func (this *GDExtensionGDNodes) Round(args ...any) any {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 1 &amp;&amp; Java_IsArg[int](args[0], pass) {
            return this.Round_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 &amp;&amp; Java_IsArg[int64](args[0], pass) {
            return this.Round_2(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 &amp;&amp; Java_IsArg[float32](args[0], pass) {
            return this.Round_3(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDExtensionGDNodes.round for the arguments")
}


func (this *GDExtensionGDNodes) Round_2(value int64) int64 {
        return value
}


func (this *GDExtensionGDNodes) Round_3(value float32) float32 {
        return float32(int(math.Floor(float64(value) + 0.5)))
}


func (this *GDExtensionGDNodes) GetArgumentAsNumber(value int) int {
        return value
}


var GDExtensionGDNodes_classInit JavaClassInit
func GDExtensionGDNodes_EnsureInitialized() {
GDExtensionGDNodes_classInit.Ensure(func() {
GDExtensionGDNodes_Instance = NewGDExtensionGDNodes()
})
}
func GDExtensionGDNodes_Instance_Access() **GDExtensionGDNodes { GDExtensionGDNodes_EnsureInitialized(); return &amp;GDExtensionGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
